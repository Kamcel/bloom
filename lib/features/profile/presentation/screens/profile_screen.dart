import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';

import 'package:bloom/features/profile/presentation/widgets/profile_avatar.dart';

import 'package:bloom/features/tools/phr/presentation/widgets/phr_app_bar.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Lets the screen ask the app to change her photo.
///
/// Return the new, permanent image URL (after uploading it to storage), or
/// null if she cancelled. The profile only ever stores that URL, never a
/// temporary picker path. Without this, the camera badge is hidden.
typedef AvatarPicker = Future<String?> Function();

/// Profile page.
///
/// Reads `userProfileProvider(userId)`, edits a local draft, and writes with
/// `UserProfileRepository.saveProfile` when she taps Save. Works offline,
/// since the profile lives in the local database.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key, required this.userId, this.onChangeAvatar});

  final String userId;
  final AvatarPicker? onChangeAvatar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(userProfileProvider(userId));

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const PhrAppBar(title: 'My profile'),
      body: profile.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(userProfileProvider(userId)),
          message: '$error',
        ),
        // The form copies the saved profile once. Later saves don't reset
        // what she is typing.
        data: (saved) => _ProfileForm(
          userId: userId,
          saved: saved,
          onChangeAvatar: onChangeAvatar,
        ),
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({
    required this.userId,
    required this.saved,
    required this.onChangeAvatar,
  });

  final String userId;
  final UserProfile? saved;
  final AvatarPicker? onChangeAvatar;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _country;
  late final TextEditingController _state;
  late final TextEditingController _city;
  DateTime? _dateOfBirth;
  String? _avatarUrl;

  bool _changed = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final saved = widget.saved;
    _name = TextEditingController(text: saved?.name ?? '');
    _country = TextEditingController(text: saved?.country ?? '');
    _state = TextEditingController(text: saved?.state ?? '');
    _city = TextEditingController(text: saved?.city ?? '');
    _dateOfBirth = saved?.dateOfBirth;
    _avatarUrl = saved?.avatarUrl;
  }

  @override
  void dispose() {
    _name.dispose();
    _country.dispose();
    _state.dispose();
    _city.dispose();
    super.dispose();
  }

  void _markChanged([String? _]) {
    if (!_changed) setState(() => _changed = true);
  }

  Future<void> _pickDateOfBirth() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = _dateOfBirth == null
        ? DateTime(today.year - 25, today.month, today.day)
        : DateTime(_dateOfBirth!.year, _dateOfBirth!.month, _dateOfBirth!.day);

    final picked = await showDatePicker(
      context: context,
      initialDate: current.isAfter(today) ? today : current,
      firstDate: DateTime(1940),
      lastDate: today,
    );
    if (picked == null) return;

    setState(() {
      _dateOfBirth = DateTime.utc(picked.year, picked.month, picked.day);
      _changed = true;
    });
  }

  Future<void> _changeAvatar() async {
    final pick = widget.onChangeAvatar;
    if (pick == null) return;

    try {
      final url = await pick();
      if (url != null && mounted) {
        setState(() {
          _avatarUrl = url;
          _changed = true;
        });
      }
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[Profile] avatar change failed: $error\n$stackTrace');
      }
      if (mounted) {
        showPhrSnack(context, 'Couldn’t update your photo. Please try again.');
      }
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    // saveProfile rewrites every field, so avatarUrl must be passed along or
    // saving would wipe the photo.
    final profile = UserProfile(
      userId: widget.userId,
      name: _name.text.trim(),
      dateOfBirth: _dateOfBirth,
      country: _country.text,
      state: _state.text,
      city: _city.text,
      avatarUrl: _avatarUrl,
    );

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    try {
      await ref.read(userProfileRepositoryProvider).saveProfile(profile);

      _changed = false;
      navigator.pop();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Profile saved.')));
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[Profile] save failed: $error\n$stackTrace');
      }
      if (!mounted) return;
      setState(() => _saving = false);
      showPhrSnack(context, 'Couldn’t save your profile. Please try again.');
    }
  }

  Future<void> _confirmDiscard() async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Leave without saving?'),
        content: const Text('Your changes haven’t been saved yet.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Keep editing'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Leave'),
          ),
        ],
      ),
    );
    if (discard == true && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final isNew = widget.saved == null;

    return PopScope(
      canPop: !_changed && !_saving,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_saving) _confirmDiscard();
      },
      child: Scaffold(
        backgroundColor: context.colors.background,
        body: Form(
          key: _formKey,
          child: ListView(
            padding:
                phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
            children: [
              _Header(
                nameListenable: _name,
                avatarUrl: _avatarUrl,
                onChangeAvatar: widget.onChangeAvatar == null
                    ? null
                    : _changeAvatar,
              ),
              SizedBox(height: AppSpacing.group),
              if (isNew) ...[
                _Note(
                  text:
                      'Add your details so Bloom can feel a little more '
                      'like yours. Only your name is needed.',
                ),
                SizedBox(height: AppSpacing.standard),
              ],
              _FieldCard(
                children: [
                  const _Label('Name'),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _name,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onChanged: _markChanged,
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? 'Please add your name'
                        : null,
                  ),
                  SizedBox(height: AppSpacing.group),
                  const _Label('Date of birth (optional)'),
                  SizedBox(height: AppSpacing.tight),
                  _DateField(value: _dateOfBirth, onTap: _pickDateOfBirth),
                ],
              ),
              SizedBox(height: AppSpacing.standard),
              _FieldCard(
                children: [
                  const _Label('Country (optional)'),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _country,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onChanged: _markChanged,
                  ),
                  SizedBox(height: AppSpacing.group),
                  const _Label('State or region (optional)'),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _state,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onChanged: _markChanged,
                  ),
                  SizedBox(height: AppSpacing.group),
                  const _Label('Town or city (optional)'),
                  SizedBox(height: AppSpacing.tight),
                  TextFormField(
                    controller: _city,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    onChanged: _markChanged,
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.group),
              Text(
                'Your details are kept on this phone.',
                textAlign: TextAlign.center,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding:
                phrScreenInsets +
                EdgeInsets.symmetric(vertical: AppSpacing.standard),
            child: SizedBox(
              height: kPhrButtonHeight,
              child: FilledButton(
                onPressed: (_changed && !_saving) ? _save : null,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : Text(isNew ? 'Save profile' : 'Save changes'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.nameListenable,
    required this.avatarUrl,
    required this.onChangeAvatar,
  });

  final TextEditingController nameListenable;
  final String? avatarUrl;
  final VoidCallback? onChangeAvatar;

  static const double _band = 120;
  static const double _avatar = 112;

  @override
  Widget build(BuildContext context) {
    final onPrimary = context.colors.onPrimary;

    return Column(
      children: [
        SizedBox(
          height: _band + _avatar / 2,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                height: _band,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.feature),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColor.deepLavender, AppColor.primaryDeep],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -40,
                      child: _Bubble(size: 130, color: onPrimary, alpha: 0.10),
                    ),
                    Positioned(
                      left: -20,
                      bottom: -50,
                      child: _Bubble(size: 110, color: onPrimary, alpha: 0.07),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: _band - _avatar / 2,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: context.colors.background,
                      ),
                      child: ValueListenableBuilder<TextEditingValue>(
                        valueListenable: nameListenable,
                        builder: (context, value, _) => ProfileAvatar(
                          size: _avatar,
                          name: value.text,
                          imageUrl: avatarUrl,
                        ),
                      ),
                    ),
                    if (onChangeAvatar != null)
                      Positioned(
                        right: 0,
                        bottom: 4,
                        child: Semantics(
                          button: true,
                          label: 'Change photo',
                          child: Material(
                            color: context.colors.primary,
                            shape: CircleBorder(
                              side: BorderSide(
                                color: context.colors.background,
                                width: 3,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: onChangeAvatar,
                              child: SizedBox.square(
                                dimension: 40,
                                child: Center(
                                  child: PhosphorIcon(
                                    PhosphorIconsFill.camera,
                                    color: onPrimary,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.standard),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: nameListenable,
          builder: (context, value, _) {
            final name = value.text.trim();
            return Text(
              name.isEmpty ? 'Your name' : name,
              textAlign: TextAlign.center,
              style: context.text.headlineSmall?.copyWith(
                color: name.isEmpty ? context.colors.textSecondary : null,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.color, required this.alpha});

  final double size;
  final Color color;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: alpha),
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  const _FieldCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.feature),
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: context.text.labelLarge);
}

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(
            PhosphorIconsRegular.heart,
            color: context.colors.primary,
            size: 22,
          ),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Text(
              text,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.value, required this.onTap});

  final DateTime? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final date = value;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(kPhrControlRadius),
      child: InputDecorator(
        decoration: InputDecoration(
          prefixIcon: PhosphorIcon(
            PhosphorIconsRegular.cake,
            color: context.colors.icon,
          ),
        ),
        child: Text(
          date == null ? 'Select a date' : date.dateFormat(),
          style: context.text.bodyLarge?.copyWith(
            color: date == null ? context.colors.textSecondary : null,
          ),
        ),
      ),
    );
  }
}
