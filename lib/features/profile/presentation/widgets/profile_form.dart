import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/profile/data/models/user_profile.dart';
import 'package:bloom/features/profile/presentation/providers/user_profile_providers.dart';
import 'package:bloom/features/profile/presentation/screens/profile_screen.dart';
import 'package:bloom/features/profile/presentation/widgets/date_field.dart';
import 'package:bloom/features/profile/presentation/widgets/pregnancy_overview_card.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_field_card.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_header.dart';
import 'package:bloom/features/profile/presentation/widgets/label.dart';
import 'package:bloom/features/profile/presentation/widgets/note.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileForm extends ConsumerStatefulWidget {
  const ProfileForm({
    super.key,
    required this.userId,
    required this.saved,
    required this.onChangeAvatar,
  });

  final String userId;
  final UserProfile? saved;
  final AvatarPicker? onChangeAvatar;

  @override
  ConsumerState<ProfileForm> createState() => ProfileFormState();
}

class ProfileFormState extends ConsumerState<ProfileForm> {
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

      await ref.read(userProfileRepositoryProvider).saveProfile(profile);

      if (!mounted) return;

      setState(() {
        _changed = false;
        _saving = false;
      });

      if (navigator.canPop()) {
        navigator.pop();

        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(content: Text('Profile Saved')));
      }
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
        if (!didPop && !_saving) {
          _confirmDiscard();
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding:
                    phrScreenInsets +
                    EdgeInsets.only(bottom: AppSpacing.section),
                children: [
                  Header(
                    nameListenable: _name,
                    avatarUrl: _avatarUrl,
                    onChangeAvatar: widget.onChangeAvatar == null
                        ? null
                        : _changeAvatar,
                  ),
                  SizedBox(height: AppSpacing.group),
                  PregnancyOverviewCard(),
                  SizedBox(height: AppSpacing.group),

                  if (isNew) ...[
                    Note(
                      text:
                          'Add your details so Bloom can feel a little more '
                          'like yours. Only your name is needed.',
                    ),
                    SizedBox(height: AppSpacing.standard),
                  ],

                  FieldCard(
                    children: [
                      const Label('Name'),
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
                      const Label('Date of birth (optional)'),
                      SizedBox(height: AppSpacing.tight),
                      DateField(value: _dateOfBirth, onTap: _pickDateOfBirth),
                    ],
                  ),

                  SizedBox(height: AppSpacing.standard),

                  FieldCard(
                    children: [
                      const Label('Country (optional)'),
                      SizedBox(height: AppSpacing.tight),
                      TextFormField(
                        controller: _country,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: _markChanged,
                      ),
                      SizedBox(height: AppSpacing.group),
                      const Label('State or region (optional)'),
                      SizedBox(height: AppSpacing.tight),
                      TextFormField(
                        controller: _state,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: _markChanged,
                      ),
                      SizedBox(height: AppSpacing.group),
                      const Label('Town or city (optional)'),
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

            SafeArea(
              top: false,
              child: Padding(
                padding:
                    phrScreenInsets +
                    EdgeInsets.symmetric(vertical: AppSpacing.standard),
                child: SizedBox(
                  width: double.infinity,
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
          ],
        ),
      ),
    );
  }
}
