import 'dart:convert';

import 'package:bloom/core/database/data/daos/settings_dao.dart';
import 'package:bloom/features/onboarding/data/models/onboarding_data.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OnboardingStorage {
  const OnboardingStorage(this._settingsDao, this._client);

  final SettingsDao _settingsDao;
  final SupabaseClient _client;

  String? get _userId => _client.auth.currentUser?.id;

  /// Saves locally first, then syncs progress to the signed-in account.
  Future<void> saveProgress({
    required OnboardingData data,
    required int currentStep,
  }) async {
    await _saveLocal(data: data, currentStep: currentStep);

    final userId = _userId;
    if (userId == null) return;

    final existing = await _client
        .from('user_onboarding')
        .select('completed')
        .eq('user_id', userId)
        .maybeSingle();

    await _upsertRemote(
      userId: userId,
      data: data,
      currentStep: currentStep,
      completed: existing?['completed'] == true,
    );
  }

  /// Restores remote progress first. If an upgraded user still has local
  /// progress, migrate it to Supabase on first use.
  Future<({OnboardingData data, int currentStep})?> loadProgress() async {
    final userId = _userId;

    if (userId != null) {
      final remote = await _client
          .from('user_onboarding')
          .select('data,current_step,completed')
          .eq('user_id', userId)
          .maybeSingle();

      if (remote != null) {
        final rawData = remote['data'];
        final json = rawData is Map
            ? Map<String, dynamic>.from(rawData)
            : <String, dynamic>{};

        final data = OnboardingData.fromJson(json);

        final step = ((remote['current_step'] as num?) ?? 0)
            .toInt()
            .clamp(0, 100)
            .toInt();

        await _saveLocal(data: data, currentStep: step);

        if (remote['completed'] == true) {
          await _settingsDao.markOnboardingCompleted();
        }

        return (data: data, currentStep: step);
      }
    }

    final local = await _loadLocal();

    if (local != null && userId != null) {
      await _upsertRemote(
        userId: userId,
        data: local.data,
        currentStep: local.currentStep,
        completed: await _isLocallyCompleted(),
      );
    }

    return local;
  }

  /// Saves onboarding and synchronizes the user's editable profile.
  ///
  /// The profile is synchronized before onboarding is marked completed.
  /// Existing date of birth and avatar information are preserved.
  Future<void> completeOnboarding({required OnboardingData data}) async {
    final userId = _userId;

    if (userId == null) {
      throw StateError(
        'A signed-in account is required to complete onboarding.',
      );
    }

    // First save the answers without marking onboarding as completed.
    await _upsertRemote(
      userId: userId,
      data: data,
      currentStep: 1,
      completed: false,
    );

    // Sync the editable profile before allowing the user into the app.
    await _syncUserProfile(userId: userId, data: data);

    // Only mark onboarding completed after the profile sync succeeds.
    await _upsertRemote(
      userId: userId,
      data: data,
      currentStep: 1,
      completed: true,
    );

    await _saveLocal(data: data, currentStep: 1);
    await _settingsDao.markOnboardingCompleted();
  }

  /// Copies the user's onboarding details into their editable profile.
  Future<void> _syncUserProfile({
    required String userId,
    required OnboardingData data,
  }) async {
    final existing = await _client
        .from('user_profiles')
        .select('date_of_birth,avatar_url')
        .eq('user_id', userId)
        .maybeSingle();

    final authMetadata = _client.auth.currentUser?.userMetadata;
    final authName = _clean(
      authMetadata?['name'] as String? ?? authMetadata?['full_name'] as String?,
    );

    final name = _clean(data.name) ?? authName;

    if (name == null) {
      throw StateError(
        'A name is required before the profile can be synchronized.',
      );
    }

    await _client.from('user_profiles').upsert({
      'user_id': userId,
      'name': name,
      'date_of_birth':
          existing?['date_of_birth'] ?? _dateOnly(data.dateOfBirth),
      'country': _clean(data.country),
      'state': _clean(data.state),
      'city': _clean(data.city),
      'avatar_url': existing?['avatar_url'],
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  Future<void> clearProgress() => _settingsDao.clearOnboardingProgress();

  /// Supabase is authoritative when an account record exists.
  Future<bool> isOnboardingComplete() async {
    final userId = _userId;

    if (userId == null) return _isLocallyCompleted();

    final remote = await _client
        .from('user_onboarding')
        .select('data,current_step,completed')
        .eq('user_id', userId)
        .maybeSingle();

    if (remote != null) {
      final rawData = remote['data'];

      final json = rawData is Map
          ? Map<String, dynamic>.from(rawData)
          : <String, dynamic>{};

      final data = OnboardingData.fromJson(json);

      final step = ((remote['current_step'] as num?) ?? 0)
          .toInt()
          .clamp(0, 100)
          .toInt();

      await _saveLocal(data: data, currentStep: step);

      final completed = remote['completed'] == true;

      if (completed) {
        await _settingsDao.markOnboardingCompleted();
      }

      return completed;
    }

    // Upgrade migration for users whose old local state has not been erased.
    final local = await _loadLocal();
    final locallyCompleted = await _isLocallyCompleted();

    if (local != null && locallyCompleted) {
      await _upsertRemote(
        userId: userId,
        data: local.data,
        currentStep: local.currentStep,
        completed: true,
      );

      return true;
    }

    return false;
  }

  Future<void> _saveLocal({
    required OnboardingData data,
    required int currentStep,
  }) async {
    await _settingsDao.saveOnboardingProgress(
      partialData: jsonEncode(data.toJson()),
      currentStep: currentStep,
    );
  }

  Future<({OnboardingData data, int currentStep})?> _loadLocal() async {
    final settings = await _settingsDao.getSettings();

    if (settings == null || settings.partialData == null) return null;

    final decoded = jsonDecode(settings.partialData!);
    final json = Map<String, dynamic>.from(decoded as Map);

    return (
      data: OnboardingData.fromJson(json),
      currentStep: settings.currentStep.clamp(0, 100).toInt(),
    );
  }

  Future<bool> _isLocallyCompleted() async {
    final settings = await _settingsDao.getSettings();
    return settings?.onboardingCompleted ?? false;
  }

  Future<void> _upsertRemote({
    required String userId,
    required OnboardingData data,
    required int currentStep,
    required bool completed,
  }) async {
    await _client.from('user_onboarding').upsert({
      'user_id': userId,
      'data': data.toJson(),
      'current_step': currentStep.clamp(0, 100).toInt(),
      'completed': completed,
    });
  }

  String? _clean(String? value) {
    final cleaned = value?.trim();

    if (cleaned == null || cleaned.isEmpty) return null;

    return cleaned;
  }

  String? _dateOnly(DateTime? value) {
    if (value == null) return null;

    return '${value.year.toString().padLeft(4, '0')}-'
        '${value.month.toString().padLeft(2, '0')}-'
        '${value.day.toString().padLeft(2, '0')}';
  }
}
