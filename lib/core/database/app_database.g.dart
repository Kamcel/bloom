// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AppSettingsTableTable extends AppSettingsTable
    with TableInfo<$AppSettingsTableTable, AppSettingsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _currentStepMeta = const VerificationMeta(
    'currentStep',
  );
  @override
  late final GeneratedColumn<int> currentStep = GeneratedColumn<int>(
    'current_step',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _partialDataMeta = const VerificationMeta(
    'partialData',
  );
  @override
  late final GeneratedColumn<String> partialData = GeneratedColumn<String>(
    'partial_data',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _moodReminderEnabledMeta =
      const VerificationMeta('moodReminderEnabled');
  @override
  late final GeneratedColumn<bool> moodReminderEnabled = GeneratedColumn<bool>(
    'mood_reminder_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mood_reminder_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _moodReminderHourMeta = const VerificationMeta(
    'moodReminderHour',
  );
  @override
  late final GeneratedColumn<int> moodReminderHour = GeneratedColumn<int>(
    'mood_reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _moodReminderMinuteMeta =
      const VerificationMeta('moodReminderMinute');
  @override
  late final GeneratedColumn<int> moodReminderMinute = GeneratedColumn<int>(
    'mood_reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _weeklyReminderEnabledMeta =
      const VerificationMeta('weeklyReminderEnabled');
  @override
  late final GeneratedColumn<bool> weeklyReminderEnabled =
      GeneratedColumn<bool>(
        'weekly_reminder_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("weekly_reminder_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _weeklyReminderWeekdayMeta =
      const VerificationMeta('weeklyReminderWeekday');
  @override
  late final GeneratedColumn<int> weeklyReminderWeekday = GeneratedColumn<int>(
    'weekly_reminder_weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _weeklyReminderHourMeta =
      const VerificationMeta('weeklyReminderHour');
  @override
  late final GeneratedColumn<int> weeklyReminderHour = GeneratedColumn<int>(
    'weekly_reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10),
  );
  static const VerificationMeta _weeklyReminderMinuteMeta =
      const VerificationMeta('weeklyReminderMinute');
  @override
  late final GeneratedColumn<int> weeklyReminderMinute = GeneratedColumn<int>(
    'weekly_reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hideNotificationDetailsMeta =
      const VerificationMeta('hideNotificationDetails');
  @override
  late final GeneratedColumn<bool> hideNotificationDetails =
      GeneratedColumn<bool>(
        'hide_notification_details',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("hide_notification_details" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _appLockEnabledMeta = const VerificationMeta(
    'appLockEnabled',
  );
  @override
  late final GeneratedColumn<bool> appLockEnabled = GeneratedColumn<bool>(
    'app_lock_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("app_lock_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _biometricEnabledMeta = const VerificationMeta(
    'biometricEnabled',
  );
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
    'biometric_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themeMode,
    languageCode,
    onboardingCompleted,
    currentStep,
    partialData,
    moodReminderEnabled,
    moodReminderHour,
    moodReminderMinute,
    weeklyReminderEnabled,
    weeklyReminderWeekday,
    weeklyReminderHour,
    weeklyReminderMinute,
    hideNotificationDetails,
    appLockEnabled,
    biometricEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('current_step')) {
      context.handle(
        _currentStepMeta,
        currentStep.isAcceptableOrUnknown(
          data['current_step']!,
          _currentStepMeta,
        ),
      );
    }
    if (data.containsKey('partial_data')) {
      context.handle(
        _partialDataMeta,
        partialData.isAcceptableOrUnknown(
          data['partial_data']!,
          _partialDataMeta,
        ),
      );
    }
    if (data.containsKey('mood_reminder_enabled')) {
      context.handle(
        _moodReminderEnabledMeta,
        moodReminderEnabled.isAcceptableOrUnknown(
          data['mood_reminder_enabled']!,
          _moodReminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('mood_reminder_hour')) {
      context.handle(
        _moodReminderHourMeta,
        moodReminderHour.isAcceptableOrUnknown(
          data['mood_reminder_hour']!,
          _moodReminderHourMeta,
        ),
      );
    }
    if (data.containsKey('mood_reminder_minute')) {
      context.handle(
        _moodReminderMinuteMeta,
        moodReminderMinute.isAcceptableOrUnknown(
          data['mood_reminder_minute']!,
          _moodReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('weekly_reminder_enabled')) {
      context.handle(
        _weeklyReminderEnabledMeta,
        weeklyReminderEnabled.isAcceptableOrUnknown(
          data['weekly_reminder_enabled']!,
          _weeklyReminderEnabledMeta,
        ),
      );
    }
    if (data.containsKey('weekly_reminder_weekday')) {
      context.handle(
        _weeklyReminderWeekdayMeta,
        weeklyReminderWeekday.isAcceptableOrUnknown(
          data['weekly_reminder_weekday']!,
          _weeklyReminderWeekdayMeta,
        ),
      );
    }
    if (data.containsKey('weekly_reminder_hour')) {
      context.handle(
        _weeklyReminderHourMeta,
        weeklyReminderHour.isAcceptableOrUnknown(
          data['weekly_reminder_hour']!,
          _weeklyReminderHourMeta,
        ),
      );
    }
    if (data.containsKey('weekly_reminder_minute')) {
      context.handle(
        _weeklyReminderMinuteMeta,
        weeklyReminderMinute.isAcceptableOrUnknown(
          data['weekly_reminder_minute']!,
          _weeklyReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('hide_notification_details')) {
      context.handle(
        _hideNotificationDetailsMeta,
        hideNotificationDetails.isAcceptableOrUnknown(
          data['hide_notification_details']!,
          _hideNotificationDetailsMeta,
        ),
      );
    }
    if (data.containsKey('app_lock_enabled')) {
      context.handle(
        _appLockEnabledMeta,
        appLockEnabled.isAcceptableOrUnknown(
          data['app_lock_enabled']!,
          _appLockEnabledMeta,
        ),
      );
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
        _biometricEnabledMeta,
        biometricEnabled.isAcceptableOrUnknown(
          data['biometric_enabled']!,
          _biometricEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      currentStep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_step'],
      )!,
      partialData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}partial_data'],
      ),
      moodReminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mood_reminder_enabled'],
      )!,
      moodReminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood_reminder_hour'],
      )!,
      moodReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mood_reminder_minute'],
      )!,
      weeklyReminderEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}weekly_reminder_enabled'],
      )!,
      weeklyReminderWeekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_reminder_weekday'],
      )!,
      weeklyReminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_reminder_hour'],
      )!,
      weeklyReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_reminder_minute'],
      )!,
      hideNotificationDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hide_notification_details'],
      )!,
      appLockEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}app_lock_enabled'],
      )!,
      biometricEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_enabled'],
      )!,
    );
  }

  @override
  $AppSettingsTableTable createAlias(String alias) {
    return $AppSettingsTableTable(attachedDatabase, alias);
  }
}

class AppSettingsTableData extends DataClass
    implements Insertable<AppSettingsTableData> {
  final int id;
  final String themeMode;
  final String languageCode;
  final bool onboardingCompleted;
  final int currentStep;
  final String? partialData;
  final bool moodReminderEnabled;
  final int moodReminderHour;
  final int moodReminderMinute;
  final bool weeklyReminderEnabled;
  final int weeklyReminderWeekday;
  final int weeklyReminderHour;
  final int weeklyReminderMinute;
  final bool hideNotificationDetails;
  final bool appLockEnabled;
  final bool biometricEnabled;
  const AppSettingsTableData({
    required this.id,
    required this.themeMode,
    required this.languageCode,
    required this.onboardingCompleted,
    required this.currentStep,
    this.partialData,
    required this.moodReminderEnabled,
    required this.moodReminderHour,
    required this.moodReminderMinute,
    required this.weeklyReminderEnabled,
    required this.weeklyReminderWeekday,
    required this.weeklyReminderHour,
    required this.weeklyReminderMinute,
    required this.hideNotificationDetails,
    required this.appLockEnabled,
    required this.biometricEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme_mode'] = Variable<String>(themeMode);
    map['language_code'] = Variable<String>(languageCode);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['current_step'] = Variable<int>(currentStep);
    if (!nullToAbsent || partialData != null) {
      map['partial_data'] = Variable<String>(partialData);
    }
    map['mood_reminder_enabled'] = Variable<bool>(moodReminderEnabled);
    map['mood_reminder_hour'] = Variable<int>(moodReminderHour);
    map['mood_reminder_minute'] = Variable<int>(moodReminderMinute);
    map['weekly_reminder_enabled'] = Variable<bool>(weeklyReminderEnabled);
    map['weekly_reminder_weekday'] = Variable<int>(weeklyReminderWeekday);
    map['weekly_reminder_hour'] = Variable<int>(weeklyReminderHour);
    map['weekly_reminder_minute'] = Variable<int>(weeklyReminderMinute);
    map['hide_notification_details'] = Variable<bool>(hideNotificationDetails);
    map['app_lock_enabled'] = Variable<bool>(appLockEnabled);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    return map;
  }

  AppSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsTableCompanion(
      id: Value(id),
      themeMode: Value(themeMode),
      languageCode: Value(languageCode),
      onboardingCompleted: Value(onboardingCompleted),
      currentStep: Value(currentStep),
      partialData: partialData == null && nullToAbsent
          ? const Value.absent()
          : Value(partialData),
      moodReminderEnabled: Value(moodReminderEnabled),
      moodReminderHour: Value(moodReminderHour),
      moodReminderMinute: Value(moodReminderMinute),
      weeklyReminderEnabled: Value(weeklyReminderEnabled),
      weeklyReminderWeekday: Value(weeklyReminderWeekday),
      weeklyReminderHour: Value(weeklyReminderHour),
      weeklyReminderMinute: Value(weeklyReminderMinute),
      hideNotificationDetails: Value(hideNotificationDetails),
      appLockEnabled: Value(appLockEnabled),
      biometricEnabled: Value(biometricEnabled),
    );
  }

  factory AppSettingsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsTableData(
      id: serializer.fromJson<int>(json['id']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      currentStep: serializer.fromJson<int>(json['currentStep']),
      partialData: serializer.fromJson<String?>(json['partialData']),
      moodReminderEnabled: serializer.fromJson<bool>(
        json['moodReminderEnabled'],
      ),
      moodReminderHour: serializer.fromJson<int>(json['moodReminderHour']),
      moodReminderMinute: serializer.fromJson<int>(json['moodReminderMinute']),
      weeklyReminderEnabled: serializer.fromJson<bool>(
        json['weeklyReminderEnabled'],
      ),
      weeklyReminderWeekday: serializer.fromJson<int>(
        json['weeklyReminderWeekday'],
      ),
      weeklyReminderHour: serializer.fromJson<int>(json['weeklyReminderHour']),
      weeklyReminderMinute: serializer.fromJson<int>(
        json['weeklyReminderMinute'],
      ),
      hideNotificationDetails: serializer.fromJson<bool>(
        json['hideNotificationDetails'],
      ),
      appLockEnabled: serializer.fromJson<bool>(json['appLockEnabled']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'themeMode': serializer.toJson<String>(themeMode),
      'languageCode': serializer.toJson<String>(languageCode),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'currentStep': serializer.toJson<int>(currentStep),
      'partialData': serializer.toJson<String?>(partialData),
      'moodReminderEnabled': serializer.toJson<bool>(moodReminderEnabled),
      'moodReminderHour': serializer.toJson<int>(moodReminderHour),
      'moodReminderMinute': serializer.toJson<int>(moodReminderMinute),
      'weeklyReminderEnabled': serializer.toJson<bool>(weeklyReminderEnabled),
      'weeklyReminderWeekday': serializer.toJson<int>(weeklyReminderWeekday),
      'weeklyReminderHour': serializer.toJson<int>(weeklyReminderHour),
      'weeklyReminderMinute': serializer.toJson<int>(weeklyReminderMinute),
      'hideNotificationDetails': serializer.toJson<bool>(
        hideNotificationDetails,
      ),
      'appLockEnabled': serializer.toJson<bool>(appLockEnabled),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
    };
  }

  AppSettingsTableData copyWith({
    int? id,
    String? themeMode,
    String? languageCode,
    bool? onboardingCompleted,
    int? currentStep,
    Value<String?> partialData = const Value.absent(),
    bool? moodReminderEnabled,
    int? moodReminderHour,
    int? moodReminderMinute,
    bool? weeklyReminderEnabled,
    int? weeklyReminderWeekday,
    int? weeklyReminderHour,
    int? weeklyReminderMinute,
    bool? hideNotificationDetails,
    bool? appLockEnabled,
    bool? biometricEnabled,
  }) => AppSettingsTableData(
    id: id ?? this.id,
    themeMode: themeMode ?? this.themeMode,
    languageCode: languageCode ?? this.languageCode,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    currentStep: currentStep ?? this.currentStep,
    partialData: partialData.present ? partialData.value : this.partialData,
    moodReminderEnabled: moodReminderEnabled ?? this.moodReminderEnabled,
    moodReminderHour: moodReminderHour ?? this.moodReminderHour,
    moodReminderMinute: moodReminderMinute ?? this.moodReminderMinute,
    weeklyReminderEnabled: weeklyReminderEnabled ?? this.weeklyReminderEnabled,
    weeklyReminderWeekday: weeklyReminderWeekday ?? this.weeklyReminderWeekday,
    weeklyReminderHour: weeklyReminderHour ?? this.weeklyReminderHour,
    weeklyReminderMinute: weeklyReminderMinute ?? this.weeklyReminderMinute,
    hideNotificationDetails:
        hideNotificationDetails ?? this.hideNotificationDetails,
    appLockEnabled: appLockEnabled ?? this.appLockEnabled,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
  );
  AppSettingsTableData copyWithCompanion(AppSettingsTableCompanion data) {
    return AppSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      currentStep: data.currentStep.present
          ? data.currentStep.value
          : this.currentStep,
      partialData: data.partialData.present
          ? data.partialData.value
          : this.partialData,
      moodReminderEnabled: data.moodReminderEnabled.present
          ? data.moodReminderEnabled.value
          : this.moodReminderEnabled,
      moodReminderHour: data.moodReminderHour.present
          ? data.moodReminderHour.value
          : this.moodReminderHour,
      moodReminderMinute: data.moodReminderMinute.present
          ? data.moodReminderMinute.value
          : this.moodReminderMinute,
      weeklyReminderEnabled: data.weeklyReminderEnabled.present
          ? data.weeklyReminderEnabled.value
          : this.weeklyReminderEnabled,
      weeklyReminderWeekday: data.weeklyReminderWeekday.present
          ? data.weeklyReminderWeekday.value
          : this.weeklyReminderWeekday,
      weeklyReminderHour: data.weeklyReminderHour.present
          ? data.weeklyReminderHour.value
          : this.weeklyReminderHour,
      weeklyReminderMinute: data.weeklyReminderMinute.present
          ? data.weeklyReminderMinute.value
          : this.weeklyReminderMinute,
      hideNotificationDetails: data.hideNotificationDetails.present
          ? data.hideNotificationDetails.value
          : this.hideNotificationDetails,
      appLockEnabled: data.appLockEnabled.present
          ? data.appLockEnabled.value
          : this.appLockEnabled,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableData(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('languageCode: $languageCode, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('currentStep: $currentStep, ')
          ..write('partialData: $partialData, ')
          ..write('moodReminderEnabled: $moodReminderEnabled, ')
          ..write('moodReminderHour: $moodReminderHour, ')
          ..write('moodReminderMinute: $moodReminderMinute, ')
          ..write('weeklyReminderEnabled: $weeklyReminderEnabled, ')
          ..write('weeklyReminderWeekday: $weeklyReminderWeekday, ')
          ..write('weeklyReminderHour: $weeklyReminderHour, ')
          ..write('weeklyReminderMinute: $weeklyReminderMinute, ')
          ..write('hideNotificationDetails: $hideNotificationDetails, ')
          ..write('appLockEnabled: $appLockEnabled, ')
          ..write('biometricEnabled: $biometricEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    themeMode,
    languageCode,
    onboardingCompleted,
    currentStep,
    partialData,
    moodReminderEnabled,
    moodReminderHour,
    moodReminderMinute,
    weeklyReminderEnabled,
    weeklyReminderWeekday,
    weeklyReminderHour,
    weeklyReminderMinute,
    hideNotificationDetails,
    appLockEnabled,
    biometricEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsTableData &&
          other.id == this.id &&
          other.themeMode == this.themeMode &&
          other.languageCode == this.languageCode &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.currentStep == this.currentStep &&
          other.partialData == this.partialData &&
          other.moodReminderEnabled == this.moodReminderEnabled &&
          other.moodReminderHour == this.moodReminderHour &&
          other.moodReminderMinute == this.moodReminderMinute &&
          other.weeklyReminderEnabled == this.weeklyReminderEnabled &&
          other.weeklyReminderWeekday == this.weeklyReminderWeekday &&
          other.weeklyReminderHour == this.weeklyReminderHour &&
          other.weeklyReminderMinute == this.weeklyReminderMinute &&
          other.hideNotificationDetails == this.hideNotificationDetails &&
          other.appLockEnabled == this.appLockEnabled &&
          other.biometricEnabled == this.biometricEnabled);
}

class AppSettingsTableCompanion extends UpdateCompanion<AppSettingsTableData> {
  final Value<int> id;
  final Value<String> themeMode;
  final Value<String> languageCode;
  final Value<bool> onboardingCompleted;
  final Value<int> currentStep;
  final Value<String?> partialData;
  final Value<bool> moodReminderEnabled;
  final Value<int> moodReminderHour;
  final Value<int> moodReminderMinute;
  final Value<bool> weeklyReminderEnabled;
  final Value<int> weeklyReminderWeekday;
  final Value<int> weeklyReminderHour;
  final Value<int> weeklyReminderMinute;
  final Value<bool> hideNotificationDetails;
  final Value<bool> appLockEnabled;
  final Value<bool> biometricEnabled;
  const AppSettingsTableCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.currentStep = const Value.absent(),
    this.partialData = const Value.absent(),
    this.moodReminderEnabled = const Value.absent(),
    this.moodReminderHour = const Value.absent(),
    this.moodReminderMinute = const Value.absent(),
    this.weeklyReminderEnabled = const Value.absent(),
    this.weeklyReminderWeekday = const Value.absent(),
    this.weeklyReminderHour = const Value.absent(),
    this.weeklyReminderMinute = const Value.absent(),
    this.hideNotificationDetails = const Value.absent(),
    this.appLockEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
  });
  AppSettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.currentStep = const Value.absent(),
    this.partialData = const Value.absent(),
    this.moodReminderEnabled = const Value.absent(),
    this.moodReminderHour = const Value.absent(),
    this.moodReminderMinute = const Value.absent(),
    this.weeklyReminderEnabled = const Value.absent(),
    this.weeklyReminderWeekday = const Value.absent(),
    this.weeklyReminderHour = const Value.absent(),
    this.weeklyReminderMinute = const Value.absent(),
    this.hideNotificationDetails = const Value.absent(),
    this.appLockEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
  });
  static Insertable<AppSettingsTableData> custom({
    Expression<int>? id,
    Expression<String>? themeMode,
    Expression<String>? languageCode,
    Expression<bool>? onboardingCompleted,
    Expression<int>? currentStep,
    Expression<String>? partialData,
    Expression<bool>? moodReminderEnabled,
    Expression<int>? moodReminderHour,
    Expression<int>? moodReminderMinute,
    Expression<bool>? weeklyReminderEnabled,
    Expression<int>? weeklyReminderWeekday,
    Expression<int>? weeklyReminderHour,
    Expression<int>? weeklyReminderMinute,
    Expression<bool>? hideNotificationDetails,
    Expression<bool>? appLockEnabled,
    Expression<bool>? biometricEnabled,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themeMode != null) 'theme_mode': themeMode,
      if (languageCode != null) 'language_code': languageCode,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (currentStep != null) 'current_step': currentStep,
      if (partialData != null) 'partial_data': partialData,
      if (moodReminderEnabled != null)
        'mood_reminder_enabled': moodReminderEnabled,
      if (moodReminderHour != null) 'mood_reminder_hour': moodReminderHour,
      if (moodReminderMinute != null)
        'mood_reminder_minute': moodReminderMinute,
      if (weeklyReminderEnabled != null)
        'weekly_reminder_enabled': weeklyReminderEnabled,
      if (weeklyReminderWeekday != null)
        'weekly_reminder_weekday': weeklyReminderWeekday,
      if (weeklyReminderHour != null)
        'weekly_reminder_hour': weeklyReminderHour,
      if (weeklyReminderMinute != null)
        'weekly_reminder_minute': weeklyReminderMinute,
      if (hideNotificationDetails != null)
        'hide_notification_details': hideNotificationDetails,
      if (appLockEnabled != null) 'app_lock_enabled': appLockEnabled,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
    });
  }

  AppSettingsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? themeMode,
    Value<String>? languageCode,
    Value<bool>? onboardingCompleted,
    Value<int>? currentStep,
    Value<String?>? partialData,
    Value<bool>? moodReminderEnabled,
    Value<int>? moodReminderHour,
    Value<int>? moodReminderMinute,
    Value<bool>? weeklyReminderEnabled,
    Value<int>? weeklyReminderWeekday,
    Value<int>? weeklyReminderHour,
    Value<int>? weeklyReminderMinute,
    Value<bool>? hideNotificationDetails,
    Value<bool>? appLockEnabled,
    Value<bool>? biometricEnabled,
  }) {
    return AppSettingsTableCompanion(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      currentStep: currentStep ?? this.currentStep,
      partialData: partialData ?? this.partialData,
      moodReminderEnabled: moodReminderEnabled ?? this.moodReminderEnabled,
      moodReminderHour: moodReminderHour ?? this.moodReminderHour,
      moodReminderMinute: moodReminderMinute ?? this.moodReminderMinute,
      weeklyReminderEnabled:
          weeklyReminderEnabled ?? this.weeklyReminderEnabled,
      weeklyReminderWeekday:
          weeklyReminderWeekday ?? this.weeklyReminderWeekday,
      weeklyReminderHour: weeklyReminderHour ?? this.weeklyReminderHour,
      weeklyReminderMinute: weeklyReminderMinute ?? this.weeklyReminderMinute,
      hideNotificationDetails:
          hideNotificationDetails ?? this.hideNotificationDetails,
      appLockEnabled: appLockEnabled ?? this.appLockEnabled,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (currentStep.present) {
      map['current_step'] = Variable<int>(currentStep.value);
    }
    if (partialData.present) {
      map['partial_data'] = Variable<String>(partialData.value);
    }
    if (moodReminderEnabled.present) {
      map['mood_reminder_enabled'] = Variable<bool>(moodReminderEnabled.value);
    }
    if (moodReminderHour.present) {
      map['mood_reminder_hour'] = Variable<int>(moodReminderHour.value);
    }
    if (moodReminderMinute.present) {
      map['mood_reminder_minute'] = Variable<int>(moodReminderMinute.value);
    }
    if (weeklyReminderEnabled.present) {
      map['weekly_reminder_enabled'] = Variable<bool>(
        weeklyReminderEnabled.value,
      );
    }
    if (weeklyReminderWeekday.present) {
      map['weekly_reminder_weekday'] = Variable<int>(
        weeklyReminderWeekday.value,
      );
    }
    if (weeklyReminderHour.present) {
      map['weekly_reminder_hour'] = Variable<int>(weeklyReminderHour.value);
    }
    if (weeklyReminderMinute.present) {
      map['weekly_reminder_minute'] = Variable<int>(weeklyReminderMinute.value);
    }
    if (hideNotificationDetails.present) {
      map['hide_notification_details'] = Variable<bool>(
        hideNotificationDetails.value,
      );
    }
    if (appLockEnabled.present) {
      map['app_lock_enabled'] = Variable<bool>(appLockEnabled.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('languageCode: $languageCode, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('currentStep: $currentStep, ')
          ..write('partialData: $partialData, ')
          ..write('moodReminderEnabled: $moodReminderEnabled, ')
          ..write('moodReminderHour: $moodReminderHour, ')
          ..write('moodReminderMinute: $moodReminderMinute, ')
          ..write('weeklyReminderEnabled: $weeklyReminderEnabled, ')
          ..write('weeklyReminderWeekday: $weeklyReminderWeekday, ')
          ..write('weeklyReminderHour: $weeklyReminderHour, ')
          ..write('weeklyReminderMinute: $weeklyReminderMinute, ')
          ..write('hideNotificationDetails: $hideNotificationDetails, ')
          ..write('appLockEnabled: $appLockEnabled, ')
          ..write('biometricEnabled: $biometricEnabled')
          ..write(')'))
        .toString();
  }
}

class $PregnancyTableTable extends PregnancyTable
    with TableInfo<$PregnancyTableTable, PregnancyTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PregnancyTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DatingMethod?, String>
  datingMethod = GeneratedColumn<String>(
    'dating_method',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DatingMethod?>($PregnancyTableTable.$converterdatingMethodn);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
  lastMenstrualPeriod =
      GeneratedColumn<String>(
        'last_menstrual_period',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $PregnancyTableTable.$converterlastMenstrualPeriodn,
      );
  static const VerificationMeta _cyclesRegularMeta = const VerificationMeta(
    'cyclesRegular',
  );
  @override
  late final GeneratedColumn<bool> cyclesRegular = GeneratedColumn<bool>(
    'cycles_regular',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cycles_regular" IN (0, 1))',
    ),
  );
  static const VerificationMeta _cycleLengthDaysMeta = const VerificationMeta(
    'cycleLengthDays',
  );
  @override
  late final GeneratedColumn<int> cycleLengthDays = GeneratedColumn<int>(
    'cycle_length_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
  conceptionDate = GeneratedColumn<String>(
    'conception_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DateTime?>($PregnancyTableTable.$converterconceptionDaten);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
  ivfTransferDate = GeneratedColumn<String>(
    'ivf_transfer_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DateTime?>($PregnancyTableTable.$converterivfTransferDaten);
  static const VerificationMeta _ivfEmbryoAgeDaysMeta = const VerificationMeta(
    'ivfEmbryoAgeDays',
  );
  @override
  late final GeneratedColumn<int> ivfEmbryoAgeDays = GeneratedColumn<int>(
    'ivf_embryo_age_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
  ultrasoundDate = GeneratedColumn<String>(
    'ultrasound_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DateTime?>($PregnancyTableTable.$converterultrasoundDaten);
  static const VerificationMeta _ultrasoundGestationalWeeksMeta =
      const VerificationMeta('ultrasoundGestationalWeeks');
  @override
  late final GeneratedColumn<int> ultrasoundGestationalWeeks =
      GeneratedColumn<int>(
        'ultrasound_gestational_weeks',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _ultrasoundGestationalDaysMeta =
      const VerificationMeta('ultrasoundGestationalDays');
  @override
  late final GeneratedColumn<int> ultrasoundGestationalDays =
      GeneratedColumn<int>(
        'ultrasound_gestational_days',
        aliasedName,
        true,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> knownDueDate =
      GeneratedColumn<String>(
        'known_due_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($PregnancyTableTable.$converterknownDueDaten);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
  providerConfirmedDueDate =
      GeneratedColumn<String>(
        'provider_confirmed_due_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $PregnancyTableTable.$converterproviderConfirmedDueDaten,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String>
  estimatedDueDate = GeneratedColumn<String>(
    'estimated_due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<DateTime?>($PregnancyTableTable.$converterestimatedDueDaten);
  static const VerificationMeta _isFirstPregnancyMeta = const VerificationMeta(
    'isFirstPregnancy',
  );
  @override
  late final GeneratedColumn<bool> isFirstPregnancy = GeneratedColumn<bool>(
    'is_first_pregnancy',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_first_pregnancy" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    datingMethod,
    lastMenstrualPeriod,
    cyclesRegular,
    cycleLengthDays,
    conceptionDate,
    ivfTransferDate,
    ivfEmbryoAgeDays,
    ultrasoundDate,
    ultrasoundGestationalWeeks,
    ultrasoundGestationalDays,
    knownDueDate,
    providerConfirmedDueDate,
    estimatedDueDate,
    isFirstPregnancy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pregnancy_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PregnancyTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('cycles_regular')) {
      context.handle(
        _cyclesRegularMeta,
        cyclesRegular.isAcceptableOrUnknown(
          data['cycles_regular']!,
          _cyclesRegularMeta,
        ),
      );
    }
    if (data.containsKey('cycle_length_days')) {
      context.handle(
        _cycleLengthDaysMeta,
        cycleLengthDays.isAcceptableOrUnknown(
          data['cycle_length_days']!,
          _cycleLengthDaysMeta,
        ),
      );
    }
    if (data.containsKey('ivf_embryo_age_days')) {
      context.handle(
        _ivfEmbryoAgeDaysMeta,
        ivfEmbryoAgeDays.isAcceptableOrUnknown(
          data['ivf_embryo_age_days']!,
          _ivfEmbryoAgeDaysMeta,
        ),
      );
    }
    if (data.containsKey('ultrasound_gestational_weeks')) {
      context.handle(
        _ultrasoundGestationalWeeksMeta,
        ultrasoundGestationalWeeks.isAcceptableOrUnknown(
          data['ultrasound_gestational_weeks']!,
          _ultrasoundGestationalWeeksMeta,
        ),
      );
    }
    if (data.containsKey('ultrasound_gestational_days')) {
      context.handle(
        _ultrasoundGestationalDaysMeta,
        ultrasoundGestationalDays.isAcceptableOrUnknown(
          data['ultrasound_gestational_days']!,
          _ultrasoundGestationalDaysMeta,
        ),
      );
    }
    if (data.containsKey('is_first_pregnancy')) {
      context.handle(
        _isFirstPregnancyMeta,
        isFirstPregnancy.isAcceptableOrUnknown(
          data['is_first_pregnancy']!,
          _isFirstPregnancyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PregnancyTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PregnancyTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      datingMethod: $PregnancyTableTable.$converterdatingMethodn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}dating_method'],
        ),
      ),
      lastMenstrualPeriod: $PregnancyTableTable.$converterlastMenstrualPeriodn
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}last_menstrual_period'],
            ),
          ),
      cyclesRegular: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cycles_regular'],
      ),
      cycleLengthDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_length_days'],
      ),
      conceptionDate: $PregnancyTableTable.$converterconceptionDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}conception_date'],
        ),
      ),
      ivfTransferDate: $PregnancyTableTable.$converterivfTransferDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ivf_transfer_date'],
        ),
      ),
      ivfEmbryoAgeDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ivf_embryo_age_days'],
      ),
      ultrasoundDate: $PregnancyTableTable.$converterultrasoundDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ultrasound_date'],
        ),
      ),
      ultrasoundGestationalWeeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ultrasound_gestational_weeks'],
      ),
      ultrasoundGestationalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ultrasound_gestational_days'],
      ),
      knownDueDate: $PregnancyTableTable.$converterknownDueDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}known_due_date'],
        ),
      ),
      providerConfirmedDueDate: $PregnancyTableTable
          .$converterproviderConfirmedDueDaten
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}provider_confirmed_due_date'],
            ),
          ),
      estimatedDueDate: $PregnancyTableTable.$converterestimatedDueDaten
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}estimated_due_date'],
            ),
          ),
      isFirstPregnancy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_first_pregnancy'],
      ),
    );
  }

  @override
  $PregnancyTableTable createAlias(String alias) {
    return $PregnancyTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<DatingMethod, String, String>
  $converterdatingMethod = const EnumNameConverter<DatingMethod>(
    DatingMethod.values,
  );
  static JsonTypeConverter2<DatingMethod?, String?, String?>
  $converterdatingMethodn = JsonTypeConverter2.asNullable(
    $converterdatingMethod,
  );
  static TypeConverter<DateTime, String> $converterlastMenstrualPeriod =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterlastMenstrualPeriodn =
      NullAwareTypeConverter.wrap($converterlastMenstrualPeriod);
  static TypeConverter<DateTime, String> $converterconceptionDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterconceptionDaten =
      NullAwareTypeConverter.wrap($converterconceptionDate);
  static TypeConverter<DateTime, String> $converterivfTransferDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterivfTransferDaten =
      NullAwareTypeConverter.wrap($converterivfTransferDate);
  static TypeConverter<DateTime, String> $converterultrasoundDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterultrasoundDaten =
      NullAwareTypeConverter.wrap($converterultrasoundDate);
  static TypeConverter<DateTime, String> $converterknownDueDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterknownDueDaten =
      NullAwareTypeConverter.wrap($converterknownDueDate);
  static TypeConverter<DateTime, String> $converterproviderConfirmedDueDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterproviderConfirmedDueDaten =
      NullAwareTypeConverter.wrap($converterproviderConfirmedDueDate);
  static TypeConverter<DateTime, String> $converterestimatedDueDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterestimatedDueDaten =
      NullAwareTypeConverter.wrap($converterestimatedDueDate);
}

class PregnancyTableData extends DataClass
    implements Insertable<PregnancyTableData> {
  final int id;
  final DatingMethod? datingMethod;
  final DateTime? lastMenstrualPeriod;
  final bool? cyclesRegular;
  final int? cycleLengthDays;
  final DateTime? conceptionDate;
  final DateTime? ivfTransferDate;
  final int? ivfEmbryoAgeDays;
  final DateTime? ultrasoundDate;
  final int? ultrasoundGestationalWeeks;
  final int? ultrasoundGestationalDays;
  final DateTime? knownDueDate;
  final DateTime? providerConfirmedDueDate;
  final DateTime? estimatedDueDate;
  final bool? isFirstPregnancy;
  const PregnancyTableData({
    required this.id,
    this.datingMethod,
    this.lastMenstrualPeriod,
    this.cyclesRegular,
    this.cycleLengthDays,
    this.conceptionDate,
    this.ivfTransferDate,
    this.ivfEmbryoAgeDays,
    this.ultrasoundDate,
    this.ultrasoundGestationalWeeks,
    this.ultrasoundGestationalDays,
    this.knownDueDate,
    this.providerConfirmedDueDate,
    this.estimatedDueDate,
    this.isFirstPregnancy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || datingMethod != null) {
      map['dating_method'] = Variable<String>(
        $PregnancyTableTable.$converterdatingMethodn.toSql(datingMethod),
      );
    }
    if (!nullToAbsent || lastMenstrualPeriod != null) {
      map['last_menstrual_period'] = Variable<String>(
        $PregnancyTableTable.$converterlastMenstrualPeriodn.toSql(
          lastMenstrualPeriod,
        ),
      );
    }
    if (!nullToAbsent || cyclesRegular != null) {
      map['cycles_regular'] = Variable<bool>(cyclesRegular);
    }
    if (!nullToAbsent || cycleLengthDays != null) {
      map['cycle_length_days'] = Variable<int>(cycleLengthDays);
    }
    if (!nullToAbsent || conceptionDate != null) {
      map['conception_date'] = Variable<String>(
        $PregnancyTableTable.$converterconceptionDaten.toSql(conceptionDate),
      );
    }
    if (!nullToAbsent || ivfTransferDate != null) {
      map['ivf_transfer_date'] = Variable<String>(
        $PregnancyTableTable.$converterivfTransferDaten.toSql(ivfTransferDate),
      );
    }
    if (!nullToAbsent || ivfEmbryoAgeDays != null) {
      map['ivf_embryo_age_days'] = Variable<int>(ivfEmbryoAgeDays);
    }
    if (!nullToAbsent || ultrasoundDate != null) {
      map['ultrasound_date'] = Variable<String>(
        $PregnancyTableTable.$converterultrasoundDaten.toSql(ultrasoundDate),
      );
    }
    if (!nullToAbsent || ultrasoundGestationalWeeks != null) {
      map['ultrasound_gestational_weeks'] = Variable<int>(
        ultrasoundGestationalWeeks,
      );
    }
    if (!nullToAbsent || ultrasoundGestationalDays != null) {
      map['ultrasound_gestational_days'] = Variable<int>(
        ultrasoundGestationalDays,
      );
    }
    if (!nullToAbsent || knownDueDate != null) {
      map['known_due_date'] = Variable<String>(
        $PregnancyTableTable.$converterknownDueDaten.toSql(knownDueDate),
      );
    }
    if (!nullToAbsent || providerConfirmedDueDate != null) {
      map['provider_confirmed_due_date'] = Variable<String>(
        $PregnancyTableTable.$converterproviderConfirmedDueDaten.toSql(
          providerConfirmedDueDate,
        ),
      );
    }
    if (!nullToAbsent || estimatedDueDate != null) {
      map['estimated_due_date'] = Variable<String>(
        $PregnancyTableTable.$converterestimatedDueDaten.toSql(
          estimatedDueDate,
        ),
      );
    }
    if (!nullToAbsent || isFirstPregnancy != null) {
      map['is_first_pregnancy'] = Variable<bool>(isFirstPregnancy);
    }
    return map;
  }

  PregnancyTableCompanion toCompanion(bool nullToAbsent) {
    return PregnancyTableCompanion(
      id: Value(id),
      datingMethod: datingMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(datingMethod),
      lastMenstrualPeriod: lastMenstrualPeriod == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMenstrualPeriod),
      cyclesRegular: cyclesRegular == null && nullToAbsent
          ? const Value.absent()
          : Value(cyclesRegular),
      cycleLengthDays: cycleLengthDays == null && nullToAbsent
          ? const Value.absent()
          : Value(cycleLengthDays),
      conceptionDate: conceptionDate == null && nullToAbsent
          ? const Value.absent()
          : Value(conceptionDate),
      ivfTransferDate: ivfTransferDate == null && nullToAbsent
          ? const Value.absent()
          : Value(ivfTransferDate),
      ivfEmbryoAgeDays: ivfEmbryoAgeDays == null && nullToAbsent
          ? const Value.absent()
          : Value(ivfEmbryoAgeDays),
      ultrasoundDate: ultrasoundDate == null && nullToAbsent
          ? const Value.absent()
          : Value(ultrasoundDate),
      ultrasoundGestationalWeeks:
          ultrasoundGestationalWeeks == null && nullToAbsent
          ? const Value.absent()
          : Value(ultrasoundGestationalWeeks),
      ultrasoundGestationalDays:
          ultrasoundGestationalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(ultrasoundGestationalDays),
      knownDueDate: knownDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(knownDueDate),
      providerConfirmedDueDate: providerConfirmedDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(providerConfirmedDueDate),
      estimatedDueDate: estimatedDueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(estimatedDueDate),
      isFirstPregnancy: isFirstPregnancy == null && nullToAbsent
          ? const Value.absent()
          : Value(isFirstPregnancy),
    );
  }

  factory PregnancyTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PregnancyTableData(
      id: serializer.fromJson<int>(json['id']),
      datingMethod: $PregnancyTableTable.$converterdatingMethodn.fromJson(
        serializer.fromJson<String?>(json['datingMethod']),
      ),
      lastMenstrualPeriod: serializer.fromJson<DateTime?>(
        json['lastMenstrualPeriod'],
      ),
      cyclesRegular: serializer.fromJson<bool?>(json['cyclesRegular']),
      cycleLengthDays: serializer.fromJson<int?>(json['cycleLengthDays']),
      conceptionDate: serializer.fromJson<DateTime?>(json['conceptionDate']),
      ivfTransferDate: serializer.fromJson<DateTime?>(json['ivfTransferDate']),
      ivfEmbryoAgeDays: serializer.fromJson<int?>(json['ivfEmbryoAgeDays']),
      ultrasoundDate: serializer.fromJson<DateTime?>(json['ultrasoundDate']),
      ultrasoundGestationalWeeks: serializer.fromJson<int?>(
        json['ultrasoundGestationalWeeks'],
      ),
      ultrasoundGestationalDays: serializer.fromJson<int?>(
        json['ultrasoundGestationalDays'],
      ),
      knownDueDate: serializer.fromJson<DateTime?>(json['knownDueDate']),
      providerConfirmedDueDate: serializer.fromJson<DateTime?>(
        json['providerConfirmedDueDate'],
      ),
      estimatedDueDate: serializer.fromJson<DateTime?>(
        json['estimatedDueDate'],
      ),
      isFirstPregnancy: serializer.fromJson<bool?>(json['isFirstPregnancy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'datingMethod': serializer.toJson<String?>(
        $PregnancyTableTable.$converterdatingMethodn.toJson(datingMethod),
      ),
      'lastMenstrualPeriod': serializer.toJson<DateTime?>(lastMenstrualPeriod),
      'cyclesRegular': serializer.toJson<bool?>(cyclesRegular),
      'cycleLengthDays': serializer.toJson<int?>(cycleLengthDays),
      'conceptionDate': serializer.toJson<DateTime?>(conceptionDate),
      'ivfTransferDate': serializer.toJson<DateTime?>(ivfTransferDate),
      'ivfEmbryoAgeDays': serializer.toJson<int?>(ivfEmbryoAgeDays),
      'ultrasoundDate': serializer.toJson<DateTime?>(ultrasoundDate),
      'ultrasoundGestationalWeeks': serializer.toJson<int?>(
        ultrasoundGestationalWeeks,
      ),
      'ultrasoundGestationalDays': serializer.toJson<int?>(
        ultrasoundGestationalDays,
      ),
      'knownDueDate': serializer.toJson<DateTime?>(knownDueDate),
      'providerConfirmedDueDate': serializer.toJson<DateTime?>(
        providerConfirmedDueDate,
      ),
      'estimatedDueDate': serializer.toJson<DateTime?>(estimatedDueDate),
      'isFirstPregnancy': serializer.toJson<bool?>(isFirstPregnancy),
    };
  }

  PregnancyTableData copyWith({
    int? id,
    Value<DatingMethod?> datingMethod = const Value.absent(),
    Value<DateTime?> lastMenstrualPeriod = const Value.absent(),
    Value<bool?> cyclesRegular = const Value.absent(),
    Value<int?> cycleLengthDays = const Value.absent(),
    Value<DateTime?> conceptionDate = const Value.absent(),
    Value<DateTime?> ivfTransferDate = const Value.absent(),
    Value<int?> ivfEmbryoAgeDays = const Value.absent(),
    Value<DateTime?> ultrasoundDate = const Value.absent(),
    Value<int?> ultrasoundGestationalWeeks = const Value.absent(),
    Value<int?> ultrasoundGestationalDays = const Value.absent(),
    Value<DateTime?> knownDueDate = const Value.absent(),
    Value<DateTime?> providerConfirmedDueDate = const Value.absent(),
    Value<DateTime?> estimatedDueDate = const Value.absent(),
    Value<bool?> isFirstPregnancy = const Value.absent(),
  }) => PregnancyTableData(
    id: id ?? this.id,
    datingMethod: datingMethod.present ? datingMethod.value : this.datingMethod,
    lastMenstrualPeriod: lastMenstrualPeriod.present
        ? lastMenstrualPeriod.value
        : this.lastMenstrualPeriod,
    cyclesRegular: cyclesRegular.present
        ? cyclesRegular.value
        : this.cyclesRegular,
    cycleLengthDays: cycleLengthDays.present
        ? cycleLengthDays.value
        : this.cycleLengthDays,
    conceptionDate: conceptionDate.present
        ? conceptionDate.value
        : this.conceptionDate,
    ivfTransferDate: ivfTransferDate.present
        ? ivfTransferDate.value
        : this.ivfTransferDate,
    ivfEmbryoAgeDays: ivfEmbryoAgeDays.present
        ? ivfEmbryoAgeDays.value
        : this.ivfEmbryoAgeDays,
    ultrasoundDate: ultrasoundDate.present
        ? ultrasoundDate.value
        : this.ultrasoundDate,
    ultrasoundGestationalWeeks: ultrasoundGestationalWeeks.present
        ? ultrasoundGestationalWeeks.value
        : this.ultrasoundGestationalWeeks,
    ultrasoundGestationalDays: ultrasoundGestationalDays.present
        ? ultrasoundGestationalDays.value
        : this.ultrasoundGestationalDays,
    knownDueDate: knownDueDate.present ? knownDueDate.value : this.knownDueDate,
    providerConfirmedDueDate: providerConfirmedDueDate.present
        ? providerConfirmedDueDate.value
        : this.providerConfirmedDueDate,
    estimatedDueDate: estimatedDueDate.present
        ? estimatedDueDate.value
        : this.estimatedDueDate,
    isFirstPregnancy: isFirstPregnancy.present
        ? isFirstPregnancy.value
        : this.isFirstPregnancy,
  );
  PregnancyTableData copyWithCompanion(PregnancyTableCompanion data) {
    return PregnancyTableData(
      id: data.id.present ? data.id.value : this.id,
      datingMethod: data.datingMethod.present
          ? data.datingMethod.value
          : this.datingMethod,
      lastMenstrualPeriod: data.lastMenstrualPeriod.present
          ? data.lastMenstrualPeriod.value
          : this.lastMenstrualPeriod,
      cyclesRegular: data.cyclesRegular.present
          ? data.cyclesRegular.value
          : this.cyclesRegular,
      cycleLengthDays: data.cycleLengthDays.present
          ? data.cycleLengthDays.value
          : this.cycleLengthDays,
      conceptionDate: data.conceptionDate.present
          ? data.conceptionDate.value
          : this.conceptionDate,
      ivfTransferDate: data.ivfTransferDate.present
          ? data.ivfTransferDate.value
          : this.ivfTransferDate,
      ivfEmbryoAgeDays: data.ivfEmbryoAgeDays.present
          ? data.ivfEmbryoAgeDays.value
          : this.ivfEmbryoAgeDays,
      ultrasoundDate: data.ultrasoundDate.present
          ? data.ultrasoundDate.value
          : this.ultrasoundDate,
      ultrasoundGestationalWeeks: data.ultrasoundGestationalWeeks.present
          ? data.ultrasoundGestationalWeeks.value
          : this.ultrasoundGestationalWeeks,
      ultrasoundGestationalDays: data.ultrasoundGestationalDays.present
          ? data.ultrasoundGestationalDays.value
          : this.ultrasoundGestationalDays,
      knownDueDate: data.knownDueDate.present
          ? data.knownDueDate.value
          : this.knownDueDate,
      providerConfirmedDueDate: data.providerConfirmedDueDate.present
          ? data.providerConfirmedDueDate.value
          : this.providerConfirmedDueDate,
      estimatedDueDate: data.estimatedDueDate.present
          ? data.estimatedDueDate.value
          : this.estimatedDueDate,
      isFirstPregnancy: data.isFirstPregnancy.present
          ? data.isFirstPregnancy.value
          : this.isFirstPregnancy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PregnancyTableData(')
          ..write('id: $id, ')
          ..write('datingMethod: $datingMethod, ')
          ..write('lastMenstrualPeriod: $lastMenstrualPeriod, ')
          ..write('cyclesRegular: $cyclesRegular, ')
          ..write('cycleLengthDays: $cycleLengthDays, ')
          ..write('conceptionDate: $conceptionDate, ')
          ..write('ivfTransferDate: $ivfTransferDate, ')
          ..write('ivfEmbryoAgeDays: $ivfEmbryoAgeDays, ')
          ..write('ultrasoundDate: $ultrasoundDate, ')
          ..write('ultrasoundGestationalWeeks: $ultrasoundGestationalWeeks, ')
          ..write('ultrasoundGestationalDays: $ultrasoundGestationalDays, ')
          ..write('knownDueDate: $knownDueDate, ')
          ..write('providerConfirmedDueDate: $providerConfirmedDueDate, ')
          ..write('estimatedDueDate: $estimatedDueDate, ')
          ..write('isFirstPregnancy: $isFirstPregnancy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    datingMethod,
    lastMenstrualPeriod,
    cyclesRegular,
    cycleLengthDays,
    conceptionDate,
    ivfTransferDate,
    ivfEmbryoAgeDays,
    ultrasoundDate,
    ultrasoundGestationalWeeks,
    ultrasoundGestationalDays,
    knownDueDate,
    providerConfirmedDueDate,
    estimatedDueDate,
    isFirstPregnancy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PregnancyTableData &&
          other.id == this.id &&
          other.datingMethod == this.datingMethod &&
          other.lastMenstrualPeriod == this.lastMenstrualPeriod &&
          other.cyclesRegular == this.cyclesRegular &&
          other.cycleLengthDays == this.cycleLengthDays &&
          other.conceptionDate == this.conceptionDate &&
          other.ivfTransferDate == this.ivfTransferDate &&
          other.ivfEmbryoAgeDays == this.ivfEmbryoAgeDays &&
          other.ultrasoundDate == this.ultrasoundDate &&
          other.ultrasoundGestationalWeeks == this.ultrasoundGestationalWeeks &&
          other.ultrasoundGestationalDays == this.ultrasoundGestationalDays &&
          other.knownDueDate == this.knownDueDate &&
          other.providerConfirmedDueDate == this.providerConfirmedDueDate &&
          other.estimatedDueDate == this.estimatedDueDate &&
          other.isFirstPregnancy == this.isFirstPregnancy);
}

class PregnancyTableCompanion extends UpdateCompanion<PregnancyTableData> {
  final Value<int> id;
  final Value<DatingMethod?> datingMethod;
  final Value<DateTime?> lastMenstrualPeriod;
  final Value<bool?> cyclesRegular;
  final Value<int?> cycleLengthDays;
  final Value<DateTime?> conceptionDate;
  final Value<DateTime?> ivfTransferDate;
  final Value<int?> ivfEmbryoAgeDays;
  final Value<DateTime?> ultrasoundDate;
  final Value<int?> ultrasoundGestationalWeeks;
  final Value<int?> ultrasoundGestationalDays;
  final Value<DateTime?> knownDueDate;
  final Value<DateTime?> providerConfirmedDueDate;
  final Value<DateTime?> estimatedDueDate;
  final Value<bool?> isFirstPregnancy;
  const PregnancyTableCompanion({
    this.id = const Value.absent(),
    this.datingMethod = const Value.absent(),
    this.lastMenstrualPeriod = const Value.absent(),
    this.cyclesRegular = const Value.absent(),
    this.cycleLengthDays = const Value.absent(),
    this.conceptionDate = const Value.absent(),
    this.ivfTransferDate = const Value.absent(),
    this.ivfEmbryoAgeDays = const Value.absent(),
    this.ultrasoundDate = const Value.absent(),
    this.ultrasoundGestationalWeeks = const Value.absent(),
    this.ultrasoundGestationalDays = const Value.absent(),
    this.knownDueDate = const Value.absent(),
    this.providerConfirmedDueDate = const Value.absent(),
    this.estimatedDueDate = const Value.absent(),
    this.isFirstPregnancy = const Value.absent(),
  });
  PregnancyTableCompanion.insert({
    this.id = const Value.absent(),
    this.datingMethod = const Value.absent(),
    this.lastMenstrualPeriod = const Value.absent(),
    this.cyclesRegular = const Value.absent(),
    this.cycleLengthDays = const Value.absent(),
    this.conceptionDate = const Value.absent(),
    this.ivfTransferDate = const Value.absent(),
    this.ivfEmbryoAgeDays = const Value.absent(),
    this.ultrasoundDate = const Value.absent(),
    this.ultrasoundGestationalWeeks = const Value.absent(),
    this.ultrasoundGestationalDays = const Value.absent(),
    this.knownDueDate = const Value.absent(),
    this.providerConfirmedDueDate = const Value.absent(),
    this.estimatedDueDate = const Value.absent(),
    this.isFirstPregnancy = const Value.absent(),
  });
  static Insertable<PregnancyTableData> custom({
    Expression<int>? id,
    Expression<String>? datingMethod,
    Expression<String>? lastMenstrualPeriod,
    Expression<bool>? cyclesRegular,
    Expression<int>? cycleLengthDays,
    Expression<String>? conceptionDate,
    Expression<String>? ivfTransferDate,
    Expression<int>? ivfEmbryoAgeDays,
    Expression<String>? ultrasoundDate,
    Expression<int>? ultrasoundGestationalWeeks,
    Expression<int>? ultrasoundGestationalDays,
    Expression<String>? knownDueDate,
    Expression<String>? providerConfirmedDueDate,
    Expression<String>? estimatedDueDate,
    Expression<bool>? isFirstPregnancy,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (datingMethod != null) 'dating_method': datingMethod,
      if (lastMenstrualPeriod != null)
        'last_menstrual_period': lastMenstrualPeriod,
      if (cyclesRegular != null) 'cycles_regular': cyclesRegular,
      if (cycleLengthDays != null) 'cycle_length_days': cycleLengthDays,
      if (conceptionDate != null) 'conception_date': conceptionDate,
      if (ivfTransferDate != null) 'ivf_transfer_date': ivfTransferDate,
      if (ivfEmbryoAgeDays != null) 'ivf_embryo_age_days': ivfEmbryoAgeDays,
      if (ultrasoundDate != null) 'ultrasound_date': ultrasoundDate,
      if (ultrasoundGestationalWeeks != null)
        'ultrasound_gestational_weeks': ultrasoundGestationalWeeks,
      if (ultrasoundGestationalDays != null)
        'ultrasound_gestational_days': ultrasoundGestationalDays,
      if (knownDueDate != null) 'known_due_date': knownDueDate,
      if (providerConfirmedDueDate != null)
        'provider_confirmed_due_date': providerConfirmedDueDate,
      if (estimatedDueDate != null) 'estimated_due_date': estimatedDueDate,
      if (isFirstPregnancy != null) 'is_first_pregnancy': isFirstPregnancy,
    });
  }

  PregnancyTableCompanion copyWith({
    Value<int>? id,
    Value<DatingMethod?>? datingMethod,
    Value<DateTime?>? lastMenstrualPeriod,
    Value<bool?>? cyclesRegular,
    Value<int?>? cycleLengthDays,
    Value<DateTime?>? conceptionDate,
    Value<DateTime?>? ivfTransferDate,
    Value<int?>? ivfEmbryoAgeDays,
    Value<DateTime?>? ultrasoundDate,
    Value<int?>? ultrasoundGestationalWeeks,
    Value<int?>? ultrasoundGestationalDays,
    Value<DateTime?>? knownDueDate,
    Value<DateTime?>? providerConfirmedDueDate,
    Value<DateTime?>? estimatedDueDate,
    Value<bool?>? isFirstPregnancy,
  }) {
    return PregnancyTableCompanion(
      id: id ?? this.id,
      datingMethod: datingMethod ?? this.datingMethod,
      lastMenstrualPeriod: lastMenstrualPeriod ?? this.lastMenstrualPeriod,
      cyclesRegular: cyclesRegular ?? this.cyclesRegular,
      cycleLengthDays: cycleLengthDays ?? this.cycleLengthDays,
      conceptionDate: conceptionDate ?? this.conceptionDate,
      ivfTransferDate: ivfTransferDate ?? this.ivfTransferDate,
      ivfEmbryoAgeDays: ivfEmbryoAgeDays ?? this.ivfEmbryoAgeDays,
      ultrasoundDate: ultrasoundDate ?? this.ultrasoundDate,
      ultrasoundGestationalWeeks:
          ultrasoundGestationalWeeks ?? this.ultrasoundGestationalWeeks,
      ultrasoundGestationalDays:
          ultrasoundGestationalDays ?? this.ultrasoundGestationalDays,
      knownDueDate: knownDueDate ?? this.knownDueDate,
      providerConfirmedDueDate:
          providerConfirmedDueDate ?? this.providerConfirmedDueDate,
      estimatedDueDate: estimatedDueDate ?? this.estimatedDueDate,
      isFirstPregnancy: isFirstPregnancy ?? this.isFirstPregnancy,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (datingMethod.present) {
      map['dating_method'] = Variable<String>(
        $PregnancyTableTable.$converterdatingMethodn.toSql(datingMethod.value),
      );
    }
    if (lastMenstrualPeriod.present) {
      map['last_menstrual_period'] = Variable<String>(
        $PregnancyTableTable.$converterlastMenstrualPeriodn.toSql(
          lastMenstrualPeriod.value,
        ),
      );
    }
    if (cyclesRegular.present) {
      map['cycles_regular'] = Variable<bool>(cyclesRegular.value);
    }
    if (cycleLengthDays.present) {
      map['cycle_length_days'] = Variable<int>(cycleLengthDays.value);
    }
    if (conceptionDate.present) {
      map['conception_date'] = Variable<String>(
        $PregnancyTableTable.$converterconceptionDaten.toSql(
          conceptionDate.value,
        ),
      );
    }
    if (ivfTransferDate.present) {
      map['ivf_transfer_date'] = Variable<String>(
        $PregnancyTableTable.$converterivfTransferDaten.toSql(
          ivfTransferDate.value,
        ),
      );
    }
    if (ivfEmbryoAgeDays.present) {
      map['ivf_embryo_age_days'] = Variable<int>(ivfEmbryoAgeDays.value);
    }
    if (ultrasoundDate.present) {
      map['ultrasound_date'] = Variable<String>(
        $PregnancyTableTable.$converterultrasoundDaten.toSql(
          ultrasoundDate.value,
        ),
      );
    }
    if (ultrasoundGestationalWeeks.present) {
      map['ultrasound_gestational_weeks'] = Variable<int>(
        ultrasoundGestationalWeeks.value,
      );
    }
    if (ultrasoundGestationalDays.present) {
      map['ultrasound_gestational_days'] = Variable<int>(
        ultrasoundGestationalDays.value,
      );
    }
    if (knownDueDate.present) {
      map['known_due_date'] = Variable<String>(
        $PregnancyTableTable.$converterknownDueDaten.toSql(knownDueDate.value),
      );
    }
    if (providerConfirmedDueDate.present) {
      map['provider_confirmed_due_date'] = Variable<String>(
        $PregnancyTableTable.$converterproviderConfirmedDueDaten.toSql(
          providerConfirmedDueDate.value,
        ),
      );
    }
    if (estimatedDueDate.present) {
      map['estimated_due_date'] = Variable<String>(
        $PregnancyTableTable.$converterestimatedDueDaten.toSql(
          estimatedDueDate.value,
        ),
      );
    }
    if (isFirstPregnancy.present) {
      map['is_first_pregnancy'] = Variable<bool>(isFirstPregnancy.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PregnancyTableCompanion(')
          ..write('id: $id, ')
          ..write('datingMethod: $datingMethod, ')
          ..write('lastMenstrualPeriod: $lastMenstrualPeriod, ')
          ..write('cyclesRegular: $cyclesRegular, ')
          ..write('cycleLengthDays: $cycleLengthDays, ')
          ..write('conceptionDate: $conceptionDate, ')
          ..write('ivfTransferDate: $ivfTransferDate, ')
          ..write('ivfEmbryoAgeDays: $ivfEmbryoAgeDays, ')
          ..write('ultrasoundDate: $ultrasoundDate, ')
          ..write('ultrasoundGestationalWeeks: $ultrasoundGestationalWeeks, ')
          ..write('ultrasoundGestationalDays: $ultrasoundGestationalDays, ')
          ..write('knownDueDate: $knownDueDate, ')
          ..write('providerConfirmedDueDate: $providerConfirmedDueDate, ')
          ..write('estimatedDueDate: $estimatedDueDate, ')
          ..write('isFirstPregnancy: $isFirstPregnancy')
          ..write(')'))
        .toString();
  }
}

class $JournalEntriesTableTable extends JournalEntriesTable
    with TableInfo<$JournalEntriesTableTable, JournalEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JournalEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryTypeMeta = const VerificationMeta(
    'entryType',
  );
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedEntityTypeMeta = const VerificationMeta(
    'linkedEntityType',
  );
  @override
  late final GeneratedColumn<String> linkedEntityType = GeneratedColumn<String>(
    'linked_entity_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _linkedEntityIdMeta = const VerificationMeta(
    'linkedEntityId',
  );
  @override
  late final GeneratedColumn<String> linkedEntityId = GeneratedColumn<String>(
    'linked_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entryType,
    title,
    body,
    createdAt,
    updatedAt,
    linkedEntityType,
    linkedEntityId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'journal_entries_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<JournalEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entry_type')) {
      context.handle(
        _entryTypeMeta,
        entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entryTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('linked_entity_type')) {
      context.handle(
        _linkedEntityTypeMeta,
        linkedEntityType.isAcceptableOrUnknown(
          data['linked_entity_type']!,
          _linkedEntityTypeMeta,
        ),
      );
    }
    if (data.containsKey('linked_entity_id')) {
      context.handle(
        _linkedEntityIdMeta,
        linkedEntityId.isAcceptableOrUnknown(
          data['linked_entity_id']!,
          _linkedEntityIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  JournalEntriesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JournalEntriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_type'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      ),
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      linkedEntityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_entity_type'],
      ),
      linkedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_entity_id'],
      ),
    );
  }

  @override
  $JournalEntriesTableTable createAlias(String alias) {
    return $JournalEntriesTableTable(attachedDatabase, alias);
  }
}

class JournalEntriesTableData extends DataClass
    implements Insertable<JournalEntriesTableData> {
  final String id;
  final String entryType;
  final String? title;
  final String body;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? linkedEntityType;
  final String? linkedEntityId;
  const JournalEntriesTableData({
    required this.id,
    required this.entryType,
    this.title,
    required this.body,
    required this.createdAt,
    this.updatedAt,
    this.linkedEntityType,
    this.linkedEntityId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entry_type'] = Variable<String>(entryType);
    if (!nullToAbsent || title != null) {
      map['title'] = Variable<String>(title);
    }
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || linkedEntityType != null) {
      map['linked_entity_type'] = Variable<String>(linkedEntityType);
    }
    if (!nullToAbsent || linkedEntityId != null) {
      map['linked_entity_id'] = Variable<String>(linkedEntityId);
    }
    return map;
  }

  JournalEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return JournalEntriesTableCompanion(
      id: Value(id),
      entryType: Value(entryType),
      title: title == null && nullToAbsent
          ? const Value.absent()
          : Value(title),
      body: Value(body),
      createdAt: Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      linkedEntityType: linkedEntityType == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedEntityType),
      linkedEntityId: linkedEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedEntityId),
    );
  }

  factory JournalEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JournalEntriesTableData(
      id: serializer.fromJson<String>(json['id']),
      entryType: serializer.fromJson<String>(json['entryType']),
      title: serializer.fromJson<String?>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      linkedEntityType: serializer.fromJson<String?>(json['linkedEntityType']),
      linkedEntityId: serializer.fromJson<String?>(json['linkedEntityId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entryType': serializer.toJson<String>(entryType),
      'title': serializer.toJson<String?>(title),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'linkedEntityType': serializer.toJson<String?>(linkedEntityType),
      'linkedEntityId': serializer.toJson<String?>(linkedEntityId),
    };
  }

  JournalEntriesTableData copyWith({
    String? id,
    String? entryType,
    Value<String?> title = const Value.absent(),
    String? body,
    DateTime? createdAt,
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<String?> linkedEntityType = const Value.absent(),
    Value<String?> linkedEntityId = const Value.absent(),
  }) => JournalEntriesTableData(
    id: id ?? this.id,
    entryType: entryType ?? this.entryType,
    title: title.present ? title.value : this.title,
    body: body ?? this.body,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    linkedEntityType: linkedEntityType.present
        ? linkedEntityType.value
        : this.linkedEntityType,
    linkedEntityId: linkedEntityId.present
        ? linkedEntityId.value
        : this.linkedEntityId,
  );
  JournalEntriesTableData copyWithCompanion(JournalEntriesTableCompanion data) {
    return JournalEntriesTableData(
      id: data.id.present ? data.id.value : this.id,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      linkedEntityType: data.linkedEntityType.present
          ? data.linkedEntityType.value
          : this.linkedEntityType,
      linkedEntityId: data.linkedEntityId.present
          ? data.linkedEntityId.value
          : this.linkedEntityId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesTableData(')
          ..write('id: $id, ')
          ..write('entryType: $entryType, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('linkedEntityType: $linkedEntityType, ')
          ..write('linkedEntityId: $linkedEntityId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entryType,
    title,
    body,
    createdAt,
    updatedAt,
    linkedEntityType,
    linkedEntityId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JournalEntriesTableData &&
          other.id == this.id &&
          other.entryType == this.entryType &&
          other.title == this.title &&
          other.body == this.body &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.linkedEntityType == this.linkedEntityType &&
          other.linkedEntityId == this.linkedEntityId);
}

class JournalEntriesTableCompanion
    extends UpdateCompanion<JournalEntriesTableData> {
  final Value<String> id;
  final Value<String> entryType;
  final Value<String?> title;
  final Value<String> body;
  final Value<DateTime> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<String?> linkedEntityType;
  final Value<String?> linkedEntityId;
  final Value<int> rowid;
  const JournalEntriesTableCompanion({
    this.id = const Value.absent(),
    this.entryType = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.linkedEntityType = const Value.absent(),
    this.linkedEntityId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  JournalEntriesTableCompanion.insert({
    required String id,
    required String entryType,
    this.title = const Value.absent(),
    required String body,
    required DateTime createdAt,
    this.updatedAt = const Value.absent(),
    this.linkedEntityType = const Value.absent(),
    this.linkedEntityId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entryType = Value(entryType),
       body = Value(body),
       createdAt = Value(createdAt);
  static Insertable<JournalEntriesTableData> custom({
    Expression<String>? id,
    Expression<String>? entryType,
    Expression<String>? title,
    Expression<String>? body,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? linkedEntityType,
    Expression<String>? linkedEntityId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entryType != null) 'entry_type': entryType,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (linkedEntityType != null) 'linked_entity_type': linkedEntityType,
      if (linkedEntityId != null) 'linked_entity_id': linkedEntityId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  JournalEntriesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? entryType,
    Value<String?>? title,
    Value<String>? body,
    Value<DateTime>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<String?>? linkedEntityType,
    Value<String?>? linkedEntityId,
    Value<int>? rowid,
  }) {
    return JournalEntriesTableCompanion(
      id: id ?? this.id,
      entryType: entryType ?? this.entryType,
      title: title ?? this.title,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      linkedEntityType: linkedEntityType ?? this.linkedEntityType,
      linkedEntityId: linkedEntityId ?? this.linkedEntityId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (linkedEntityType.present) {
      map['linked_entity_type'] = Variable<String>(linkedEntityType.value);
    }
    if (linkedEntityId.present) {
      map['linked_entity_id'] = Variable<String>(linkedEntityId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JournalEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('entryType: $entryType, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('linkedEntityType: $linkedEntityType, ')
          ..write('linkedEntityId: $linkedEntityId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MoodEntriesTableTable extends MoodEntriesTable
    with TableInfo<$MoodEntriesTableTable, MoodEntriesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MoodEntriesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MoodType, String> mood =
      GeneratedColumn<String>(
        'mood',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MoodType>($MoodEntriesTableTable.$convertermood);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offeredSupportMeta = const VerificationMeta(
    'offeredSupport',
  );
  @override
  late final GeneratedColumn<bool> offeredSupport = GeneratedColumn<bool>(
    'offered_support',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("offered_support" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MoodSupportResponse, String>
  supportResponse =
      GeneratedColumn<String>(
        'support_response',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(MoodSupportResponse.none.name),
      ).withConverter<MoodSupportResponse>(
        $MoodEntriesTableTable.$convertersupportResponse,
      );
  static const VerificationMeta _journalEntryIdMeta = const VerificationMeta(
    'journalEntryId',
  );
  @override
  late final GeneratedColumn<String> journalEntryId = GeneratedColumn<String>(
    'journal_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    createdAt,
    mood,
    note,
    offeredSupport,
    supportResponse,
    journalEntryId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mood_entries_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MoodEntriesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('offered_support')) {
      context.handle(
        _offeredSupportMeta,
        offeredSupport.isAcceptableOrUnknown(
          data['offered_support']!,
          _offeredSupportMeta,
        ),
      );
    }
    if (data.containsKey('journal_entry_id')) {
      context.handle(
        _journalEntryIdMeta,
        journalEntryId.isAcceptableOrUnknown(
          data['journal_entry_id']!,
          _journalEntryIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {date},
  ];
  @override
  MoodEntriesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MoodEntriesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      mood: $MoodEntriesTableTable.$convertermood.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mood'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      offeredSupport: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}offered_support'],
      )!,
      supportResponse: $MoodEntriesTableTable.$convertersupportResponse.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}support_response'],
        )!,
      ),
      journalEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}journal_entry_id'],
      ),
    );
  }

  @override
  $MoodEntriesTableTable createAlias(String alias) {
    return $MoodEntriesTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MoodType, String, String> $convertermood =
      const EnumNameConverter<MoodType>(MoodType.values);
  static JsonTypeConverter2<MoodSupportResponse, String, String>
  $convertersupportResponse = const EnumNameConverter<MoodSupportResponse>(
    MoodSupportResponse.values,
  );
}

class MoodEntriesTableData extends DataClass
    implements Insertable<MoodEntriesTableData> {
  final String id;

  /// Local calendar date in YYYY-MM-DD format.
  final String date;
  final DateTime createdAt;
  final MoodType mood;
  final String? note;
  final bool offeredSupport;
  final MoodSupportResponse supportResponse;
  final String? journalEntryId;
  const MoodEntriesTableData({
    required this.id,
    required this.date,
    required this.createdAt,
    required this.mood,
    this.note,
    required this.offeredSupport,
    required this.supportResponse,
    this.journalEntryId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<String>(date);
    map['created_at'] = Variable<DateTime>(createdAt);
    {
      map['mood'] = Variable<String>(
        $MoodEntriesTableTable.$convertermood.toSql(mood),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['offered_support'] = Variable<bool>(offeredSupport);
    {
      map['support_response'] = Variable<String>(
        $MoodEntriesTableTable.$convertersupportResponse.toSql(supportResponse),
      );
    }
    if (!nullToAbsent || journalEntryId != null) {
      map['journal_entry_id'] = Variable<String>(journalEntryId);
    }
    return map;
  }

  MoodEntriesTableCompanion toCompanion(bool nullToAbsent) {
    return MoodEntriesTableCompanion(
      id: Value(id),
      date: Value(date),
      createdAt: Value(createdAt),
      mood: Value(mood),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      offeredSupport: Value(offeredSupport),
      supportResponse: Value(supportResponse),
      journalEntryId: journalEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(journalEntryId),
    );
  }

  factory MoodEntriesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MoodEntriesTableData(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<String>(json['date']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      mood: $MoodEntriesTableTable.$convertermood.fromJson(
        serializer.fromJson<String>(json['mood']),
      ),
      note: serializer.fromJson<String?>(json['note']),
      offeredSupport: serializer.fromJson<bool>(json['offeredSupport']),
      supportResponse: $MoodEntriesTableTable.$convertersupportResponse
          .fromJson(serializer.fromJson<String>(json['supportResponse'])),
      journalEntryId: serializer.fromJson<String?>(json['journalEntryId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<String>(date),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'mood': serializer.toJson<String>(
        $MoodEntriesTableTable.$convertermood.toJson(mood),
      ),
      'note': serializer.toJson<String?>(note),
      'offeredSupport': serializer.toJson<bool>(offeredSupport),
      'supportResponse': serializer.toJson<String>(
        $MoodEntriesTableTable.$convertersupportResponse.toJson(
          supportResponse,
        ),
      ),
      'journalEntryId': serializer.toJson<String?>(journalEntryId),
    };
  }

  MoodEntriesTableData copyWith({
    String? id,
    String? date,
    DateTime? createdAt,
    MoodType? mood,
    Value<String?> note = const Value.absent(),
    bool? offeredSupport,
    MoodSupportResponse? supportResponse,
    Value<String?> journalEntryId = const Value.absent(),
  }) => MoodEntriesTableData(
    id: id ?? this.id,
    date: date ?? this.date,
    createdAt: createdAt ?? this.createdAt,
    mood: mood ?? this.mood,
    note: note.present ? note.value : this.note,
    offeredSupport: offeredSupport ?? this.offeredSupport,
    supportResponse: supportResponse ?? this.supportResponse,
    journalEntryId: journalEntryId.present
        ? journalEntryId.value
        : this.journalEntryId,
  );
  MoodEntriesTableData copyWithCompanion(MoodEntriesTableCompanion data) {
    return MoodEntriesTableData(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      mood: data.mood.present ? data.mood.value : this.mood,
      note: data.note.present ? data.note.value : this.note,
      offeredSupport: data.offeredSupport.present
          ? data.offeredSupport.value
          : this.offeredSupport,
      supportResponse: data.supportResponse.present
          ? data.supportResponse.value
          : this.supportResponse,
      journalEntryId: data.journalEntryId.present
          ? data.journalEntryId.value
          : this.journalEntryId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MoodEntriesTableData(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('offeredSupport: $offeredSupport, ')
          ..write('supportResponse: $supportResponse, ')
          ..write('journalEntryId: $journalEntryId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    createdAt,
    mood,
    note,
    offeredSupport,
    supportResponse,
    journalEntryId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MoodEntriesTableData &&
          other.id == this.id &&
          other.date == this.date &&
          other.createdAt == this.createdAt &&
          other.mood == this.mood &&
          other.note == this.note &&
          other.offeredSupport == this.offeredSupport &&
          other.supportResponse == this.supportResponse &&
          other.journalEntryId == this.journalEntryId);
}

class MoodEntriesTableCompanion extends UpdateCompanion<MoodEntriesTableData> {
  final Value<String> id;
  final Value<String> date;
  final Value<DateTime> createdAt;
  final Value<MoodType> mood;
  final Value<String?> note;
  final Value<bool> offeredSupport;
  final Value<MoodSupportResponse> supportResponse;
  final Value<String?> journalEntryId;
  final Value<int> rowid;
  const MoodEntriesTableCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.mood = const Value.absent(),
    this.note = const Value.absent(),
    this.offeredSupport = const Value.absent(),
    this.supportResponse = const Value.absent(),
    this.journalEntryId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MoodEntriesTableCompanion.insert({
    required String id,
    required String date,
    required DateTime createdAt,
    required MoodType mood,
    this.note = const Value.absent(),
    this.offeredSupport = const Value.absent(),
    this.supportResponse = const Value.absent(),
    this.journalEntryId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       createdAt = Value(createdAt),
       mood = Value(mood);
  static Insertable<MoodEntriesTableData> custom({
    Expression<String>? id,
    Expression<String>? date,
    Expression<DateTime>? createdAt,
    Expression<String>? mood,
    Expression<String>? note,
    Expression<bool>? offeredSupport,
    Expression<String>? supportResponse,
    Expression<String>? journalEntryId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (createdAt != null) 'created_at': createdAt,
      if (mood != null) 'mood': mood,
      if (note != null) 'note': note,
      if (offeredSupport != null) 'offered_support': offeredSupport,
      if (supportResponse != null) 'support_response': supportResponse,
      if (journalEntryId != null) 'journal_entry_id': journalEntryId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MoodEntriesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? date,
    Value<DateTime>? createdAt,
    Value<MoodType>? mood,
    Value<String?>? note,
    Value<bool>? offeredSupport,
    Value<MoodSupportResponse>? supportResponse,
    Value<String?>? journalEntryId,
    Value<int>? rowid,
  }) {
    return MoodEntriesTableCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      mood: mood ?? this.mood,
      note: note ?? this.note,
      offeredSupport: offeredSupport ?? this.offeredSupport,
      supportResponse: supportResponse ?? this.supportResponse,
      journalEntryId: journalEntryId ?? this.journalEntryId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (mood.present) {
      map['mood'] = Variable<String>(
        $MoodEntriesTableTable.$convertermood.toSql(mood.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (offeredSupport.present) {
      map['offered_support'] = Variable<bool>(offeredSupport.value);
    }
    if (supportResponse.present) {
      map['support_response'] = Variable<String>(
        $MoodEntriesTableTable.$convertersupportResponse.toSql(
          supportResponse.value,
        ),
      );
    }
    if (journalEntryId.present) {
      map['journal_entry_id'] = Variable<String>(journalEntryId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MoodEntriesTableCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('createdAt: $createdAt, ')
          ..write('mood: $mood, ')
          ..write('note: $note, ')
          ..write('offeredSupport: $offeredSupport, ')
          ..write('supportResponse: $supportResponse, ')
          ..write('journalEntryId: $journalEntryId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExperienceSubmissionsTableTable extends ExperienceSubmissionsTable
    with
        TableInfo<
          $ExperienceSubmissionsTableTable,
          ExperienceSubmissionsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExperienceSubmissionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<String> authorId = GeneratedColumn<String>(
    'author_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storyMeta = const VerificationMeta('story');
  @override
  late final GeneratedColumn<String> story = GeneratedColumn<String>(
    'story',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ExperienceCategory, String>
  category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ExperienceCategory>(
        $ExperienceSubmissionsTableTable.$convertercategory,
      );
  @override
  late final GeneratedColumnWithTypeConverter<ExperienceAttribution, String>
  attribution =
      GeneratedColumn<String>(
        'attribution',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(ExperienceAttribution.anonymous.name),
      ).withConverter<ExperienceAttribution>(
        $ExperienceSubmissionsTableTable.$converterattribution,
      );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consentToPublishMeta = const VerificationMeta(
    'consentToPublish',
  );
  @override
  late final GeneratedColumn<bool> consentToPublish = GeneratedColumn<bool>(
    'consent_to_publish',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("consent_to_publish" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _consentVersionMeta = const VerificationMeta(
    'consentVersion',
  );
  @override
  late final GeneratedColumn<String> consentVersion = GeneratedColumn<String>(
    'consent_version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<
    ExperienceModerationStatus,
    String
  >
  moderationStatus =
      GeneratedColumn<String>(
        'moderation_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(ExperienceModerationStatus.draft.name),
      ).withConverter<ExperienceModerationStatus>(
        $ExperienceSubmissionsTableTable.$convertermoderationStatus,
      );
  @override
  late final GeneratedColumnWithTypeConverter<ExperienceSyncStatus, String>
  syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(ExperienceSyncStatus.localOnly.name),
      ).withConverter<ExperienceSyncStatus>(
        $ExperienceSubmissionsTableTable.$convertersyncStatus,
      );
  static const VerificationMeta _moderationFeedbackMeta =
      const VerificationMeta('moderationFeedback');
  @override
  late final GeneratedColumn<String> moderationFeedback =
      GeneratedColumn<String>(
        'moderation_feedback',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    authorId,
    title,
    story,
    category,
    attribution,
    displayName,
    consentToPublish,
    consentVersion,
    createdAt,
    updatedAt,
    moderationStatus,
    syncStatus,
    moderationFeedback,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'experience_submissions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExperienceSubmissionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('story')) {
      context.handle(
        _storyMeta,
        story.isAcceptableOrUnknown(data['story']!, _storyMeta),
      );
    } else if (isInserting) {
      context.missing(_storyMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('consent_to_publish')) {
      context.handle(
        _consentToPublishMeta,
        consentToPublish.isAcceptableOrUnknown(
          data['consent_to_publish']!,
          _consentToPublishMeta,
        ),
      );
    }
    if (data.containsKey('consent_version')) {
      context.handle(
        _consentVersionMeta,
        consentVersion.isAcceptableOrUnknown(
          data['consent_version']!,
          _consentVersionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('moderation_feedback')) {
      context.handle(
        _moderationFeedbackMeta,
        moderationFeedback.isAcceptableOrUnknown(
          data['moderation_feedback']!,
          _moderationFeedbackMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExperienceSubmissionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExperienceSubmissionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      story: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}story'],
      )!,
      category: $ExperienceSubmissionsTableTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      attribution: $ExperienceSubmissionsTableTable.$converterattribution
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}attribution'],
            )!,
          ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      consentToPublish: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}consent_to_publish'],
      )!,
      consentVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consent_version'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      moderationStatus: $ExperienceSubmissionsTableTable
          .$convertermoderationStatus
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}moderation_status'],
            )!,
          ),
      syncStatus: $ExperienceSubmissionsTableTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      moderationFeedback: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}moderation_feedback'],
      ),
    );
  }

  @override
  $ExperienceSubmissionsTableTable createAlias(String alias) {
    return $ExperienceSubmissionsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ExperienceCategory, String, String>
  $convertercategory = const EnumNameConverter<ExperienceCategory>(
    ExperienceCategory.values,
  );
  static JsonTypeConverter2<ExperienceAttribution, String, String>
  $converterattribution = const EnumNameConverter<ExperienceAttribution>(
    ExperienceAttribution.values,
  );
  static JsonTypeConverter2<ExperienceModerationStatus, String, String>
  $convertermoderationStatus =
      const EnumNameConverter<ExperienceModerationStatus>(
        ExperienceModerationStatus.values,
      );
  static JsonTypeConverter2<ExperienceSyncStatus, String, String>
  $convertersyncStatus = const EnumNameConverter<ExperienceSyncStatus>(
    ExperienceSyncStatus.values,
  );
}

class ExperienceSubmissionsTableData extends DataClass
    implements Insertable<ExperienceSubmissionsTableData> {
  final String id;
  final String? authorId;
  final String title;
  final String story;
  final ExperienceCategory category;
  final ExperienceAttribution attribution;
  final String? displayName;
  final bool consentToPublish;
  final String? consentVersion;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ExperienceModerationStatus moderationStatus;
  final ExperienceSyncStatus syncStatus;
  final String? moderationFeedback;
  const ExperienceSubmissionsTableData({
    required this.id,
    this.authorId,
    required this.title,
    required this.story,
    required this.category,
    required this.attribution,
    this.displayName,
    required this.consentToPublish,
    this.consentVersion,
    required this.createdAt,
    required this.updatedAt,
    required this.moderationStatus,
    required this.syncStatus,
    this.moderationFeedback,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || authorId != null) {
      map['author_id'] = Variable<String>(authorId);
    }
    map['title'] = Variable<String>(title);
    map['story'] = Variable<String>(story);
    {
      map['category'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$convertercategory.toSql(category),
      );
    }
    {
      map['attribution'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$converterattribution.toSql(
          attribution,
        ),
      );
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    map['consent_to_publish'] = Variable<bool>(consentToPublish);
    if (!nullToAbsent || consentVersion != null) {
      map['consent_version'] = Variable<String>(consentVersion);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['moderation_status'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$convertermoderationStatus.toSql(
          moderationStatus,
        ),
      );
    }
    {
      map['sync_status'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    if (!nullToAbsent || moderationFeedback != null) {
      map['moderation_feedback'] = Variable<String>(moderationFeedback);
    }
    return map;
  }

  ExperienceSubmissionsTableCompanion toCompanion(bool nullToAbsent) {
    return ExperienceSubmissionsTableCompanion(
      id: Value(id),
      authorId: authorId == null && nullToAbsent
          ? const Value.absent()
          : Value(authorId),
      title: Value(title),
      story: Value(story),
      category: Value(category),
      attribution: Value(attribution),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      consentToPublish: Value(consentToPublish),
      consentVersion: consentVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(consentVersion),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      moderationStatus: Value(moderationStatus),
      syncStatus: Value(syncStatus),
      moderationFeedback: moderationFeedback == null && nullToAbsent
          ? const Value.absent()
          : Value(moderationFeedback),
    );
  }

  factory ExperienceSubmissionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExperienceSubmissionsTableData(
      id: serializer.fromJson<String>(json['id']),
      authorId: serializer.fromJson<String?>(json['authorId']),
      title: serializer.fromJson<String>(json['title']),
      story: serializer.fromJson<String>(json['story']),
      category: $ExperienceSubmissionsTableTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      attribution: $ExperienceSubmissionsTableTable.$converterattribution
          .fromJson(serializer.fromJson<String>(json['attribution'])),
      displayName: serializer.fromJson<String?>(json['displayName']),
      consentToPublish: serializer.fromJson<bool>(json['consentToPublish']),
      consentVersion: serializer.fromJson<String?>(json['consentVersion']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      moderationStatus: $ExperienceSubmissionsTableTable
          .$convertermoderationStatus
          .fromJson(serializer.fromJson<String>(json['moderationStatus'])),
      syncStatus: $ExperienceSubmissionsTableTable.$convertersyncStatus
          .fromJson(serializer.fromJson<String>(json['syncStatus'])),
      moderationFeedback: serializer.fromJson<String?>(
        json['moderationFeedback'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'authorId': serializer.toJson<String?>(authorId),
      'title': serializer.toJson<String>(title),
      'story': serializer.toJson<String>(story),
      'category': serializer.toJson<String>(
        $ExperienceSubmissionsTableTable.$convertercategory.toJson(category),
      ),
      'attribution': serializer.toJson<String>(
        $ExperienceSubmissionsTableTable.$converterattribution.toJson(
          attribution,
        ),
      ),
      'displayName': serializer.toJson<String?>(displayName),
      'consentToPublish': serializer.toJson<bool>(consentToPublish),
      'consentVersion': serializer.toJson<String?>(consentVersion),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'moderationStatus': serializer.toJson<String>(
        $ExperienceSubmissionsTableTable.$convertermoderationStatus.toJson(
          moderationStatus,
        ),
      ),
      'syncStatus': serializer.toJson<String>(
        $ExperienceSubmissionsTableTable.$convertersyncStatus.toJson(
          syncStatus,
        ),
      ),
      'moderationFeedback': serializer.toJson<String?>(moderationFeedback),
    };
  }

  ExperienceSubmissionsTableData copyWith({
    String? id,
    Value<String?> authorId = const Value.absent(),
    String? title,
    String? story,
    ExperienceCategory? category,
    ExperienceAttribution? attribution,
    Value<String?> displayName = const Value.absent(),
    bool? consentToPublish,
    Value<String?> consentVersion = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    ExperienceModerationStatus? moderationStatus,
    ExperienceSyncStatus? syncStatus,
    Value<String?> moderationFeedback = const Value.absent(),
  }) => ExperienceSubmissionsTableData(
    id: id ?? this.id,
    authorId: authorId.present ? authorId.value : this.authorId,
    title: title ?? this.title,
    story: story ?? this.story,
    category: category ?? this.category,
    attribution: attribution ?? this.attribution,
    displayName: displayName.present ? displayName.value : this.displayName,
    consentToPublish: consentToPublish ?? this.consentToPublish,
    consentVersion: consentVersion.present
        ? consentVersion.value
        : this.consentVersion,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    moderationStatus: moderationStatus ?? this.moderationStatus,
    syncStatus: syncStatus ?? this.syncStatus,
    moderationFeedback: moderationFeedback.present
        ? moderationFeedback.value
        : this.moderationFeedback,
  );
  ExperienceSubmissionsTableData copyWithCompanion(
    ExperienceSubmissionsTableCompanion data,
  ) {
    return ExperienceSubmissionsTableData(
      id: data.id.present ? data.id.value : this.id,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      title: data.title.present ? data.title.value : this.title,
      story: data.story.present ? data.story.value : this.story,
      category: data.category.present ? data.category.value : this.category,
      attribution: data.attribution.present
          ? data.attribution.value
          : this.attribution,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      consentToPublish: data.consentToPublish.present
          ? data.consentToPublish.value
          : this.consentToPublish,
      consentVersion: data.consentVersion.present
          ? data.consentVersion.value
          : this.consentVersion,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      moderationStatus: data.moderationStatus.present
          ? data.moderationStatus.value
          : this.moderationStatus,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      moderationFeedback: data.moderationFeedback.present
          ? data.moderationFeedback.value
          : this.moderationFeedback,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExperienceSubmissionsTableData(')
          ..write('id: $id, ')
          ..write('authorId: $authorId, ')
          ..write('title: $title, ')
          ..write('story: $story, ')
          ..write('category: $category, ')
          ..write('attribution: $attribution, ')
          ..write('displayName: $displayName, ')
          ..write('consentToPublish: $consentToPublish, ')
          ..write('consentVersion: $consentVersion, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('moderationStatus: $moderationStatus, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('moderationFeedback: $moderationFeedback')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    authorId,
    title,
    story,
    category,
    attribution,
    displayName,
    consentToPublish,
    consentVersion,
    createdAt,
    updatedAt,
    moderationStatus,
    syncStatus,
    moderationFeedback,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExperienceSubmissionsTableData &&
          other.id == this.id &&
          other.authorId == this.authorId &&
          other.title == this.title &&
          other.story == this.story &&
          other.category == this.category &&
          other.attribution == this.attribution &&
          other.displayName == this.displayName &&
          other.consentToPublish == this.consentToPublish &&
          other.consentVersion == this.consentVersion &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.moderationStatus == this.moderationStatus &&
          other.syncStatus == this.syncStatus &&
          other.moderationFeedback == this.moderationFeedback);
}

class ExperienceSubmissionsTableCompanion
    extends UpdateCompanion<ExperienceSubmissionsTableData> {
  final Value<String> id;
  final Value<String?> authorId;
  final Value<String> title;
  final Value<String> story;
  final Value<ExperienceCategory> category;
  final Value<ExperienceAttribution> attribution;
  final Value<String?> displayName;
  final Value<bool> consentToPublish;
  final Value<String?> consentVersion;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<ExperienceModerationStatus> moderationStatus;
  final Value<ExperienceSyncStatus> syncStatus;
  final Value<String?> moderationFeedback;
  final Value<int> rowid;
  const ExperienceSubmissionsTableCompanion({
    this.id = const Value.absent(),
    this.authorId = const Value.absent(),
    this.title = const Value.absent(),
    this.story = const Value.absent(),
    this.category = const Value.absent(),
    this.attribution = const Value.absent(),
    this.displayName = const Value.absent(),
    this.consentToPublish = const Value.absent(),
    this.consentVersion = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.moderationStatus = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.moderationFeedback = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExperienceSubmissionsTableCompanion.insert({
    required String id,
    this.authorId = const Value.absent(),
    required String title,
    required String story,
    required ExperienceCategory category,
    this.attribution = const Value.absent(),
    this.displayName = const Value.absent(),
    this.consentToPublish = const Value.absent(),
    this.consentVersion = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.moderationStatus = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.moderationFeedback = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       story = Value(story),
       category = Value(category),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExperienceSubmissionsTableData> custom({
    Expression<String>? id,
    Expression<String>? authorId,
    Expression<String>? title,
    Expression<String>? story,
    Expression<String>? category,
    Expression<String>? attribution,
    Expression<String>? displayName,
    Expression<bool>? consentToPublish,
    Expression<String>? consentVersion,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? moderationStatus,
    Expression<String>? syncStatus,
    Expression<String>? moderationFeedback,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (authorId != null) 'author_id': authorId,
      if (title != null) 'title': title,
      if (story != null) 'story': story,
      if (category != null) 'category': category,
      if (attribution != null) 'attribution': attribution,
      if (displayName != null) 'display_name': displayName,
      if (consentToPublish != null) 'consent_to_publish': consentToPublish,
      if (consentVersion != null) 'consent_version': consentVersion,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (moderationStatus != null) 'moderation_status': moderationStatus,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (moderationFeedback != null) 'moderation_feedback': moderationFeedback,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExperienceSubmissionsTableCompanion copyWith({
    Value<String>? id,
    Value<String?>? authorId,
    Value<String>? title,
    Value<String>? story,
    Value<ExperienceCategory>? category,
    Value<ExperienceAttribution>? attribution,
    Value<String?>? displayName,
    Value<bool>? consentToPublish,
    Value<String?>? consentVersion,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<ExperienceModerationStatus>? moderationStatus,
    Value<ExperienceSyncStatus>? syncStatus,
    Value<String?>? moderationFeedback,
    Value<int>? rowid,
  }) {
    return ExperienceSubmissionsTableCompanion(
      id: id ?? this.id,
      authorId: authorId ?? this.authorId,
      title: title ?? this.title,
      story: story ?? this.story,
      category: category ?? this.category,
      attribution: attribution ?? this.attribution,
      displayName: displayName ?? this.displayName,
      consentToPublish: consentToPublish ?? this.consentToPublish,
      consentVersion: consentVersion ?? this.consentVersion,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      moderationStatus: moderationStatus ?? this.moderationStatus,
      syncStatus: syncStatus ?? this.syncStatus,
      moderationFeedback: moderationFeedback ?? this.moderationFeedback,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (authorId.present) {
      map['author_id'] = Variable<String>(authorId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (story.present) {
      map['story'] = Variable<String>(story.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$convertercategory.toSql(
          category.value,
        ),
      );
    }
    if (attribution.present) {
      map['attribution'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$converterattribution.toSql(
          attribution.value,
        ),
      );
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (consentToPublish.present) {
      map['consent_to_publish'] = Variable<bool>(consentToPublish.value);
    }
    if (consentVersion.present) {
      map['consent_version'] = Variable<String>(consentVersion.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (moderationStatus.present) {
      map['moderation_status'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$convertermoderationStatus.toSql(
          moderationStatus.value,
        ),
      );
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $ExperienceSubmissionsTableTable.$convertersyncStatus.toSql(
          syncStatus.value,
        ),
      );
    }
    if (moderationFeedback.present) {
      map['moderation_feedback'] = Variable<String>(moderationFeedback.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExperienceSubmissionsTableCompanion(')
          ..write('id: $id, ')
          ..write('authorId: $authorId, ')
          ..write('title: $title, ')
          ..write('story: $story, ')
          ..write('category: $category, ')
          ..write('attribution: $attribution, ')
          ..write('displayName: $displayName, ')
          ..write('consentToPublish: $consentToPublish, ')
          ..write('consentVersion: $consentVersion, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('moderationStatus: $moderationStatus, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('moderationFeedback: $moderationFeedback, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SharedExperiencesTableTable extends SharedExperiencesTable
    with TableInfo<$SharedExperiencesTableTable, SharedExperiencesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SharedExperiencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storyMeta = const VerificationMeta('story');
  @override
  late final GeneratedColumn<String> story = GeneratedColumn<String>(
    'story',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ExperienceCategory, String>
  category =
      GeneratedColumn<String>(
        'category',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ExperienceCategory>(
        $SharedExperiencesTableTable.$convertercategory,
      );
  @override
  late final GeneratedColumnWithTypeConverter<ExperienceAttribution, String>
  attribution =
      GeneratedColumn<String>(
        'attribution',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(ExperienceAttribution.anonymous.name),
      ).withConverter<ExperienceAttribution>(
        $SharedExperiencesTableTable.$converterattribution,
      );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _publishedAtMeta = const VerificationMeta(
    'publishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> publishedAt = GeneratedColumn<DateTime>(
    'published_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cachedAtMeta = const VerificationMeta(
    'cachedAt',
  );
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
    'cached_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    story,
    category,
    attribution,
    displayName,
    tagsJson,
    publishedAt,
    updatedAt,
    cachedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shared_experiences_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SharedExperiencesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('story')) {
      context.handle(
        _storyMeta,
        story.isAcceptableOrUnknown(data['story']!, _storyMeta),
      );
    } else if (isInserting) {
      context.missing(_storyMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('published_at')) {
      context.handle(
        _publishedAtMeta,
        publishedAt.isAcceptableOrUnknown(
          data['published_at']!,
          _publishedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_publishedAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(
        _cachedAtMeta,
        cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SharedExperiencesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SharedExperiencesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      story: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}story'],
      )!,
      category: $SharedExperiencesTableTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      attribution: $SharedExperiencesTableTable.$converterattribution.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attribution'],
        )!,
      ),
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      ),
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      publishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}published_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      cachedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}cached_at'],
      )!,
    );
  }

  @override
  $SharedExperiencesTableTable createAlias(String alias) {
    return $SharedExperiencesTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ExperienceCategory, String, String>
  $convertercategory = const EnumNameConverter<ExperienceCategory>(
    ExperienceCategory.values,
  );
  static JsonTypeConverter2<ExperienceAttribution, String, String>
  $converterattribution = const EnumNameConverter<ExperienceAttribution>(
    ExperienceAttribution.values,
  );
}

class SharedExperiencesTableData extends DataClass
    implements Insertable<SharedExperiencesTableData> {
  final String id;
  final String title;
  final String story;
  final ExperienceCategory category;
  final ExperienceAttribution attribution;
  final String? displayName;
  final String tagsJson;
  final DateTime publishedAt;
  final DateTime updatedAt;
  final DateTime cachedAt;
  const SharedExperiencesTableData({
    required this.id,
    required this.title,
    required this.story,
    required this.category,
    required this.attribution,
    this.displayName,
    required this.tagsJson,
    required this.publishedAt,
    required this.updatedAt,
    required this.cachedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['story'] = Variable<String>(story);
    {
      map['category'] = Variable<String>(
        $SharedExperiencesTableTable.$convertercategory.toSql(category),
      );
    }
    {
      map['attribution'] = Variable<String>(
        $SharedExperiencesTableTable.$converterattribution.toSql(attribution),
      );
    }
    if (!nullToAbsent || displayName != null) {
      map['display_name'] = Variable<String>(displayName);
    }
    map['tags_json'] = Variable<String>(tagsJson);
    map['published_at'] = Variable<DateTime>(publishedAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    return map;
  }

  SharedExperiencesTableCompanion toCompanion(bool nullToAbsent) {
    return SharedExperiencesTableCompanion(
      id: Value(id),
      title: Value(title),
      story: Value(story),
      category: Value(category),
      attribution: Value(attribution),
      displayName: displayName == null && nullToAbsent
          ? const Value.absent()
          : Value(displayName),
      tagsJson: Value(tagsJson),
      publishedAt: Value(publishedAt),
      updatedAt: Value(updatedAt),
      cachedAt: Value(cachedAt),
    );
  }

  factory SharedExperiencesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SharedExperiencesTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      story: serializer.fromJson<String>(json['story']),
      category: $SharedExperiencesTableTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      attribution: $SharedExperiencesTableTable.$converterattribution.fromJson(
        serializer.fromJson<String>(json['attribution']),
      ),
      displayName: serializer.fromJson<String?>(json['displayName']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      publishedAt: serializer.fromJson<DateTime>(json['publishedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'story': serializer.toJson<String>(story),
      'category': serializer.toJson<String>(
        $SharedExperiencesTableTable.$convertercategory.toJson(category),
      ),
      'attribution': serializer.toJson<String>(
        $SharedExperiencesTableTable.$converterattribution.toJson(attribution),
      ),
      'displayName': serializer.toJson<String?>(displayName),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'publishedAt': serializer.toJson<DateTime>(publishedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
    };
  }

  SharedExperiencesTableData copyWith({
    String? id,
    String? title,
    String? story,
    ExperienceCategory? category,
    ExperienceAttribution? attribution,
    Value<String?> displayName = const Value.absent(),
    String? tagsJson,
    DateTime? publishedAt,
    DateTime? updatedAt,
    DateTime? cachedAt,
  }) => SharedExperiencesTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    story: story ?? this.story,
    category: category ?? this.category,
    attribution: attribution ?? this.attribution,
    displayName: displayName.present ? displayName.value : this.displayName,
    tagsJson: tagsJson ?? this.tagsJson,
    publishedAt: publishedAt ?? this.publishedAt,
    updatedAt: updatedAt ?? this.updatedAt,
    cachedAt: cachedAt ?? this.cachedAt,
  );
  SharedExperiencesTableData copyWithCompanion(
    SharedExperiencesTableCompanion data,
  ) {
    return SharedExperiencesTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      story: data.story.present ? data.story.value : this.story,
      category: data.category.present ? data.category.value : this.category,
      attribution: data.attribution.present
          ? data.attribution.value
          : this.attribution,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      publishedAt: data.publishedAt.present
          ? data.publishedAt.value
          : this.publishedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SharedExperiencesTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('story: $story, ')
          ..write('category: $category, ')
          ..write('attribution: $attribution, ')
          ..write('displayName: $displayName, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('cachedAt: $cachedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    story,
    category,
    attribution,
    displayName,
    tagsJson,
    publishedAt,
    updatedAt,
    cachedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SharedExperiencesTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.story == this.story &&
          other.category == this.category &&
          other.attribution == this.attribution &&
          other.displayName == this.displayName &&
          other.tagsJson == this.tagsJson &&
          other.publishedAt == this.publishedAt &&
          other.updatedAt == this.updatedAt &&
          other.cachedAt == this.cachedAt);
}

class SharedExperiencesTableCompanion
    extends UpdateCompanion<SharedExperiencesTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> story;
  final Value<ExperienceCategory> category;
  final Value<ExperienceAttribution> attribution;
  final Value<String?> displayName;
  final Value<String> tagsJson;
  final Value<DateTime> publishedAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime> cachedAt;
  final Value<int> rowid;
  const SharedExperiencesTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.story = const Value.absent(),
    this.category = const Value.absent(),
    this.attribution = const Value.absent(),
    this.displayName = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.publishedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SharedExperiencesTableCompanion.insert({
    required String id,
    required String title,
    required String story,
    required ExperienceCategory category,
    this.attribution = const Value.absent(),
    this.displayName = const Value.absent(),
    this.tagsJson = const Value.absent(),
    required DateTime publishedAt,
    required DateTime updatedAt,
    required DateTime cachedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       story = Value(story),
       category = Value(category),
       publishedAt = Value(publishedAt),
       updatedAt = Value(updatedAt),
       cachedAt = Value(cachedAt);
  static Insertable<SharedExperiencesTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? story,
    Expression<String>? category,
    Expression<String>? attribution,
    Expression<String>? displayName,
    Expression<String>? tagsJson,
    Expression<DateTime>? publishedAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? cachedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (story != null) 'story': story,
      if (category != null) 'category': category,
      if (attribution != null) 'attribution': attribution,
      if (displayName != null) 'display_name': displayName,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (publishedAt != null) 'published_at': publishedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SharedExperiencesTableCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? story,
    Value<ExperienceCategory>? category,
    Value<ExperienceAttribution>? attribution,
    Value<String?>? displayName,
    Value<String>? tagsJson,
    Value<DateTime>? publishedAt,
    Value<DateTime>? updatedAt,
    Value<DateTime>? cachedAt,
    Value<int>? rowid,
  }) {
    return SharedExperiencesTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      story: story ?? this.story,
      category: category ?? this.category,
      attribution: attribution ?? this.attribution,
      displayName: displayName ?? this.displayName,
      tagsJson: tagsJson ?? this.tagsJson,
      publishedAt: publishedAt ?? this.publishedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      cachedAt: cachedAt ?? this.cachedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (story.present) {
      map['story'] = Variable<String>(story.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $SharedExperiencesTableTable.$convertercategory.toSql(category.value),
      );
    }
    if (attribution.present) {
      map['attribution'] = Variable<String>(
        $SharedExperiencesTableTable.$converterattribution.toSql(
          attribution.value,
        ),
      );
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (publishedAt.present) {
      map['published_at'] = Variable<DateTime>(publishedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SharedExperiencesTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('story: $story, ')
          ..write('category: $category, ')
          ..write('attribution: $attribution, ')
          ..write('displayName: $displayName, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('publishedAt: $publishedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalmSessionsTableTable extends CalmSessionsTable
    with TableInfo<$CalmSessionsTableTable, CalmSessionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalmSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<CalmPracticeId, String>
  practiceId = GeneratedColumn<String>(
    'practice_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<CalmPracticeId>($CalmSessionsTableTable.$converterpracticeId);
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    practiceId,
    startedAt,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calm_sessions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalmSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalmSessionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalmSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      practiceId: $CalmSessionsTableTable.$converterpracticeId.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}practice_id'],
        )!,
      ),
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      )!,
    );
  }

  @override
  $CalmSessionsTableTable createAlias(String alias) {
    return $CalmSessionsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<CalmPracticeId, String, String>
  $converterpracticeId = const EnumNameConverter<CalmPracticeId>(
    CalmPracticeId.values,
  );
}

class CalmSessionsTableData extends DataClass
    implements Insertable<CalmSessionsTableData> {
  final String id;
  final CalmPracticeId practiceId;
  final DateTime startedAt;
  final DateTime completedAt;
  const CalmSessionsTableData({
    required this.id,
    required this.practiceId,
    required this.startedAt,
    required this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['practice_id'] = Variable<String>(
        $CalmSessionsTableTable.$converterpracticeId.toSql(practiceId),
      );
    }
    map['started_at'] = Variable<DateTime>(startedAt);
    map['completed_at'] = Variable<DateTime>(completedAt);
    return map;
  }

  CalmSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return CalmSessionsTableCompanion(
      id: Value(id),
      practiceId: Value(practiceId),
      startedAt: Value(startedAt),
      completedAt: Value(completedAt),
    );
  }

  factory CalmSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalmSessionsTableData(
      id: serializer.fromJson<String>(json['id']),
      practiceId: $CalmSessionsTableTable.$converterpracticeId.fromJson(
        serializer.fromJson<String>(json['practiceId']),
      ),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      completedAt: serializer.fromJson<DateTime>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'practiceId': serializer.toJson<String>(
        $CalmSessionsTableTable.$converterpracticeId.toJson(practiceId),
      ),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'completedAt': serializer.toJson<DateTime>(completedAt),
    };
  }

  CalmSessionsTableData copyWith({
    String? id,
    CalmPracticeId? practiceId,
    DateTime? startedAt,
    DateTime? completedAt,
  }) => CalmSessionsTableData(
    id: id ?? this.id,
    practiceId: practiceId ?? this.practiceId,
    startedAt: startedAt ?? this.startedAt,
    completedAt: completedAt ?? this.completedAt,
  );
  CalmSessionsTableData copyWithCompanion(CalmSessionsTableCompanion data) {
    return CalmSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      practiceId: data.practiceId.present
          ? data.practiceId.value
          : this.practiceId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalmSessionsTableData(')
          ..write('id: $id, ')
          ..write('practiceId: $practiceId, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, practiceId, startedAt, completedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalmSessionsTableData &&
          other.id == this.id &&
          other.practiceId == this.practiceId &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt);
}

class CalmSessionsTableCompanion
    extends UpdateCompanion<CalmSessionsTableData> {
  final Value<String> id;
  final Value<CalmPracticeId> practiceId;
  final Value<DateTime> startedAt;
  final Value<DateTime> completedAt;
  final Value<int> rowid;
  const CalmSessionsTableCompanion({
    this.id = const Value.absent(),
    this.practiceId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CalmSessionsTableCompanion.insert({
    required String id,
    required CalmPracticeId practiceId,
    required DateTime startedAt,
    required DateTime completedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       practiceId = Value(practiceId),
       startedAt = Value(startedAt),
       completedAt = Value(completedAt);
  static Insertable<CalmSessionsTableData> custom({
    Expression<String>? id,
    Expression<String>? practiceId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (practiceId != null) 'practice_id': practiceId,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CalmSessionsTableCompanion copyWith({
    Value<String>? id,
    Value<CalmPracticeId>? practiceId,
    Value<DateTime>? startedAt,
    Value<DateTime>? completedAt,
    Value<int>? rowid,
  }) {
    return CalmSessionsTableCompanion(
      id: id ?? this.id,
      practiceId: practiceId ?? this.practiceId,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (practiceId.present) {
      map['practice_id'] = Variable<String>(
        $CalmSessionsTableTable.$converterpracticeId.toSql(practiceId.value),
      );
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalmSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('practiceId: $practiceId, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContractionSessionsTableTable extends ContractionSessionsTable
    with
        TableInfo<
          $ContractionSessionsTableTable,
          ContractionSessionsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContractionSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ContractionSessionStatus, String>
  status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ContractionSessionStatus>(
        $ContractionSessionsTableTable.$converterstatus,
      );
  @override
  List<GeneratedColumn> get $columns => [id, startedAt, endedAt, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contraction_sessions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContractionSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContractionSessionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContractionSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      status: $ContractionSessionsTableTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
    );
  }

  @override
  $ContractionSessionsTableTable createAlias(String alias) {
    return $ContractionSessionsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ContractionSessionStatus, String, String>
  $converterstatus = const EnumNameConverter<ContractionSessionStatus>(
    ContractionSessionStatus.values,
  );
}

class ContractionSessionsTableData extends DataClass
    implements Insertable<ContractionSessionsTableData> {
  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final ContractionSessionStatus status;
  const ContractionSessionsTableData({
    required this.id,
    required this.startedAt,
    this.endedAt,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    {
      map['status'] = Variable<String>(
        $ContractionSessionsTableTable.$converterstatus.toSql(status),
      );
    }
    return map;
  }

  ContractionSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return ContractionSessionsTableCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      status: Value(status),
    );
  }

  factory ContractionSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContractionSessionsTableData(
      id: serializer.fromJson<String>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      status: $ContractionSessionsTableTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'status': serializer.toJson<String>(
        $ContractionSessionsTableTable.$converterstatus.toJson(status),
      ),
    };
  }

  ContractionSessionsTableData copyWith({
    String? id,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    ContractionSessionStatus? status,
  }) => ContractionSessionsTableData(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    status: status ?? this.status,
  );
  ContractionSessionsTableData copyWithCompanion(
    ContractionSessionsTableCompanion data,
  ) {
    return ContractionSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContractionSessionsTableData(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startedAt, endedAt, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContractionSessionsTableData &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.status == this.status);
}

class ContractionSessionsTableCompanion
    extends UpdateCompanion<ContractionSessionsTableData> {
  final Value<String> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<ContractionSessionStatus> status;
  final Value<int> rowid;
  const ContractionSessionsTableCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContractionSessionsTableCompanion.insert({
    required String id,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    required ContractionSessionStatus status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAt = Value(startedAt),
       status = Value(status);
  static Insertable<ContractionSessionsTableData> custom({
    Expression<String>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContractionSessionsTableCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<ContractionSessionStatus>? status,
    Value<int>? rowid,
  }) {
    return ContractionSessionsTableCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $ContractionSessionsTableTable.$converterstatus.toSql(status.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContractionSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContractionsTableTable extends ContractionsTable
    with TableInfo<$ContractionsTableTable, ContractionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContractionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contraction_sessions_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ContractionIntensity?, String>
  intensity =
      GeneratedColumn<String>(
        'intensity',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<ContractionIntensity?>(
        $ContractionsTableTable.$converterintensityn,
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    startedAt,
    endedAt,
    intensity,
    note,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contractions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContractionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContractionsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContractionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      intensity: $ContractionsTableTable.$converterintensityn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}intensity'],
        ),
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ContractionsTableTable createAlias(String alias) {
    return $ContractionsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ContractionIntensity, String, String>
  $converterintensity = const EnumNameConverter<ContractionIntensity>(
    ContractionIntensity.values,
  );
  static JsonTypeConverter2<ContractionIntensity?, String?, String?>
  $converterintensityn = JsonTypeConverter2.asNullable($converterintensity);
}

class ContractionsTableData extends DataClass
    implements Insertable<ContractionsTableData> {
  final String id;
  final String sessionId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final ContractionIntensity? intensity;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ContractionsTableData({
    required this.id,
    required this.sessionId,
    required this.startedAt,
    this.endedAt,
    this.intensity,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || intensity != null) {
      map['intensity'] = Variable<String>(
        $ContractionsTableTable.$converterintensityn.toSql(intensity),
      );
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ContractionsTableCompanion toCompanion(bool nullToAbsent) {
    return ContractionsTableCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      intensity: intensity == null && nullToAbsent
          ? const Value.absent()
          : Value(intensity),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ContractionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContractionsTableData(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      intensity: $ContractionsTableTable.$converterintensityn.fromJson(
        serializer.fromJson<String?>(json['intensity']),
      ),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'intensity': serializer.toJson<String?>(
        $ContractionsTableTable.$converterintensityn.toJson(intensity),
      ),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ContractionsTableData copyWith({
    String? id,
    String? sessionId,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<ContractionIntensity?> intensity = const Value.absent(),
    Value<String?> note = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ContractionsTableData(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    intensity: intensity.present ? intensity.value : this.intensity,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ContractionsTableData copyWithCompanion(ContractionsTableCompanion data) {
    return ContractionsTableData(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContractionsTableData(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('intensity: $intensity, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    startedAt,
    endedAt,
    intensity,
    note,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContractionsTableData &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.intensity == this.intensity &&
          other.note == this.note &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ContractionsTableCompanion
    extends UpdateCompanion<ContractionsTableData> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<ContractionIntensity?> intensity;
  final Value<String?> note;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ContractionsTableCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.intensity = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContractionsTableCompanion.insert({
    required String id,
    required String sessionId,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.intensity = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       startedAt = Value(startedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ContractionsTableData> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? intensity,
    Expression<String>? note,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (intensity != null) 'intensity': intensity,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContractionsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<ContractionIntensity?>? intensity,
    Value<String?>? note,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ContractionsTableCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      intensity: intensity ?? this.intensity,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<String>(
        $ContractionsTableTable.$converterintensityn.toSql(intensity.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContractionsTableCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('intensity: $intensity, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MovementSessionsTableTable extends MovementSessionsTable
    with TableInfo<$MovementSessionsTableTable, MovementSessionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MovementSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MovementSessionStatus, String>
  status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MovementSessionStatus>(
        $MovementSessionsTableTable.$converterstatus,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    endedAt,
    status,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'movement_sessions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<MovementSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MovementSessionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MovementSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      status: $MovementSessionsTableTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MovementSessionsTableTable createAlias(String alias) {
    return $MovementSessionsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MovementSessionStatus, String, String>
  $converterstatus = const EnumNameConverter<MovementSessionStatus>(
    MovementSessionStatus.values,
  );
}

class MovementSessionsTableData extends DataClass
    implements Insertable<MovementSessionsTableData> {
  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final MovementSessionStatus status;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const MovementSessionsTableData({
    required this.id,
    required this.startedAt,
    this.endedAt,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    {
      map['status'] = Variable<String>(
        $MovementSessionsTableTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MovementSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return MovementSessionsTableCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MovementSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MovementSessionsTableData(
      id: serializer.fromJson<String>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      status: $MovementSessionsTableTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'status': serializer.toJson<String>(
        $MovementSessionsTableTable.$converterstatus.toJson(status),
      ),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MovementSessionsTableData copyWith({
    String? id,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    MovementSessionStatus? status,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => MovementSessionsTableData(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MovementSessionsTableData copyWithCompanion(
    MovementSessionsTableCompanion data,
  ) {
    return MovementSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MovementSessionsTableData(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startedAt, endedAt, status, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MovementSessionsTableData &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MovementSessionsTableCompanion
    extends UpdateCompanion<MovementSessionsTableData> {
  final Value<String> id;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<MovementSessionStatus> status;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MovementSessionsTableCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MovementSessionsTableCompanion.insert({
    required String id,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    required MovementSessionStatus status,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAt = Value(startedAt),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MovementSessionsTableData> custom({
    Expression<String>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MovementSessionsTableCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<MovementSessionStatus>? status,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MovementSessionsTableCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $MovementSessionsTableTable.$converterstatus.toSql(status.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MovementSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BabyMovementsTableTable extends BabyMovementsTable
    with TableInfo<$BabyMovementsTableTable, BabyMovementsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BabyMovementsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES movement_sessions_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    recordedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'baby_movements_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<BabyMovementsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BabyMovementsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BabyMovementsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BabyMovementsTableTable createAlias(String alias) {
    return $BabyMovementsTableTable(attachedDatabase, alias);
  }
}

class BabyMovementsTableData extends DataClass
    implements Insertable<BabyMovementsTableData> {
  final String id;
  final String sessionId;
  final DateTime recordedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BabyMovementsTableData({
    required this.id,
    required this.sessionId,
    required this.recordedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BabyMovementsTableCompanion toCompanion(bool nullToAbsent) {
    return BabyMovementsTableCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      recordedAt: Value(recordedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BabyMovementsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BabyMovementsTableData(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BabyMovementsTableData copyWith({
    String? id,
    String? sessionId,
    DateTime? recordedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BabyMovementsTableData(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    recordedAt: recordedAt ?? this.recordedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BabyMovementsTableData copyWithCompanion(BabyMovementsTableCompanion data) {
    return BabyMovementsTableData(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BabyMovementsTableData(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sessionId, recordedAt, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BabyMovementsTableData &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.recordedAt == this.recordedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BabyMovementsTableCompanion
    extends UpdateCompanion<BabyMovementsTableData> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<DateTime> recordedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const BabyMovementsTableCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BabyMovementsTableCompanion.insert({
    required String id,
    required String sessionId,
    required DateTime recordedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       recordedAt = Value(recordedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BabyMovementsTableData> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<DateTime>? recordedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BabyMovementsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<DateTime>? recordedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return BabyMovementsTableCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      recordedAt: recordedAt ?? this.recordedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BabyMovementsTableCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhrRecordsTableTable extends PhrRecordsTable
    with TableInfo<$PhrRecordsTableTable, PhrRecordsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhrRecordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PhrRecordCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<PhrRecordCategory>($PhrRecordsTableTable.$convertercategory);
  static const VerificationMeta _recordDateMeta = const VerificationMeta(
    'recordDate',
  );
  @override
  late final GeneratedColumn<DateTime> recordDate = GeneratedColumn<DateTime>(
    'record_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    category,
    recordDate,
    description,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'phr_records_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhrRecordsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('record_date')) {
      context.handle(
        _recordDateMeta,
        recordDate.isAcceptableOrUnknown(data['record_date']!, _recordDateMeta),
      );
    } else if (isInserting) {
      context.missing(_recordDateMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhrRecordsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhrRecordsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: $PhrRecordsTableTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      recordDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}record_date'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PhrRecordsTableTable createAlias(String alias) {
    return $PhrRecordsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PhrRecordCategory, String, String>
  $convertercategory = const EnumNameConverter<PhrRecordCategory>(
    PhrRecordCategory.values,
  );
}

class PhrRecordsTableData extends DataClass
    implements Insertable<PhrRecordsTableData> {
  final String id;
  final String title;
  final PhrRecordCategory category;
  final DateTime recordDate;
  final String? description;
  final DateTime createdAt;
  final DateTime updatedAt;
  const PhrRecordsTableData({
    required this.id,
    required this.title,
    required this.category,
    required this.recordDate,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    {
      map['category'] = Variable<String>(
        $PhrRecordsTableTable.$convertercategory.toSql(category),
      );
    }
    map['record_date'] = Variable<DateTime>(recordDate);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PhrRecordsTableCompanion toCompanion(bool nullToAbsent) {
    return PhrRecordsTableCompanion(
      id: Value(id),
      title: Value(title),
      category: Value(category),
      recordDate: Value(recordDate),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PhrRecordsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhrRecordsTableData(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      category: $PhrRecordsTableTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      recordDate: serializer.fromJson<DateTime>(json['recordDate']),
      description: serializer.fromJson<String?>(json['description']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(
        $PhrRecordsTableTable.$convertercategory.toJson(category),
      ),
      'recordDate': serializer.toJson<DateTime>(recordDate),
      'description': serializer.toJson<String?>(description),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PhrRecordsTableData copyWith({
    String? id,
    String? title,
    PhrRecordCategory? category,
    DateTime? recordDate,
    Value<String?> description = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => PhrRecordsTableData(
    id: id ?? this.id,
    title: title ?? this.title,
    category: category ?? this.category,
    recordDate: recordDate ?? this.recordDate,
    description: description.present ? description.value : this.description,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PhrRecordsTableData copyWithCompanion(PhrRecordsTableCompanion data) {
    return PhrRecordsTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      recordDate: data.recordDate.present
          ? data.recordDate.value
          : this.recordDate,
      description: data.description.present
          ? data.description.value
          : this.description,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhrRecordsTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('recordDate: $recordDate, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    category,
    recordDate,
    description,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhrRecordsTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.category == this.category &&
          other.recordDate == this.recordDate &&
          other.description == this.description &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PhrRecordsTableCompanion extends UpdateCompanion<PhrRecordsTableData> {
  final Value<String> id;
  final Value<String> title;
  final Value<PhrRecordCategory> category;
  final Value<DateTime> recordDate;
  final Value<String?> description;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PhrRecordsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.recordDate = const Value.absent(),
    this.description = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhrRecordsTableCompanion.insert({
    required String id,
    required String title,
    required PhrRecordCategory category,
    required DateTime recordDate,
    this.description = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       category = Value(category),
       recordDate = Value(recordDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PhrRecordsTableData> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? category,
    Expression<DateTime>? recordDate,
    Expression<String>? description,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (recordDate != null) 'record_date': recordDate,
      if (description != null) 'description': description,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhrRecordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<PhrRecordCategory>? category,
    Value<DateTime>? recordDate,
    Value<String?>? description,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PhrRecordsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      recordDate: recordDate ?? this.recordDate,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $PhrRecordsTableTable.$convertercategory.toSql(category.value),
      );
    }
    if (recordDate.present) {
      map['record_date'] = Variable<DateTime>(recordDate.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhrRecordsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('recordDate: $recordDate, ')
          ..write('description: $description, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PhrAttachmentsTableTable extends PhrAttachmentsTable
    with TableInfo<$PhrAttachmentsTableTable, PhrAttachmentsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhrAttachmentsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES phr_records_table (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  @override
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    recordId,
    fileName,
    localPath,
    mimeType,
    sizeBytes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'phr_attachments_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PhrAttachmentsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PhrAttachmentsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PhrAttachmentsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PhrAttachmentsTableTable createAlias(String alias) {
    return $PhrAttachmentsTableTable(attachedDatabase, alias);
  }
}

class PhrAttachmentsTableData extends DataClass
    implements Insertable<PhrAttachmentsTableData> {
  final String id;
  final String recordId;
  final String fileName;
  final String localPath;
  final String mimeType;
  final int sizeBytes;
  final DateTime createdAt;
  const PhrAttachmentsTableData({
    required this.id,
    required this.recordId,
    required this.fileName,
    required this.localPath,
    required this.mimeType,
    required this.sizeBytes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['record_id'] = Variable<String>(recordId);
    map['file_name'] = Variable<String>(fileName);
    map['local_path'] = Variable<String>(localPath);
    map['mime_type'] = Variable<String>(mimeType);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PhrAttachmentsTableCompanion toCompanion(bool nullToAbsent) {
    return PhrAttachmentsTableCompanion(
      id: Value(id),
      recordId: Value(recordId),
      fileName: Value(fileName),
      localPath: Value(localPath),
      mimeType: Value(mimeType),
      sizeBytes: Value(sizeBytes),
      createdAt: Value(createdAt),
    );
  }

  factory PhrAttachmentsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PhrAttachmentsTableData(
      id: serializer.fromJson<String>(json['id']),
      recordId: serializer.fromJson<String>(json['recordId']),
      fileName: serializer.fromJson<String>(json['fileName']),
      localPath: serializer.fromJson<String>(json['localPath']),
      mimeType: serializer.fromJson<String>(json['mimeType']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'recordId': serializer.toJson<String>(recordId),
      'fileName': serializer.toJson<String>(fileName),
      'localPath': serializer.toJson<String>(localPath),
      'mimeType': serializer.toJson<String>(mimeType),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PhrAttachmentsTableData copyWith({
    String? id,
    String? recordId,
    String? fileName,
    String? localPath,
    String? mimeType,
    int? sizeBytes,
    DateTime? createdAt,
  }) => PhrAttachmentsTableData(
    id: id ?? this.id,
    recordId: recordId ?? this.recordId,
    fileName: fileName ?? this.fileName,
    localPath: localPath ?? this.localPath,
    mimeType: mimeType ?? this.mimeType,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    createdAt: createdAt ?? this.createdAt,
  );
  PhrAttachmentsTableData copyWithCompanion(PhrAttachmentsTableCompanion data) {
    return PhrAttachmentsTableData(
      id: data.id.present ? data.id.value : this.id,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PhrAttachmentsTableData(')
          ..write('id: $id, ')
          ..write('recordId: $recordId, ')
          ..write('fileName: $fileName, ')
          ..write('localPath: $localPath, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    recordId,
    fileName,
    localPath,
    mimeType,
    sizeBytes,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PhrAttachmentsTableData &&
          other.id == this.id &&
          other.recordId == this.recordId &&
          other.fileName == this.fileName &&
          other.localPath == this.localPath &&
          other.mimeType == this.mimeType &&
          other.sizeBytes == this.sizeBytes &&
          other.createdAt == this.createdAt);
}

class PhrAttachmentsTableCompanion
    extends UpdateCompanion<PhrAttachmentsTableData> {
  final Value<String> id;
  final Value<String> recordId;
  final Value<String> fileName;
  final Value<String> localPath;
  final Value<String> mimeType;
  final Value<int> sizeBytes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PhrAttachmentsTableCompanion({
    this.id = const Value.absent(),
    this.recordId = const Value.absent(),
    this.fileName = const Value.absent(),
    this.localPath = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PhrAttachmentsTableCompanion.insert({
    required String id,
    required String recordId,
    required String fileName,
    required String localPath,
    required String mimeType,
    required int sizeBytes,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       recordId = Value(recordId),
       fileName = Value(fileName),
       localPath = Value(localPath),
       mimeType = Value(mimeType),
       sizeBytes = Value(sizeBytes),
       createdAt = Value(createdAt);
  static Insertable<PhrAttachmentsTableData> custom({
    Expression<String>? id,
    Expression<String>? recordId,
    Expression<String>? fileName,
    Expression<String>? localPath,
    Expression<String>? mimeType,
    Expression<int>? sizeBytes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordId != null) 'record_id': recordId,
      if (fileName != null) 'file_name': fileName,
      if (localPath != null) 'local_path': localPath,
      if (mimeType != null) 'mime_type': mimeType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PhrAttachmentsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? recordId,
    Value<String>? fileName,
    Value<String>? localPath,
    Value<String>? mimeType,
    Value<int>? sizeBytes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PhrAttachmentsTableCompanion(
      id: id ?? this.id,
      recordId: recordId ?? this.recordId,
      fileName: fileName ?? this.fileName,
      localPath: localPath ?? this.localPath,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhrAttachmentsTableCompanion(')
          ..write('id: $id, ')
          ..write('recordId: $recordId, ')
          ..write('fileName: $fileName, ')
          ..write('localPath: $localPath, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SafetyCircleContactsTableTable extends SafetyCircleContactsTable
    with
        TableInfo<
          $SafetyCircleContactsTableTable,
          SafetyCircleContactsTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SafetyCircleContactsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SafetyCircleSlot, String> slot =
      GeneratedColumn<String>(
        'slot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<SafetyCircleSlot>(
        $SafetyCircleContactsTableTable.$converterslot,
      );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _townMeta = const VerificationMeta('town');
  @override
  late final GeneratedColumn<String> town = GeneratedColumn<String>(
    'town',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lgaMeta = const VerificationMeta('lga');
  @override
  late final GeneratedColumn<String> lga = GeneratedColumn<String>(
    'lga',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isOpen24HoursMeta = const VerificationMeta(
    'isOpen24Hours',
  );
  @override
  late final GeneratedColumn<bool> isOpen24Hours = GeneratedColumn<bool>(
    'is_open24_hours',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_open24_hours" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isHiddenMeta = const VerificationMeta(
    'isHidden',
  );
  @override
  late final GeneratedColumn<bool> isHidden = GeneratedColumn<bool>(
    'is_hidden',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_hidden" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slot,
    name,
    phoneNumber,
    address,
    town,
    lga,
    isOpen24Hours,
    isHidden,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'safety_circle_contacts_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<SafetyCircleContactsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('town')) {
      context.handle(
        _townMeta,
        town.isAcceptableOrUnknown(data['town']!, _townMeta),
      );
    }
    if (data.containsKey('lga')) {
      context.handle(
        _lgaMeta,
        lga.isAcceptableOrUnknown(data['lga']!, _lgaMeta),
      );
    }
    if (data.containsKey('is_open24_hours')) {
      context.handle(
        _isOpen24HoursMeta,
        isOpen24Hours.isAcceptableOrUnknown(
          data['is_open24_hours']!,
          _isOpen24HoursMeta,
        ),
      );
    }
    if (data.containsKey('is_hidden')) {
      context.handle(
        _isHiddenMeta,
        isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SafetyCircleContactsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SafetyCircleContactsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slot: $SafetyCircleContactsTableTable.$converterslot.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}slot'],
        )!,
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      town: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}town'],
      ),
      lga: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lga'],
      ),
      isOpen24Hours: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_open24_hours'],
      )!,
      isHidden: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_hidden'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SafetyCircleContactsTableTable createAlias(String alias) {
    return $SafetyCircleContactsTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SafetyCircleSlot, String, String> $converterslot =
      const EnumNameConverter<SafetyCircleSlot>(SafetyCircleSlot.values);
}

class SafetyCircleContactsTableData extends DataClass
    implements Insertable<SafetyCircleContactsTableData> {
  final String id;
  final SafetyCircleSlot slot;
  final String name;
  final String? phoneNumber;
  final String? address;
  final String? town;
  final String? lga;
  final bool isOpen24Hours;
  final bool isHidden;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SafetyCircleContactsTableData({
    required this.id,
    required this.slot,
    required this.name,
    this.phoneNumber,
    this.address,
    this.town,
    this.lga,
    required this.isOpen24Hours,
    required this.isHidden,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['slot'] = Variable<String>(
        $SafetyCircleContactsTableTable.$converterslot.toSql(slot),
      );
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || town != null) {
      map['town'] = Variable<String>(town);
    }
    if (!nullToAbsent || lga != null) {
      map['lga'] = Variable<String>(lga);
    }
    map['is_open24_hours'] = Variable<bool>(isOpen24Hours);
    map['is_hidden'] = Variable<bool>(isHidden);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SafetyCircleContactsTableCompanion toCompanion(bool nullToAbsent) {
    return SafetyCircleContactsTableCompanion(
      id: Value(id),
      slot: Value(slot),
      name: Value(name),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      town: town == null && nullToAbsent ? const Value.absent() : Value(town),
      lga: lga == null && nullToAbsent ? const Value.absent() : Value(lga),
      isOpen24Hours: Value(isOpen24Hours),
      isHidden: Value(isHidden),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SafetyCircleContactsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SafetyCircleContactsTableData(
      id: serializer.fromJson<String>(json['id']),
      slot: $SafetyCircleContactsTableTable.$converterslot.fromJson(
        serializer.fromJson<String>(json['slot']),
      ),
      name: serializer.fromJson<String>(json['name']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      address: serializer.fromJson<String?>(json['address']),
      town: serializer.fromJson<String?>(json['town']),
      lga: serializer.fromJson<String?>(json['lga']),
      isOpen24Hours: serializer.fromJson<bool>(json['isOpen24Hours']),
      isHidden: serializer.fromJson<bool>(json['isHidden']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slot': serializer.toJson<String>(
        $SafetyCircleContactsTableTable.$converterslot.toJson(slot),
      ),
      'name': serializer.toJson<String>(name),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'address': serializer.toJson<String?>(address),
      'town': serializer.toJson<String?>(town),
      'lga': serializer.toJson<String?>(lga),
      'isOpen24Hours': serializer.toJson<bool>(isOpen24Hours),
      'isHidden': serializer.toJson<bool>(isHidden),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SafetyCircleContactsTableData copyWith({
    String? id,
    SafetyCircleSlot? slot,
    String? name,
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> town = const Value.absent(),
    Value<String?> lga = const Value.absent(),
    bool? isOpen24Hours,
    bool? isHidden,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SafetyCircleContactsTableData(
    id: id ?? this.id,
    slot: slot ?? this.slot,
    name: name ?? this.name,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    address: address.present ? address.value : this.address,
    town: town.present ? town.value : this.town,
    lga: lga.present ? lga.value : this.lga,
    isOpen24Hours: isOpen24Hours ?? this.isOpen24Hours,
    isHidden: isHidden ?? this.isHidden,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SafetyCircleContactsTableData copyWithCompanion(
    SafetyCircleContactsTableCompanion data,
  ) {
    return SafetyCircleContactsTableData(
      id: data.id.present ? data.id.value : this.id,
      slot: data.slot.present ? data.slot.value : this.slot,
      name: data.name.present ? data.name.value : this.name,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      address: data.address.present ? data.address.value : this.address,
      town: data.town.present ? data.town.value : this.town,
      lga: data.lga.present ? data.lga.value : this.lga,
      isOpen24Hours: data.isOpen24Hours.present
          ? data.isOpen24Hours.value
          : this.isOpen24Hours,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SafetyCircleContactsTableData(')
          ..write('id: $id, ')
          ..write('slot: $slot, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('address: $address, ')
          ..write('town: $town, ')
          ..write('lga: $lga, ')
          ..write('isOpen24Hours: $isOpen24Hours, ')
          ..write('isHidden: $isHidden, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slot,
    name,
    phoneNumber,
    address,
    town,
    lga,
    isOpen24Hours,
    isHidden,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SafetyCircleContactsTableData &&
          other.id == this.id &&
          other.slot == this.slot &&
          other.name == this.name &&
          other.phoneNumber == this.phoneNumber &&
          other.address == this.address &&
          other.town == this.town &&
          other.lga == this.lga &&
          other.isOpen24Hours == this.isOpen24Hours &&
          other.isHidden == this.isHidden &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SafetyCircleContactsTableCompanion
    extends UpdateCompanion<SafetyCircleContactsTableData> {
  final Value<String> id;
  final Value<SafetyCircleSlot> slot;
  final Value<String> name;
  final Value<String?> phoneNumber;
  final Value<String?> address;
  final Value<String?> town;
  final Value<String?> lga;
  final Value<bool> isOpen24Hours;
  final Value<bool> isHidden;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SafetyCircleContactsTableCompanion({
    this.id = const Value.absent(),
    this.slot = const Value.absent(),
    this.name = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.address = const Value.absent(),
    this.town = const Value.absent(),
    this.lga = const Value.absent(),
    this.isOpen24Hours = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SafetyCircleContactsTableCompanion.insert({
    required String id,
    required SafetyCircleSlot slot,
    required String name,
    this.phoneNumber = const Value.absent(),
    this.address = const Value.absent(),
    this.town = const Value.absent(),
    this.lga = const Value.absent(),
    this.isOpen24Hours = const Value.absent(),
    this.isHidden = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slot = Value(slot),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SafetyCircleContactsTableData> custom({
    Expression<String>? id,
    Expression<String>? slot,
    Expression<String>? name,
    Expression<String>? phoneNumber,
    Expression<String>? address,
    Expression<String>? town,
    Expression<String>? lga,
    Expression<bool>? isOpen24Hours,
    Expression<bool>? isHidden,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slot != null) 'slot': slot,
      if (name != null) 'name': name,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (address != null) 'address': address,
      if (town != null) 'town': town,
      if (lga != null) 'lga': lga,
      if (isOpen24Hours != null) 'is_open24_hours': isOpen24Hours,
      if (isHidden != null) 'is_hidden': isHidden,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SafetyCircleContactsTableCompanion copyWith({
    Value<String>? id,
    Value<SafetyCircleSlot>? slot,
    Value<String>? name,
    Value<String?>? phoneNumber,
    Value<String?>? address,
    Value<String?>? town,
    Value<String?>? lga,
    Value<bool>? isOpen24Hours,
    Value<bool>? isHidden,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SafetyCircleContactsTableCompanion(
      id: id ?? this.id,
      slot: slot ?? this.slot,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      town: town ?? this.town,
      lga: lga ?? this.lga,
      isOpen24Hours: isOpen24Hours ?? this.isOpen24Hours,
      isHidden: isHidden ?? this.isHidden,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slot.present) {
      map['slot'] = Variable<String>(
        $SafetyCircleContactsTableTable.$converterslot.toSql(slot.value),
      );
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (town.present) {
      map['town'] = Variable<String>(town.value);
    }
    if (lga.present) {
      map['lga'] = Variable<String>(lga.value);
    }
    if (isOpen24Hours.present) {
      map['is_open24_hours'] = Variable<bool>(isOpen24Hours.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<bool>(isHidden.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SafetyCircleContactsTableCompanion(')
          ..write('id: $id, ')
          ..write('slot: $slot, ')
          ..write('name: $name, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('address: $address, ')
          ..write('town: $town, ')
          ..write('lga: $lga, ')
          ..write('isOpen24Hours: $isOpen24Hours, ')
          ..write('isHidden: $isHidden, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PreparationChecklistProgressTableTable
    extends PreparationChecklistProgressTable
    with
        TableInfo<
          $PreparationChecklistProgressTableTable,
          PreparationChecklistProgressTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PreparationChecklistProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    itemId,
    isCompleted,
    completedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preparation_checklist_progress_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<PreparationChecklistProgressTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId};
  @override
  PreparationChecklistProgressTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PreparationChecklistProgressTableData(
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PreparationChecklistProgressTableTable createAlias(String alias) {
    return $PreparationChecklistProgressTableTable(attachedDatabase, alias);
  }
}

class PreparationChecklistProgressTableData extends DataClass
    implements Insertable<PreparationChecklistProgressTableData> {
  final String itemId;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime updatedAt;
  const PreparationChecklistProgressTableData({
    required this.itemId,
    required this.isCompleted,
    this.completedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PreparationChecklistProgressTableCompanion toCompanion(bool nullToAbsent) {
    return PreparationChecklistProgressTableCompanion(
      itemId: Value(itemId),
      isCompleted: Value(isCompleted),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PreparationChecklistProgressTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PreparationChecklistProgressTableData(
      itemId: serializer.fromJson<String>(json['itemId']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PreparationChecklistProgressTableData copyWith({
    String? itemId,
    bool? isCompleted,
    Value<DateTime?> completedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => PreparationChecklistProgressTableData(
    itemId: itemId ?? this.itemId,
    isCompleted: isCompleted ?? this.isCompleted,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PreparationChecklistProgressTableData copyWithCompanion(
    PreparationChecklistProgressTableCompanion data,
  ) {
    return PreparationChecklistProgressTableData(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PreparationChecklistProgressTableData(')
          ..write('itemId: $itemId, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(itemId, isCompleted, completedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PreparationChecklistProgressTableData &&
          other.itemId == this.itemId &&
          other.isCompleted == this.isCompleted &&
          other.completedAt == this.completedAt &&
          other.updatedAt == this.updatedAt);
}

class PreparationChecklistProgressTableCompanion
    extends UpdateCompanion<PreparationChecklistProgressTableData> {
  final Value<String> itemId;
  final Value<bool> isCompleted;
  final Value<DateTime?> completedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PreparationChecklistProgressTableCompanion({
    this.itemId = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PreparationChecklistProgressTableCompanion.insert({
    required String itemId,
    this.isCompleted = const Value.absent(),
    this.completedAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : itemId = Value(itemId),
       updatedAt = Value(updatedAt);
  static Insertable<PreparationChecklistProgressTableData> custom({
    Expression<String>? itemId,
    Expression<bool>? isCompleted,
    Expression<DateTime>? completedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (completedAt != null) 'completed_at': completedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PreparationChecklistProgressTableCompanion copyWith({
    Value<String>? itemId,
    Value<bool>? isCompleted,
    Value<DateTime?>? completedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PreparationChecklistProgressTableCompanion(
      itemId: itemId ?? this.itemId,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreparationChecklistProgressTableCompanion(')
          ..write('itemId: $itemId, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('completedAt: $completedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTableTable extends UserProfilesTable
    with TableInfo<$UserProfilesTableTable, UserProfilesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> dateOfBirth =
      GeneratedColumn<String>(
        'date_of_birth',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $UserProfilesTableTable.$converterdateOfBirthn,
      );
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avatarUrlMeta = const VerificationMeta(
    'avatarUrl',
  );
  @override
  late final GeneratedColumn<String> avatarUrl = GeneratedColumn<String>(
    'avatar_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    name,
    dateOfBirth,
    country,
    state,
    city,
    avatarUrl,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfilesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('avatar_url')) {
      context.handle(
        _avatarUrlMeta,
        avatarUrl.isAcceptableOrUnknown(data['avatar_url']!, _avatarUrlMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  UserProfilesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfilesTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dateOfBirth: $UserProfilesTableTable.$converterdateOfBirthn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date_of_birth'],
        ),
      ),
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      ),
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      ),
      avatarUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_url'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfilesTableTable createAlias(String alias) {
    return $UserProfilesTableTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdateOfBirth =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $converterdateOfBirthn =
      NullAwareTypeConverter.wrap($converterdateOfBirth);
}

class UserProfilesTableData extends DataClass
    implements Insertable<UserProfilesTableData> {
  /// Supabase authenticated user ID.
  final String userId;
  final String name;
  final DateTime? dateOfBirth;
  final String? country;
  final String? state;
  final String? city;
  final String? avatarUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserProfilesTableData({
    required this.userId,
    required this.name,
    this.dateOfBirth,
    this.country,
    this.state,
    this.city,
    this.avatarUrl,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || dateOfBirth != null) {
      map['date_of_birth'] = Variable<String>(
        $UserProfilesTableTable.$converterdateOfBirthn.toSql(dateOfBirth),
      );
    }
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || state != null) {
      map['state'] = Variable<String>(state);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    if (!nullToAbsent || avatarUrl != null) {
      map['avatar_url'] = Variable<String>(avatarUrl);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesTableCompanion(
      userId: Value(userId),
      name: Value(name),
      dateOfBirth: dateOfBirth == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirth),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      state: state == null && nullToAbsent
          ? const Value.absent()
          : Value(state),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      avatarUrl: avatarUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarUrl),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfilesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfilesTableData(
      userId: serializer.fromJson<String>(json['userId']),
      name: serializer.fromJson<String>(json['name']),
      dateOfBirth: serializer.fromJson<DateTime?>(json['dateOfBirth']),
      country: serializer.fromJson<String?>(json['country']),
      state: serializer.fromJson<String?>(json['state']),
      city: serializer.fromJson<String?>(json['city']),
      avatarUrl: serializer.fromJson<String?>(json['avatarUrl']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'name': serializer.toJson<String>(name),
      'dateOfBirth': serializer.toJson<DateTime?>(dateOfBirth),
      'country': serializer.toJson<String?>(country),
      'state': serializer.toJson<String?>(state),
      'city': serializer.toJson<String?>(city),
      'avatarUrl': serializer.toJson<String?>(avatarUrl),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfilesTableData copyWith({
    String? userId,
    String? name,
    Value<DateTime?> dateOfBirth = const Value.absent(),
    Value<String?> country = const Value.absent(),
    Value<String?> state = const Value.absent(),
    Value<String?> city = const Value.absent(),
    Value<String?> avatarUrl = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserProfilesTableData(
    userId: userId ?? this.userId,
    name: name ?? this.name,
    dateOfBirth: dateOfBirth.present ? dateOfBirth.value : this.dateOfBirth,
    country: country.present ? country.value : this.country,
    state: state.present ? state.value : this.state,
    city: city.present ? city.value : this.city,
    avatarUrl: avatarUrl.present ? avatarUrl.value : this.avatarUrl,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfilesTableData copyWithCompanion(UserProfilesTableCompanion data) {
    return UserProfilesTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      name: data.name.present ? data.name.value : this.name,
      dateOfBirth: data.dateOfBirth.present
          ? data.dateOfBirth.value
          : this.dateOfBirth,
      country: data.country.present ? data.country.value : this.country,
      state: data.state.present ? data.state.value : this.state,
      city: data.city.present ? data.city.value : this.city,
      avatarUrl: data.avatarUrl.present ? data.avatarUrl.value : this.avatarUrl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesTableData(')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('country: $country, ')
          ..write('state: $state, ')
          ..write('city: $city, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    name,
    dateOfBirth,
    country,
    state,
    city,
    avatarUrl,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfilesTableData &&
          other.userId == this.userId &&
          other.name == this.name &&
          other.dateOfBirth == this.dateOfBirth &&
          other.country == this.country &&
          other.state == this.state &&
          other.city == this.city &&
          other.avatarUrl == this.avatarUrl &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesTableCompanion
    extends UpdateCompanion<UserProfilesTableData> {
  final Value<String> userId;
  final Value<String> name;
  final Value<DateTime?> dateOfBirth;
  final Value<String?> country;
  final Value<String?> state;
  final Value<String?> city;
  final Value<String?> avatarUrl;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserProfilesTableCompanion({
    this.userId = const Value.absent(),
    this.name = const Value.absent(),
    this.dateOfBirth = const Value.absent(),
    this.country = const Value.absent(),
    this.state = const Value.absent(),
    this.city = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfilesTableCompanion.insert({
    required String userId,
    required String name,
    this.dateOfBirth = const Value.absent(),
    this.country = const Value.absent(),
    this.state = const Value.absent(),
    this.city = const Value.absent(),
    this.avatarUrl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       name = Value(name);
  static Insertable<UserProfilesTableData> custom({
    Expression<String>? userId,
    Expression<String>? name,
    Expression<String>? dateOfBirth,
    Expression<String>? country,
    Expression<String>? state,
    Expression<String>? city,
    Expression<String>? avatarUrl,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (name != null) 'name': name,
      if (dateOfBirth != null) 'date_of_birth': dateOfBirth,
      if (country != null) 'country': country,
      if (state != null) 'state': state,
      if (city != null) 'city': city,
      if (avatarUrl != null) 'avatar_url': avatarUrl,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfilesTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? name,
    Value<DateTime?>? dateOfBirth,
    Value<String?>? country,
    Value<String?>? state,
    Value<String?>? city,
    Value<String?>? avatarUrl,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserProfilesTableCompanion(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dateOfBirth.present) {
      map['date_of_birth'] = Variable<String>(
        $UserProfilesTableTable.$converterdateOfBirthn.toSql(dateOfBirth.value),
      );
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (avatarUrl.present) {
      map['avatar_url'] = Variable<String>(avatarUrl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesTableCompanion(')
          ..write('userId: $userId, ')
          ..write('name: $name, ')
          ..write('dateOfBirth: $dateOfBirth, ')
          ..write('country: $country, ')
          ..write('state: $state, ')
          ..write('city: $city, ')
          ..write('avatarUrl: $avatarUrl, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AppSettingsTableTable appSettingsTable = $AppSettingsTableTable(
    this,
  );
  late final $PregnancyTableTable pregnancyTable = $PregnancyTableTable(this);
  late final $JournalEntriesTableTable journalEntriesTable =
      $JournalEntriesTableTable(this);
  late final $MoodEntriesTableTable moodEntriesTable = $MoodEntriesTableTable(
    this,
  );
  late final $ExperienceSubmissionsTableTable experienceSubmissionsTable =
      $ExperienceSubmissionsTableTable(this);
  late final $SharedExperiencesTableTable sharedExperiencesTable =
      $SharedExperiencesTableTable(this);
  late final $CalmSessionsTableTable calmSessionsTable =
      $CalmSessionsTableTable(this);
  late final $ContractionSessionsTableTable contractionSessionsTable =
      $ContractionSessionsTableTable(this);
  late final $ContractionsTableTable contractionsTable =
      $ContractionsTableTable(this);
  late final $MovementSessionsTableTable movementSessionsTable =
      $MovementSessionsTableTable(this);
  late final $BabyMovementsTableTable babyMovementsTable =
      $BabyMovementsTableTable(this);
  late final $PhrRecordsTableTable phrRecordsTable = $PhrRecordsTableTable(
    this,
  );
  late final $PhrAttachmentsTableTable phrAttachmentsTable =
      $PhrAttachmentsTableTable(this);
  late final $SafetyCircleContactsTableTable safetyCircleContactsTable =
      $SafetyCircleContactsTableTable(this);
  late final $PreparationChecklistProgressTableTable
  preparationChecklistProgressTable = $PreparationChecklistProgressTableTable(
    this,
  );
  late final $UserProfilesTableTable userProfilesTable =
      $UserProfilesTableTable(this);
  late final Index safetyCircleSlotUnique = Index(
    'safety_circle_slot_unique',
    'CREATE UNIQUE INDEX safety_circle_slot_unique ON safety_circle_contacts_table (slot)',
  );
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final PregnancyDao pregnancyDao = PregnancyDao(this as AppDatabase);
  late final JournalDao journalDao = JournalDao(this as AppDatabase);
  late final MoodDao moodDao = MoodDao(this as AppDatabase);
  late final ExperienceSubmissionDao experienceSubmissionDao =
      ExperienceSubmissionDao(this as AppDatabase);
  late final SharedExperienceDao sharedExperienceDao = SharedExperienceDao(
    this as AppDatabase,
  );
  late final CalmSessionDao calmSessionDao = CalmSessionDao(
    this as AppDatabase,
  );
  late final ContractionDao contractionDao = ContractionDao(
    this as AppDatabase,
  );
  late final ContractionSessionDao contractionSessionDao =
      ContractionSessionDao(this as AppDatabase);
  late final BabyMovementDao babyMovementDao = BabyMovementDao(
    this as AppDatabase,
  );
  late final MovementSessionDao movementSessionDao = MovementSessionDao(
    this as AppDatabase,
  );
  late final PhrRecordDao phrRecordDao = PhrRecordDao(this as AppDatabase);
  late final SafetyCircleDao safetyCircleDao = SafetyCircleDao(
    this as AppDatabase,
  );
  late final PreparationChecklistDao preparationChecklistDao =
      PreparationChecklistDao(this as AppDatabase);
  late final UserProfileDao userProfileDao = UserProfileDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appSettingsTable,
    pregnancyTable,
    journalEntriesTable,
    moodEntriesTable,
    experienceSubmissionsTable,
    sharedExperiencesTable,
    calmSessionsTable,
    contractionSessionsTable,
    contractionsTable,
    movementSessionsTable,
    babyMovementsTable,
    phrRecordsTable,
    phrAttachmentsTable,
    safetyCircleContactsTable,
    preparationChecklistProgressTable,
    userProfilesTable,
    safetyCircleSlotUnique,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'contraction_sessions_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('contractions_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'movement_sessions_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('baby_movements_table', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'phr_records_table',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('phr_attachments_table', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$AppSettingsTableTableCreateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<String> languageCode,
      Value<bool> onboardingCompleted,
      Value<int> currentStep,
      Value<String?> partialData,
      Value<bool> moodReminderEnabled,
      Value<int> moodReminderHour,
      Value<int> moodReminderMinute,
      Value<bool> weeklyReminderEnabled,
      Value<int> weeklyReminderWeekday,
      Value<int> weeklyReminderHour,
      Value<int> weeklyReminderMinute,
      Value<bool> hideNotificationDetails,
      Value<bool> appLockEnabled,
      Value<bool> biometricEnabled,
    });
typedef $$AppSettingsTableTableUpdateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<String> languageCode,
      Value<bool> onboardingCompleted,
      Value<int> currentStep,
      Value<String?> partialData,
      Value<bool> moodReminderEnabled,
      Value<int> moodReminderHour,
      Value<int> moodReminderMinute,
      Value<bool> weeklyReminderEnabled,
      Value<int> weeklyReminderWeekday,
      Value<int> weeklyReminderHour,
      Value<int> weeklyReminderMinute,
      Value<bool> hideNotificationDetails,
      Value<bool> appLockEnabled,
      Value<bool> biometricEnabled,
    });

class $$AppSettingsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStep => $composableBuilder(
    column: $table.currentStep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partialData => $composableBuilder(
    column: $table.partialData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get moodReminderEnabled => $composableBuilder(
    column: $table.moodReminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moodReminderHour => $composableBuilder(
    column: $table.moodReminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get moodReminderMinute => $composableBuilder(
    column: $table.moodReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get weeklyReminderEnabled => $composableBuilder(
    column: $table.weeklyReminderEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyReminderWeekday => $composableBuilder(
    column: $table.weeklyReminderWeekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyReminderHour => $composableBuilder(
    column: $table.weeklyReminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyReminderMinute => $composableBuilder(
    column: $table.weeklyReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hideNotificationDetails => $composableBuilder(
    column: $table.hideNotificationDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get appLockEnabled => $composableBuilder(
    column: $table.appLockEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStep => $composableBuilder(
    column: $table.currentStep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partialData => $composableBuilder(
    column: $table.partialData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get moodReminderEnabled => $composableBuilder(
    column: $table.moodReminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moodReminderHour => $composableBuilder(
    column: $table.moodReminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get moodReminderMinute => $composableBuilder(
    column: $table.moodReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get weeklyReminderEnabled => $composableBuilder(
    column: $table.weeklyReminderEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyReminderWeekday => $composableBuilder(
    column: $table.weeklyReminderWeekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyReminderHour => $composableBuilder(
    column: $table.weeklyReminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyReminderMinute => $composableBuilder(
    column: $table.weeklyReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hideNotificationDetails => $composableBuilder(
    column: $table.hideNotificationDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get appLockEnabled => $composableBuilder(
    column: $table.appLockEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTableTable> {
  $$AppSettingsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get currentStep => $composableBuilder(
    column: $table.currentStep,
    builder: (column) => column,
  );

  GeneratedColumn<String> get partialData => $composableBuilder(
    column: $table.partialData,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get moodReminderEnabled => $composableBuilder(
    column: $table.moodReminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get moodReminderHour => $composableBuilder(
    column: $table.moodReminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get moodReminderMinute => $composableBuilder(
    column: $table.moodReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get weeklyReminderEnabled => $composableBuilder(
    column: $table.weeklyReminderEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyReminderWeekday => $composableBuilder(
    column: $table.weeklyReminderWeekday,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyReminderHour => $composableBuilder(
    column: $table.weeklyReminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyReminderMinute => $composableBuilder(
    column: $table.weeklyReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hideNotificationDetails => $composableBuilder(
    column: $table.hideNotificationDetails,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get appLockEnabled => $composableBuilder(
    column: $table.appLockEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsTableData,
          $$AppSettingsTableTableFilterComposer,
          $$AppSettingsTableTableOrderingComposer,
          $$AppSettingsTableTableAnnotationComposer,
          $$AppSettingsTableTableCreateCompanionBuilder,
          $$AppSettingsTableTableUpdateCompanionBuilder,
          (
            AppSettingsTableData,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsTableTable,
              AppSettingsTableData
            >,
          ),
          AppSettingsTableData,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableTableManager(
    _$AppDatabase db,
    $AppSettingsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<int> currentStep = const Value.absent(),
                Value<String?> partialData = const Value.absent(),
                Value<bool> moodReminderEnabled = const Value.absent(),
                Value<int> moodReminderHour = const Value.absent(),
                Value<int> moodReminderMinute = const Value.absent(),
                Value<bool> weeklyReminderEnabled = const Value.absent(),
                Value<int> weeklyReminderWeekday = const Value.absent(),
                Value<int> weeklyReminderHour = const Value.absent(),
                Value<int> weeklyReminderMinute = const Value.absent(),
                Value<bool> hideNotificationDetails = const Value.absent(),
                Value<bool> appLockEnabled = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
              }) => AppSettingsTableCompanion(
                id: id,
                themeMode: themeMode,
                languageCode: languageCode,
                onboardingCompleted: onboardingCompleted,
                currentStep: currentStep,
                partialData: partialData,
                moodReminderEnabled: moodReminderEnabled,
                moodReminderHour: moodReminderHour,
                moodReminderMinute: moodReminderMinute,
                weeklyReminderEnabled: weeklyReminderEnabled,
                weeklyReminderWeekday: weeklyReminderWeekday,
                weeklyReminderHour: weeklyReminderHour,
                weeklyReminderMinute: weeklyReminderMinute,
                hideNotificationDetails: hideNotificationDetails,
                appLockEnabled: appLockEnabled,
                biometricEnabled: biometricEnabled,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<int> currentStep = const Value.absent(),
                Value<String?> partialData = const Value.absent(),
                Value<bool> moodReminderEnabled = const Value.absent(),
                Value<int> moodReminderHour = const Value.absent(),
                Value<int> moodReminderMinute = const Value.absent(),
                Value<bool> weeklyReminderEnabled = const Value.absent(),
                Value<int> weeklyReminderWeekday = const Value.absent(),
                Value<int> weeklyReminderHour = const Value.absent(),
                Value<int> weeklyReminderMinute = const Value.absent(),
                Value<bool> hideNotificationDetails = const Value.absent(),
                Value<bool> appLockEnabled = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
              }) => AppSettingsTableCompanion.insert(
                id: id,
                themeMode: themeMode,
                languageCode: languageCode,
                onboardingCompleted: onboardingCompleted,
                currentStep: currentStep,
                partialData: partialData,
                moodReminderEnabled: moodReminderEnabled,
                moodReminderHour: moodReminderHour,
                moodReminderMinute: moodReminderMinute,
                weeklyReminderEnabled: weeklyReminderEnabled,
                weeklyReminderWeekday: weeklyReminderWeekday,
                weeklyReminderHour: weeklyReminderHour,
                weeklyReminderMinute: weeklyReminderMinute,
                hideNotificationDetails: hideNotificationDetails,
                appLockEnabled: appLockEnabled,
                biometricEnabled: biometricEnabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTableTable, AppSettingsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $AppSettingsTableTable,
                    AppSettingsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTableTable,
      AppSettingsTableData,
      $$AppSettingsTableTableFilterComposer,
      $$AppSettingsTableTableOrderingComposer,
      $$AppSettingsTableTableAnnotationComposer,
      $$AppSettingsTableTableCreateCompanionBuilder,
      $$AppSettingsTableTableUpdateCompanionBuilder,
      (
        AppSettingsTableData,
        BaseReferences<
          _$AppDatabase,
          $AppSettingsTableTable,
          AppSettingsTableData
        >,
      ),
      AppSettingsTableData,
      PrefetchHooks Function()
    >;
typedef $$PregnancyTableTableCreateCompanionBuilder =
    PregnancyTableCompanion Function({
      Value<int> id,
      Value<DatingMethod?> datingMethod,
      Value<DateTime?> lastMenstrualPeriod,
      Value<bool?> cyclesRegular,
      Value<int?> cycleLengthDays,
      Value<DateTime?> conceptionDate,
      Value<DateTime?> ivfTransferDate,
      Value<int?> ivfEmbryoAgeDays,
      Value<DateTime?> ultrasoundDate,
      Value<int?> ultrasoundGestationalWeeks,
      Value<int?> ultrasoundGestationalDays,
      Value<DateTime?> knownDueDate,
      Value<DateTime?> providerConfirmedDueDate,
      Value<DateTime?> estimatedDueDate,
      Value<bool?> isFirstPregnancy,
    });
typedef $$PregnancyTableTableUpdateCompanionBuilder =
    PregnancyTableCompanion Function({
      Value<int> id,
      Value<DatingMethod?> datingMethod,
      Value<DateTime?> lastMenstrualPeriod,
      Value<bool?> cyclesRegular,
      Value<int?> cycleLengthDays,
      Value<DateTime?> conceptionDate,
      Value<DateTime?> ivfTransferDate,
      Value<int?> ivfEmbryoAgeDays,
      Value<DateTime?> ultrasoundDate,
      Value<int?> ultrasoundGestationalWeeks,
      Value<int?> ultrasoundGestationalDays,
      Value<DateTime?> knownDueDate,
      Value<DateTime?> providerConfirmedDueDate,
      Value<DateTime?> estimatedDueDate,
      Value<bool?> isFirstPregnancy,
    });

class $$PregnancyTableTableFilterComposer
    extends Composer<_$AppDatabase, $PregnancyTableTable> {
  $$PregnancyTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DatingMethod?, DatingMethod, String>
  get datingMethod => $composableBuilder(
    column: $table.datingMethod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get lastMenstrualPeriod => $composableBuilder(
    column: $table.lastMenstrualPeriod,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get cyclesRegular => $composableBuilder(
    column: $table.cyclesRegular,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleLengthDays => $composableBuilder(
    column: $table.cycleLengthDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get conceptionDate => $composableBuilder(
    column: $table.conceptionDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get ivfTransferDate => $composableBuilder(
    column: $table.ivfTransferDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get ivfEmbryoAgeDays => $composableBuilder(
    column: $table.ivfEmbryoAgeDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get ultrasoundDate => $composableBuilder(
    column: $table.ultrasoundDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get ultrasoundGestationalWeeks => $composableBuilder(
    column: $table.ultrasoundGestationalWeeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ultrasoundGestationalDays => $composableBuilder(
    column: $table.ultrasoundGestationalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get knownDueDate => $composableBuilder(
    column: $table.knownDueDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get providerConfirmedDueDate => $composableBuilder(
    column: $table.providerConfirmedDueDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get estimatedDueDate => $composableBuilder(
    column: $table.estimatedDueDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get isFirstPregnancy => $composableBuilder(
    column: $table.isFirstPregnancy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PregnancyTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PregnancyTableTable> {
  $$PregnancyTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get datingMethod => $composableBuilder(
    column: $table.datingMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastMenstrualPeriod => $composableBuilder(
    column: $table.lastMenstrualPeriod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cyclesRegular => $composableBuilder(
    column: $table.cyclesRegular,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleLengthDays => $composableBuilder(
    column: $table.cycleLengthDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get conceptionDate => $composableBuilder(
    column: $table.conceptionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ivfTransferDate => $composableBuilder(
    column: $table.ivfTransferDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ivfEmbryoAgeDays => $composableBuilder(
    column: $table.ivfEmbryoAgeDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ultrasoundDate => $composableBuilder(
    column: $table.ultrasoundDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ultrasoundGestationalWeeks => $composableBuilder(
    column: $table.ultrasoundGestationalWeeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ultrasoundGestationalDays => $composableBuilder(
    column: $table.ultrasoundGestationalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get knownDueDate => $composableBuilder(
    column: $table.knownDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get providerConfirmedDueDate => $composableBuilder(
    column: $table.providerConfirmedDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get estimatedDueDate => $composableBuilder(
    column: $table.estimatedDueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFirstPregnancy => $composableBuilder(
    column: $table.isFirstPregnancy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PregnancyTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PregnancyTableTable> {
  $$PregnancyTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DatingMethod?, String> get datingMethod =>
      $composableBuilder(
        column: $table.datingMethod,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime?, String> get lastMenstrualPeriod =>
      $composableBuilder(
        column: $table.lastMenstrualPeriod,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get cyclesRegular => $composableBuilder(
    column: $table.cyclesRegular,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cycleLengthDays => $composableBuilder(
    column: $table.cycleLengthDays,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, String> get conceptionDate =>
      $composableBuilder(
        column: $table.conceptionDate,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime?, String> get ivfTransferDate =>
      $composableBuilder(
        column: $table.ivfTransferDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get ivfEmbryoAgeDays => $composableBuilder(
    column: $table.ivfEmbryoAgeDays,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, String> get ultrasoundDate =>
      $composableBuilder(
        column: $table.ultrasoundDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get ultrasoundGestationalWeeks => $composableBuilder(
    column: $table.ultrasoundGestationalWeeks,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ultrasoundGestationalDays => $composableBuilder(
    column: $table.ultrasoundGestationalDays,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, String> get knownDueDate =>
      $composableBuilder(
        column: $table.knownDueDate,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<DateTime?, String>
  get providerConfirmedDueDate => $composableBuilder(
    column: $table.providerConfirmedDueDate,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, String> get estimatedDueDate =>
      $composableBuilder(
        column: $table.estimatedDueDate,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get isFirstPregnancy => $composableBuilder(
    column: $table.isFirstPregnancy,
    builder: (column) => column,
  );
}

class $$PregnancyTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PregnancyTableTable,
          PregnancyTableData,
          $$PregnancyTableTableFilterComposer,
          $$PregnancyTableTableOrderingComposer,
          $$PregnancyTableTableAnnotationComposer,
          $$PregnancyTableTableCreateCompanionBuilder,
          $$PregnancyTableTableUpdateCompanionBuilder,
          (
            PregnancyTableData,
            BaseReferences<
              _$AppDatabase,
              $PregnancyTableTable,
              PregnancyTableData
            >,
          ),
          PregnancyTableData,
          PrefetchHooks Function()
        > {
  $$PregnancyTableTableTableManager(
    _$AppDatabase db,
    $PregnancyTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PregnancyTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PregnancyTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PregnancyTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DatingMethod?> datingMethod = const Value.absent(),
                Value<DateTime?> lastMenstrualPeriod = const Value.absent(),
                Value<bool?> cyclesRegular = const Value.absent(),
                Value<int?> cycleLengthDays = const Value.absent(),
                Value<DateTime?> conceptionDate = const Value.absent(),
                Value<DateTime?> ivfTransferDate = const Value.absent(),
                Value<int?> ivfEmbryoAgeDays = const Value.absent(),
                Value<DateTime?> ultrasoundDate = const Value.absent(),
                Value<int?> ultrasoundGestationalWeeks = const Value.absent(),
                Value<int?> ultrasoundGestationalDays = const Value.absent(),
                Value<DateTime?> knownDueDate = const Value.absent(),
                Value<DateTime?> providerConfirmedDueDate =
                    const Value.absent(),
                Value<DateTime?> estimatedDueDate = const Value.absent(),
                Value<bool?> isFirstPregnancy = const Value.absent(),
              }) => PregnancyTableCompanion(
                id: id,
                datingMethod: datingMethod,
                lastMenstrualPeriod: lastMenstrualPeriod,
                cyclesRegular: cyclesRegular,
                cycleLengthDays: cycleLengthDays,
                conceptionDate: conceptionDate,
                ivfTransferDate: ivfTransferDate,
                ivfEmbryoAgeDays: ivfEmbryoAgeDays,
                ultrasoundDate: ultrasoundDate,
                ultrasoundGestationalWeeks: ultrasoundGestationalWeeks,
                ultrasoundGestationalDays: ultrasoundGestationalDays,
                knownDueDate: knownDueDate,
                providerConfirmedDueDate: providerConfirmedDueDate,
                estimatedDueDate: estimatedDueDate,
                isFirstPregnancy: isFirstPregnancy,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DatingMethod?> datingMethod = const Value.absent(),
                Value<DateTime?> lastMenstrualPeriod = const Value.absent(),
                Value<bool?> cyclesRegular = const Value.absent(),
                Value<int?> cycleLengthDays = const Value.absent(),
                Value<DateTime?> conceptionDate = const Value.absent(),
                Value<DateTime?> ivfTransferDate = const Value.absent(),
                Value<int?> ivfEmbryoAgeDays = const Value.absent(),
                Value<DateTime?> ultrasoundDate = const Value.absent(),
                Value<int?> ultrasoundGestationalWeeks = const Value.absent(),
                Value<int?> ultrasoundGestationalDays = const Value.absent(),
                Value<DateTime?> knownDueDate = const Value.absent(),
                Value<DateTime?> providerConfirmedDueDate =
                    const Value.absent(),
                Value<DateTime?> estimatedDueDate = const Value.absent(),
                Value<bool?> isFirstPregnancy = const Value.absent(),
              }) => PregnancyTableCompanion.insert(
                id: id,
                datingMethod: datingMethod,
                lastMenstrualPeriod: lastMenstrualPeriod,
                cyclesRegular: cyclesRegular,
                cycleLengthDays: cycleLengthDays,
                conceptionDate: conceptionDate,
                ivfTransferDate: ivfTransferDate,
                ivfEmbryoAgeDays: ivfEmbryoAgeDays,
                ultrasoundDate: ultrasoundDate,
                ultrasoundGestationalWeeks: ultrasoundGestationalWeeks,
                ultrasoundGestationalDays: ultrasoundGestationalDays,
                knownDueDate: knownDueDate,
                providerConfirmedDueDate: providerConfirmedDueDate,
                estimatedDueDate: estimatedDueDate,
                isFirstPregnancy: isFirstPregnancy,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PregnancyTableTable, PregnancyTableData>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PregnancyTableTable,
                    PregnancyTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PregnancyTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PregnancyTableTable,
      PregnancyTableData,
      $$PregnancyTableTableFilterComposer,
      $$PregnancyTableTableOrderingComposer,
      $$PregnancyTableTableAnnotationComposer,
      $$PregnancyTableTableCreateCompanionBuilder,
      $$PregnancyTableTableUpdateCompanionBuilder,
      (
        PregnancyTableData,
        BaseReferences<_$AppDatabase, $PregnancyTableTable, PregnancyTableData>,
      ),
      PregnancyTableData,
      PrefetchHooks Function()
    >;
typedef $$JournalEntriesTableTableCreateCompanionBuilder =
    JournalEntriesTableCompanion Function({
      required String id,
      required String entryType,
      Value<String?> title,
      required String body,
      required DateTime createdAt,
      Value<DateTime?> updatedAt,
      Value<String?> linkedEntityType,
      Value<String?> linkedEntityId,
      Value<int> rowid,
    });
typedef $$JournalEntriesTableTableUpdateCompanionBuilder =
    JournalEntriesTableCompanion Function({
      Value<String> id,
      Value<String> entryType,
      Value<String?> title,
      Value<String> body,
      Value<DateTime> createdAt,
      Value<DateTime?> updatedAt,
      Value<String?> linkedEntityType,
      Value<String?> linkedEntityId,
      Value<int> rowid,
    });

class $$JournalEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $JournalEntriesTableTable> {
  $$JournalEntriesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedEntityType => $composableBuilder(
    column: $table.linkedEntityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JournalEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $JournalEntriesTableTable> {
  $$JournalEntriesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedEntityType => $composableBuilder(
    column: $table.linkedEntityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JournalEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $JournalEntriesTableTable> {
  $$JournalEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entryType =>
      $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get linkedEntityType => $composableBuilder(
    column: $table.linkedEntityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get linkedEntityId => $composableBuilder(
    column: $table.linkedEntityId,
    builder: (column) => column,
  );
}

class $$JournalEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JournalEntriesTableTable,
          JournalEntriesTableData,
          $$JournalEntriesTableTableFilterComposer,
          $$JournalEntriesTableTableOrderingComposer,
          $$JournalEntriesTableTableAnnotationComposer,
          $$JournalEntriesTableTableCreateCompanionBuilder,
          $$JournalEntriesTableTableUpdateCompanionBuilder,
          (
            JournalEntriesTableData,
            BaseReferences<
              _$AppDatabase,
              $JournalEntriesTableTable,
              JournalEntriesTableData
            >,
          ),
          JournalEntriesTableData,
          PrefetchHooks Function()
        > {
  $$JournalEntriesTableTableTableManager(
    _$AppDatabase db,
    $JournalEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JournalEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JournalEntriesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$JournalEntriesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entryType = const Value.absent(),
                Value<String?> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String?> linkedEntityType = const Value.absent(),
                Value<String?> linkedEntityId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesTableCompanion(
                id: id,
                entryType: entryType,
                title: title,
                body: body,
                createdAt: createdAt,
                updatedAt: updatedAt,
                linkedEntityType: linkedEntityType,
                linkedEntityId: linkedEntityId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entryType,
                Value<String?> title = const Value.absent(),
                required String body,
                required DateTime createdAt,
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<String?> linkedEntityType = const Value.absent(),
                Value<String?> linkedEntityId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => JournalEntriesTableCompanion.insert(
                id: id,
                entryType: entryType,
                title: title,
                body: body,
                createdAt: createdAt,
                updatedAt: updatedAt,
                linkedEntityType: linkedEntityType,
                linkedEntityId: linkedEntityId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $JournalEntriesTableTable,
                    JournalEntriesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $JournalEntriesTableTable,
                    JournalEntriesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JournalEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JournalEntriesTableTable,
      JournalEntriesTableData,
      $$JournalEntriesTableTableFilterComposer,
      $$JournalEntriesTableTableOrderingComposer,
      $$JournalEntriesTableTableAnnotationComposer,
      $$JournalEntriesTableTableCreateCompanionBuilder,
      $$JournalEntriesTableTableUpdateCompanionBuilder,
      (
        JournalEntriesTableData,
        BaseReferences<
          _$AppDatabase,
          $JournalEntriesTableTable,
          JournalEntriesTableData
        >,
      ),
      JournalEntriesTableData,
      PrefetchHooks Function()
    >;
typedef $$MoodEntriesTableTableCreateCompanionBuilder =
    MoodEntriesTableCompanion Function({
      required String id,
      required String date,
      required DateTime createdAt,
      required MoodType mood,
      Value<String?> note,
      Value<bool> offeredSupport,
      Value<MoodSupportResponse> supportResponse,
      Value<String?> journalEntryId,
      Value<int> rowid,
    });
typedef $$MoodEntriesTableTableUpdateCompanionBuilder =
    MoodEntriesTableCompanion Function({
      Value<String> id,
      Value<String> date,
      Value<DateTime> createdAt,
      Value<MoodType> mood,
      Value<String?> note,
      Value<bool> offeredSupport,
      Value<MoodSupportResponse> supportResponse,
      Value<String?> journalEntryId,
      Value<int> rowid,
    });

class $$MoodEntriesTableTableFilterComposer
    extends Composer<_$AppDatabase, $MoodEntriesTableTable> {
  $$MoodEntriesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MoodType, MoodType, String> get mood =>
      $composableBuilder(
        column: $table.mood,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get offeredSupport => $composableBuilder(
    column: $table.offeredSupport,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    MoodSupportResponse,
    MoodSupportResponse,
    String
  >
  get supportResponse => $composableBuilder(
    column: $table.supportResponse,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get journalEntryId => $composableBuilder(
    column: $table.journalEntryId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MoodEntriesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MoodEntriesTableTable> {
  $$MoodEntriesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mood => $composableBuilder(
    column: $table.mood,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get offeredSupport => $composableBuilder(
    column: $table.offeredSupport,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get supportResponse => $composableBuilder(
    column: $table.supportResponse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get journalEntryId => $composableBuilder(
    column: $table.journalEntryId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MoodEntriesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MoodEntriesTableTable> {
  $$MoodEntriesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MoodType, String> get mood =>
      $composableBuilder(column: $table.mood, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<bool> get offeredSupport => $composableBuilder(
    column: $table.offeredSupport,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<MoodSupportResponse, String>
  get supportResponse => $composableBuilder(
    column: $table.supportResponse,
    builder: (column) => column,
  );

  GeneratedColumn<String> get journalEntryId => $composableBuilder(
    column: $table.journalEntryId,
    builder: (column) => column,
  );
}

class $$MoodEntriesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MoodEntriesTableTable,
          MoodEntriesTableData,
          $$MoodEntriesTableTableFilterComposer,
          $$MoodEntriesTableTableOrderingComposer,
          $$MoodEntriesTableTableAnnotationComposer,
          $$MoodEntriesTableTableCreateCompanionBuilder,
          $$MoodEntriesTableTableUpdateCompanionBuilder,
          (
            MoodEntriesTableData,
            BaseReferences<
              _$AppDatabase,
              $MoodEntriesTableTable,
              MoodEntriesTableData
            >,
          ),
          MoodEntriesTableData,
          PrefetchHooks Function()
        > {
  $$MoodEntriesTableTableTableManager(
    _$AppDatabase db,
    $MoodEntriesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MoodEntriesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MoodEntriesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MoodEntriesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<MoodType> mood = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<bool> offeredSupport = const Value.absent(),
                Value<MoodSupportResponse> supportResponse =
                    const Value.absent(),
                Value<String?> journalEntryId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoodEntriesTableCompanion(
                id: id,
                date: date,
                createdAt: createdAt,
                mood: mood,
                note: note,
                offeredSupport: offeredSupport,
                supportResponse: supportResponse,
                journalEntryId: journalEntryId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String date,
                required DateTime createdAt,
                required MoodType mood,
                Value<String?> note = const Value.absent(),
                Value<bool> offeredSupport = const Value.absent(),
                Value<MoodSupportResponse> supportResponse =
                    const Value.absent(),
                Value<String?> journalEntryId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MoodEntriesTableCompanion.insert(
                id: id,
                date: date,
                createdAt: createdAt,
                mood: mood,
                note: note,
                offeredSupport: offeredSupport,
                supportResponse: supportResponse,
                journalEntryId: journalEntryId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MoodEntriesTableTable, MoodEntriesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $MoodEntriesTableTable,
                    MoodEntriesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MoodEntriesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MoodEntriesTableTable,
      MoodEntriesTableData,
      $$MoodEntriesTableTableFilterComposer,
      $$MoodEntriesTableTableOrderingComposer,
      $$MoodEntriesTableTableAnnotationComposer,
      $$MoodEntriesTableTableCreateCompanionBuilder,
      $$MoodEntriesTableTableUpdateCompanionBuilder,
      (
        MoodEntriesTableData,
        BaseReferences<
          _$AppDatabase,
          $MoodEntriesTableTable,
          MoodEntriesTableData
        >,
      ),
      MoodEntriesTableData,
      PrefetchHooks Function()
    >;
typedef $$ExperienceSubmissionsTableTableCreateCompanionBuilder =
    ExperienceSubmissionsTableCompanion Function({
      required String id,
      Value<String?> authorId,
      required String title,
      required String story,
      required ExperienceCategory category,
      Value<ExperienceAttribution> attribution,
      Value<String?> displayName,
      Value<bool> consentToPublish,
      Value<String?> consentVersion,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<ExperienceModerationStatus> moderationStatus,
      Value<ExperienceSyncStatus> syncStatus,
      Value<String?> moderationFeedback,
      Value<int> rowid,
    });
typedef $$ExperienceSubmissionsTableTableUpdateCompanionBuilder =
    ExperienceSubmissionsTableCompanion Function({
      Value<String> id,
      Value<String?> authorId,
      Value<String> title,
      Value<String> story,
      Value<ExperienceCategory> category,
      Value<ExperienceAttribution> attribution,
      Value<String?> displayName,
      Value<bool> consentToPublish,
      Value<String?> consentVersion,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<ExperienceModerationStatus> moderationStatus,
      Value<ExperienceSyncStatus> syncStatus,
      Value<String?> moderationFeedback,
      Value<int> rowid,
    });

class $$ExperienceSubmissionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ExperienceSubmissionsTableTable> {
  $$ExperienceSubmissionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get story => $composableBuilder(
    column: $table.story,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ExperienceCategory, ExperienceCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    ExperienceAttribution,
    ExperienceAttribution,
    String
  >
  get attribution => $composableBuilder(
    column: $table.attribution,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get consentToPublish => $composableBuilder(
    column: $table.consentToPublish,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consentVersion => $composableBuilder(
    column: $table.consentVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    ExperienceModerationStatus,
    ExperienceModerationStatus,
    String
  >
  get moderationStatus => $composableBuilder(
    column: $table.moderationStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    ExperienceSyncStatus,
    ExperienceSyncStatus,
    String
  >
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get moderationFeedback => $composableBuilder(
    column: $table.moderationFeedback,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExperienceSubmissionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ExperienceSubmissionsTableTable> {
  $$ExperienceSubmissionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorId => $composableBuilder(
    column: $table.authorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get story => $composableBuilder(
    column: $table.story,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attribution => $composableBuilder(
    column: $table.attribution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get consentToPublish => $composableBuilder(
    column: $table.consentToPublish,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consentVersion => $composableBuilder(
    column: $table.consentVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moderationStatus => $composableBuilder(
    column: $table.moderationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moderationFeedback => $composableBuilder(
    column: $table.moderationFeedback,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExperienceSubmissionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExperienceSubmissionsTableTable> {
  $$ExperienceSubmissionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get authorId =>
      $composableBuilder(column: $table.authorId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get story =>
      $composableBuilder(column: $table.story, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExperienceCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExperienceAttribution, String>
  get attribution => $composableBuilder(
    column: $table.attribution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get consentToPublish => $composableBuilder(
    column: $table.consentToPublish,
    builder: (column) => column,
  );

  GeneratedColumn<String> get consentVersion => $composableBuilder(
    column: $table.consentVersion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExperienceModerationStatus, String>
  get moderationStatus => $composableBuilder(
    column: $table.moderationStatus,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<ExperienceSyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get moderationFeedback => $composableBuilder(
    column: $table.moderationFeedback,
    builder: (column) => column,
  );
}

class $$ExperienceSubmissionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExperienceSubmissionsTableTable,
          ExperienceSubmissionsTableData,
          $$ExperienceSubmissionsTableTableFilterComposer,
          $$ExperienceSubmissionsTableTableOrderingComposer,
          $$ExperienceSubmissionsTableTableAnnotationComposer,
          $$ExperienceSubmissionsTableTableCreateCompanionBuilder,
          $$ExperienceSubmissionsTableTableUpdateCompanionBuilder,
          (
            ExperienceSubmissionsTableData,
            BaseReferences<
              _$AppDatabase,
              $ExperienceSubmissionsTableTable,
              ExperienceSubmissionsTableData
            >,
          ),
          ExperienceSubmissionsTableData,
          PrefetchHooks Function()
        > {
  $$ExperienceSubmissionsTableTableTableManager(
    _$AppDatabase db,
    $ExperienceSubmissionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExperienceSubmissionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ExperienceSubmissionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ExperienceSubmissionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> authorId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> story = const Value.absent(),
                Value<ExperienceCategory> category = const Value.absent(),
                Value<ExperienceAttribution> attribution = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<bool> consentToPublish = const Value.absent(),
                Value<String?> consentVersion = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<ExperienceModerationStatus> moderationStatus =
                    const Value.absent(),
                Value<ExperienceSyncStatus> syncStatus = const Value.absent(),
                Value<String?> moderationFeedback = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExperienceSubmissionsTableCompanion(
                id: id,
                authorId: authorId,
                title: title,
                story: story,
                category: category,
                attribution: attribution,
                displayName: displayName,
                consentToPublish: consentToPublish,
                consentVersion: consentVersion,
                createdAt: createdAt,
                updatedAt: updatedAt,
                moderationStatus: moderationStatus,
                syncStatus: syncStatus,
                moderationFeedback: moderationFeedback,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> authorId = const Value.absent(),
                required String title,
                required String story,
                required ExperienceCategory category,
                Value<ExperienceAttribution> attribution = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<bool> consentToPublish = const Value.absent(),
                Value<String?> consentVersion = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<ExperienceModerationStatus> moderationStatus =
                    const Value.absent(),
                Value<ExperienceSyncStatus> syncStatus = const Value.absent(),
                Value<String?> moderationFeedback = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExperienceSubmissionsTableCompanion.insert(
                id: id,
                authorId: authorId,
                title: title,
                story: story,
                category: category,
                attribution: attribution,
                displayName: displayName,
                consentToPublish: consentToPublish,
                consentVersion: consentVersion,
                createdAt: createdAt,
                updatedAt: updatedAt,
                moderationStatus: moderationStatus,
                syncStatus: syncStatus,
                moderationFeedback: moderationFeedback,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ExperienceSubmissionsTableTable,
                    ExperienceSubmissionsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ExperienceSubmissionsTableTable,
                    ExperienceSubmissionsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExperienceSubmissionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExperienceSubmissionsTableTable,
      ExperienceSubmissionsTableData,
      $$ExperienceSubmissionsTableTableFilterComposer,
      $$ExperienceSubmissionsTableTableOrderingComposer,
      $$ExperienceSubmissionsTableTableAnnotationComposer,
      $$ExperienceSubmissionsTableTableCreateCompanionBuilder,
      $$ExperienceSubmissionsTableTableUpdateCompanionBuilder,
      (
        ExperienceSubmissionsTableData,
        BaseReferences<
          _$AppDatabase,
          $ExperienceSubmissionsTableTable,
          ExperienceSubmissionsTableData
        >,
      ),
      ExperienceSubmissionsTableData,
      PrefetchHooks Function()
    >;
typedef $$SharedExperiencesTableTableCreateCompanionBuilder =
    SharedExperiencesTableCompanion Function({
      required String id,
      required String title,
      required String story,
      required ExperienceCategory category,
      Value<ExperienceAttribution> attribution,
      Value<String?> displayName,
      Value<String> tagsJson,
      required DateTime publishedAt,
      required DateTime updatedAt,
      required DateTime cachedAt,
      Value<int> rowid,
    });
typedef $$SharedExperiencesTableTableUpdateCompanionBuilder =
    SharedExperiencesTableCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> story,
      Value<ExperienceCategory> category,
      Value<ExperienceAttribution> attribution,
      Value<String?> displayName,
      Value<String> tagsJson,
      Value<DateTime> publishedAt,
      Value<DateTime> updatedAt,
      Value<DateTime> cachedAt,
      Value<int> rowid,
    });

class $$SharedExperiencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SharedExperiencesTableTable> {
  $$SharedExperiencesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get story => $composableBuilder(
    column: $table.story,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ExperienceCategory, ExperienceCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    ExperienceAttribution,
    ExperienceAttribution,
    String
  >
  get attribution => $composableBuilder(
    column: $table.attribution,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SharedExperiencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SharedExperiencesTableTable> {
  $$SharedExperiencesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get story => $composableBuilder(
    column: $table.story,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attribution => $composableBuilder(
    column: $table.attribution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
    column: $table.cachedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SharedExperiencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SharedExperiencesTableTable> {
  $$SharedExperiencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get story =>
      $composableBuilder(column: $table.story, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExperienceCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExperienceAttribution, String>
  get attribution => $composableBuilder(
    column: $table.attribution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get publishedAt => $composableBuilder(
    column: $table.publishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);
}

class $$SharedExperiencesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SharedExperiencesTableTable,
          SharedExperiencesTableData,
          $$SharedExperiencesTableTableFilterComposer,
          $$SharedExperiencesTableTableOrderingComposer,
          $$SharedExperiencesTableTableAnnotationComposer,
          $$SharedExperiencesTableTableCreateCompanionBuilder,
          $$SharedExperiencesTableTableUpdateCompanionBuilder,
          (
            SharedExperiencesTableData,
            BaseReferences<
              _$AppDatabase,
              $SharedExperiencesTableTable,
              SharedExperiencesTableData
            >,
          ),
          SharedExperiencesTableData,
          PrefetchHooks Function()
        > {
  $$SharedExperiencesTableTableTableManager(
    _$AppDatabase db,
    $SharedExperiencesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SharedExperiencesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SharedExperiencesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SharedExperiencesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> story = const Value.absent(),
                Value<ExperienceCategory> category = const Value.absent(),
                Value<ExperienceAttribution> attribution = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<DateTime> publishedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime> cachedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SharedExperiencesTableCompanion(
                id: id,
                title: title,
                story: story,
                category: category,
                attribution: attribution,
                displayName: displayName,
                tagsJson: tagsJson,
                publishedAt: publishedAt,
                updatedAt: updatedAt,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String story,
                required ExperienceCategory category,
                Value<ExperienceAttribution> attribution = const Value.absent(),
                Value<String?> displayName = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                required DateTime publishedAt,
                required DateTime updatedAt,
                required DateTime cachedAt,
                Value<int> rowid = const Value.absent(),
              }) => SharedExperiencesTableCompanion.insert(
                id: id,
                title: title,
                story: story,
                category: category,
                attribution: attribution,
                displayName: displayName,
                tagsJson: tagsJson,
                publishedAt: publishedAt,
                updatedAt: updatedAt,
                cachedAt: cachedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SharedExperiencesTableTable,
                    SharedExperiencesTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SharedExperiencesTableTable,
                    SharedExperiencesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SharedExperiencesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SharedExperiencesTableTable,
      SharedExperiencesTableData,
      $$SharedExperiencesTableTableFilterComposer,
      $$SharedExperiencesTableTableOrderingComposer,
      $$SharedExperiencesTableTableAnnotationComposer,
      $$SharedExperiencesTableTableCreateCompanionBuilder,
      $$SharedExperiencesTableTableUpdateCompanionBuilder,
      (
        SharedExperiencesTableData,
        BaseReferences<
          _$AppDatabase,
          $SharedExperiencesTableTable,
          SharedExperiencesTableData
        >,
      ),
      SharedExperiencesTableData,
      PrefetchHooks Function()
    >;
typedef $$CalmSessionsTableTableCreateCompanionBuilder =
    CalmSessionsTableCompanion Function({
      required String id,
      required CalmPracticeId practiceId,
      required DateTime startedAt,
      required DateTime completedAt,
      Value<int> rowid,
    });
typedef $$CalmSessionsTableTableUpdateCompanionBuilder =
    CalmSessionsTableCompanion Function({
      Value<String> id,
      Value<CalmPracticeId> practiceId,
      Value<DateTime> startedAt,
      Value<DateTime> completedAt,
      Value<int> rowid,
    });

class $$CalmSessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CalmSessionsTableTable> {
  $$CalmSessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<CalmPracticeId, CalmPracticeId, String>
  get practiceId => $composableBuilder(
    column: $table.practiceId,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CalmSessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CalmSessionsTableTable> {
  $$CalmSessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get practiceId => $composableBuilder(
    column: $table.practiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CalmSessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalmSessionsTableTable> {
  $$CalmSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<CalmPracticeId, String> get practiceId =>
      $composableBuilder(
        column: $table.practiceId,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$CalmSessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalmSessionsTableTable,
          CalmSessionsTableData,
          $$CalmSessionsTableTableFilterComposer,
          $$CalmSessionsTableTableOrderingComposer,
          $$CalmSessionsTableTableAnnotationComposer,
          $$CalmSessionsTableTableCreateCompanionBuilder,
          $$CalmSessionsTableTableUpdateCompanionBuilder,
          (
            CalmSessionsTableData,
            BaseReferences<
              _$AppDatabase,
              $CalmSessionsTableTable,
              CalmSessionsTableData
            >,
          ),
          CalmSessionsTableData,
          PrefetchHooks Function()
        > {
  $$CalmSessionsTableTableTableManager(
    _$AppDatabase db,
    $CalmSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalmSessionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalmSessionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalmSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<CalmPracticeId> practiceId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalmSessionsTableCompanion(
                id: id,
                practiceId: practiceId,
                startedAt: startedAt,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required CalmPracticeId practiceId,
                required DateTime startedAt,
                required DateTime completedAt,
                Value<int> rowid = const Value.absent(),
              }) => CalmSessionsTableCompanion.insert(
                id: id,
                practiceId: practiceId,
                startedAt: startedAt,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalmSessionsTableTable, CalmSessionsTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CalmSessionsTableTable,
                    CalmSessionsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CalmSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalmSessionsTableTable,
      CalmSessionsTableData,
      $$CalmSessionsTableTableFilterComposer,
      $$CalmSessionsTableTableOrderingComposer,
      $$CalmSessionsTableTableAnnotationComposer,
      $$CalmSessionsTableTableCreateCompanionBuilder,
      $$CalmSessionsTableTableUpdateCompanionBuilder,
      (
        CalmSessionsTableData,
        BaseReferences<
          _$AppDatabase,
          $CalmSessionsTableTable,
          CalmSessionsTableData
        >,
      ),
      CalmSessionsTableData,
      PrefetchHooks Function()
    >;
typedef $$ContractionSessionsTableTableCreateCompanionBuilder =
    ContractionSessionsTableCompanion Function({
      required String id,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      required ContractionSessionStatus status,
      Value<int> rowid,
    });
typedef $$ContractionSessionsTableTableUpdateCompanionBuilder =
    ContractionSessionsTableCompanion Function({
      Value<String> id,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<ContractionSessionStatus> status,
      Value<int> rowid,
    });

final class $$ContractionSessionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ContractionSessionsTableTable,
          ContractionSessionsTableData
        > {
  $$ContractionSessionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ContractionsTableTable,
    List<ContractionsTableData>
  >
  _contractionsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.contractionsTable,
        aliasName:
            'contraction_sessions_table__id__contractions_table__session_id',
      );

  $$ContractionsTableTableProcessedTableManager get contractionsTableRefs {
    final manager = $$ContractionsTableTableTableManager(
      $_db,
      $_db.contractionsTable,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contractionsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ContractionSessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ContractionSessionsTableTable> {
  $$ContractionSessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    ContractionSessionStatus,
    ContractionSessionStatus,
    String
  >
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> contractionsTableRefs(
    Expression<bool> Function($$ContractionsTableTableFilterComposer f) f,
  ) {
    final $$ContractionsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contractionsTable,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContractionsTableTableFilterComposer(
            $db: $db,
            $table: $db.contractionsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContractionSessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ContractionSessionsTableTable> {
  $$ContractionSessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContractionSessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContractionSessionsTableTable> {
  $$ContractionSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ContractionSessionStatus, String>
  get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  Expression<T> contractionsTableRefs<T extends Object>(
    Expression<T> Function($$ContractionsTableTableAnnotationComposer a) f,
  ) {
    final $$ContractionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.contractionsTable,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContractionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.contractionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ContractionSessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContractionSessionsTableTable,
          ContractionSessionsTableData,
          $$ContractionSessionsTableTableFilterComposer,
          $$ContractionSessionsTableTableOrderingComposer,
          $$ContractionSessionsTableTableAnnotationComposer,
          $$ContractionSessionsTableTableCreateCompanionBuilder,
          $$ContractionSessionsTableTableUpdateCompanionBuilder,
          (
            ContractionSessionsTableData,
            $$ContractionSessionsTableTableReferences,
          ),
          ContractionSessionsTableData,
          PrefetchHooks Function({bool contractionsTableRefs})
        > {
  $$ContractionSessionsTableTableTableManager(
    _$AppDatabase db,
    $ContractionSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContractionSessionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ContractionSessionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ContractionSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<ContractionSessionStatus> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContractionSessionsTableCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                required ContractionSessionStatus status,
                Value<int> rowid = const Value.absent(),
              }) => ContractionSessionsTableCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ContractionSessionsTableTable,
                    ContractionSessionsTableData
                  >(table),
                  $$ContractionSessionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({contractionsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (contractionsTableRefs) db.contractionsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (contractionsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ContractionSessionsTableData,
                      $ContractionSessionsTableTable,
                      ContractionsTableData,
                      $ContractionsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ContractionSessionsTableTableReferences
                          ._contractionsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ContractionSessionsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).contractionsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ContractionSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContractionSessionsTableTable,
      ContractionSessionsTableData,
      $$ContractionSessionsTableTableFilterComposer,
      $$ContractionSessionsTableTableOrderingComposer,
      $$ContractionSessionsTableTableAnnotationComposer,
      $$ContractionSessionsTableTableCreateCompanionBuilder,
      $$ContractionSessionsTableTableUpdateCompanionBuilder,
      (ContractionSessionsTableData, $$ContractionSessionsTableTableReferences),
      ContractionSessionsTableData,
      PrefetchHooks Function({bool contractionsTableRefs})
    >;
typedef $$ContractionsTableTableCreateCompanionBuilder =
    ContractionsTableCompanion Function({
      required String id,
      required String sessionId,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<ContractionIntensity?> intensity,
      Value<String?> note,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ContractionsTableTableUpdateCompanionBuilder =
    ContractionsTableCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<ContractionIntensity?> intensity,
      Value<String?> note,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ContractionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ContractionsTableTable,
          ContractionsTableData
        > {
  $$ContractionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ContractionSessionsTableTable _sessionIdTable(_$AppDatabase db) =>
      db.contractionSessionsTable.createAlias(
        'contractions_table__session_id__contraction_sessions_table__id',
      );

  $$ContractionSessionsTableTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$ContractionSessionsTableTableTableManager(
      $_db,
      $_db.contractionSessionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContractionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ContractionsTableTable> {
  $$ContractionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    ContractionIntensity?,
    ContractionIntensity,
    String
  >
  get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ContractionSessionsTableTableFilterComposer get sessionId {
    final $$ContractionSessionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.contractionSessionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContractionSessionsTableTableFilterComposer(
                $db: $db,
                $table: $db.contractionSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ContractionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ContractionsTableTable> {
  $$ContractionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ContractionSessionsTableTableOrderingComposer get sessionId {
    final $$ContractionSessionsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.contractionSessionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContractionSessionsTableTableOrderingComposer(
                $db: $db,
                $table: $db.contractionSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ContractionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContractionsTableTable> {
  $$ContractionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ContractionIntensity?, String>
  get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ContractionSessionsTableTableAnnotationComposer get sessionId {
    final $$ContractionSessionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.contractionSessionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContractionSessionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.contractionSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ContractionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContractionsTableTable,
          ContractionsTableData,
          $$ContractionsTableTableFilterComposer,
          $$ContractionsTableTableOrderingComposer,
          $$ContractionsTableTableAnnotationComposer,
          $$ContractionsTableTableCreateCompanionBuilder,
          $$ContractionsTableTableUpdateCompanionBuilder,
          (ContractionsTableData, $$ContractionsTableTableReferences),
          ContractionsTableData,
          PrefetchHooks Function({bool sessionId})
        > {
  $$ContractionsTableTableTableManager(
    _$AppDatabase db,
    $ContractionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContractionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContractionsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContractionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<ContractionIntensity?> intensity = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ContractionsTableCompanion(
                id: id,
                sessionId: sessionId,
                startedAt: startedAt,
                endedAt: endedAt,
                intensity: intensity,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<ContractionIntensity?> intensity = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ContractionsTableCompanion.insert(
                id: id,
                sessionId: sessionId,
                startedAt: startedAt,
                endedAt: endedAt,
                intensity: intensity,
                note: note,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ContractionsTableTable, ContractionsTableData>(
                    table,
                  ),
                  $$ContractionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$ContractionsTableTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$ContractionsTableTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ContractionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContractionsTableTable,
      ContractionsTableData,
      $$ContractionsTableTableFilterComposer,
      $$ContractionsTableTableOrderingComposer,
      $$ContractionsTableTableAnnotationComposer,
      $$ContractionsTableTableCreateCompanionBuilder,
      $$ContractionsTableTableUpdateCompanionBuilder,
      (ContractionsTableData, $$ContractionsTableTableReferences),
      ContractionsTableData,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$MovementSessionsTableTableCreateCompanionBuilder =
    MovementSessionsTableCompanion Function({
      required String id,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      required MovementSessionStatus status,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MovementSessionsTableTableUpdateCompanionBuilder =
    MovementSessionsTableCompanion Function({
      Value<String> id,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<MovementSessionStatus> status,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$MovementSessionsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MovementSessionsTableTable,
          MovementSessionsTableData
        > {
  $$MovementSessionsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $BabyMovementsTableTable,
    List<BabyMovementsTableData>
  >
  _babyMovementsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.babyMovementsTable,
        aliasName:
            'movement_sessions_table__id__baby_movements_table__session_id',
      );

  $$BabyMovementsTableTableProcessedTableManager get babyMovementsTableRefs {
    final manager = $$BabyMovementsTableTableTableManager(
      $_db,
      $_db.babyMovementsTable,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _babyMovementsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MovementSessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $MovementSessionsTableTable> {
  $$MovementSessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    MovementSessionStatus,
    MovementSessionStatus,
    String
  >
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> babyMovementsTableRefs(
    Expression<bool> Function($$BabyMovementsTableTableFilterComposer f) f,
  ) {
    final $$BabyMovementsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyMovementsTable,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyMovementsTableTableFilterComposer(
            $db: $db,
            $table: $db.babyMovementsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MovementSessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $MovementSessionsTableTable> {
  $$MovementSessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MovementSessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $MovementSessionsTableTable> {
  $$MovementSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MovementSessionStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> babyMovementsTableRefs<T extends Object>(
    Expression<T> Function($$BabyMovementsTableTableAnnotationComposer a) f,
  ) {
    final $$BabyMovementsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.babyMovementsTable,
          getReferencedColumn: (t) => t.sessionId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$BabyMovementsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.babyMovementsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MovementSessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MovementSessionsTableTable,
          MovementSessionsTableData,
          $$MovementSessionsTableTableFilterComposer,
          $$MovementSessionsTableTableOrderingComposer,
          $$MovementSessionsTableTableAnnotationComposer,
          $$MovementSessionsTableTableCreateCompanionBuilder,
          $$MovementSessionsTableTableUpdateCompanionBuilder,
          (MovementSessionsTableData, $$MovementSessionsTableTableReferences),
          MovementSessionsTableData,
          PrefetchHooks Function({bool babyMovementsTableRefs})
        > {
  $$MovementSessionsTableTableTableManager(
    _$AppDatabase db,
    $MovementSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MovementSessionsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MovementSessionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MovementSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<MovementSessionStatus> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MovementSessionsTableCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                required MovementSessionStatus status,
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MovementSessionsTableCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                status: status,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MovementSessionsTableTable,
                    MovementSessionsTableData
                  >(table),
                  $$MovementSessionsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyMovementsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (babyMovementsTableRefs) db.babyMovementsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (babyMovementsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      MovementSessionsTableData,
                      $MovementSessionsTableTable,
                      BabyMovementsTableData,
                      $BabyMovementsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$MovementSessionsTableTableReferences
                          ._babyMovementsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MovementSessionsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).babyMovementsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MovementSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MovementSessionsTableTable,
      MovementSessionsTableData,
      $$MovementSessionsTableTableFilterComposer,
      $$MovementSessionsTableTableOrderingComposer,
      $$MovementSessionsTableTableAnnotationComposer,
      $$MovementSessionsTableTableCreateCompanionBuilder,
      $$MovementSessionsTableTableUpdateCompanionBuilder,
      (MovementSessionsTableData, $$MovementSessionsTableTableReferences),
      MovementSessionsTableData,
      PrefetchHooks Function({bool babyMovementsTableRefs})
    >;
typedef $$BabyMovementsTableTableCreateCompanionBuilder =
    BabyMovementsTableCompanion Function({
      required String id,
      required String sessionId,
      required DateTime recordedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$BabyMovementsTableTableUpdateCompanionBuilder =
    BabyMovementsTableCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<DateTime> recordedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$BabyMovementsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $BabyMovementsTableTable,
          BabyMovementsTableData
        > {
  $$BabyMovementsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MovementSessionsTableTable _sessionIdTable(_$AppDatabase db) =>
      db.movementSessionsTable.createAlias(
        'baby_movements_table__session_id__movement_sessions_table__id',
      );

  $$MovementSessionsTableTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$MovementSessionsTableTableTableManager(
      $_db,
      $_db.movementSessionsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BabyMovementsTableTableFilterComposer
    extends Composer<_$AppDatabase, $BabyMovementsTableTable> {
  $$BabyMovementsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MovementSessionsTableTableFilterComposer get sessionId {
    final $$MovementSessionsTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.movementSessionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovementSessionsTableTableFilterComposer(
                $db: $db,
                $table: $db.movementSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$BabyMovementsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $BabyMovementsTableTable> {
  $$BabyMovementsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MovementSessionsTableTableOrderingComposer get sessionId {
    final $$MovementSessionsTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.movementSessionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovementSessionsTableTableOrderingComposer(
                $db: $db,
                $table: $db.movementSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$BabyMovementsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $BabyMovementsTableTable> {
  $$BabyMovementsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$MovementSessionsTableTableAnnotationComposer get sessionId {
    final $$MovementSessionsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.sessionId,
          referencedTable: $db.movementSessionsTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MovementSessionsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.movementSessionsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$BabyMovementsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BabyMovementsTableTable,
          BabyMovementsTableData,
          $$BabyMovementsTableTableFilterComposer,
          $$BabyMovementsTableTableOrderingComposer,
          $$BabyMovementsTableTableAnnotationComposer,
          $$BabyMovementsTableTableCreateCompanionBuilder,
          $$BabyMovementsTableTableUpdateCompanionBuilder,
          (BabyMovementsTableData, $$BabyMovementsTableTableReferences),
          BabyMovementsTableData,
          PrefetchHooks Function({bool sessionId})
        > {
  $$BabyMovementsTableTableTableManager(
    _$AppDatabase db,
    $BabyMovementsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BabyMovementsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BabyMovementsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BabyMovementsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BabyMovementsTableCompanion(
                id: id,
                sessionId: sessionId,
                recordedAt: recordedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required DateTime recordedAt,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BabyMovementsTableCompanion.insert(
                id: id,
                sessionId: sessionId,
                recordedAt: recordedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BabyMovementsTableTable, BabyMovementsTableData>(
                    table,
                  ),
                  $$BabyMovementsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$BabyMovementsTableTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$BabyMovementsTableTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BabyMovementsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BabyMovementsTableTable,
      BabyMovementsTableData,
      $$BabyMovementsTableTableFilterComposer,
      $$BabyMovementsTableTableOrderingComposer,
      $$BabyMovementsTableTableAnnotationComposer,
      $$BabyMovementsTableTableCreateCompanionBuilder,
      $$BabyMovementsTableTableUpdateCompanionBuilder,
      (BabyMovementsTableData, $$BabyMovementsTableTableReferences),
      BabyMovementsTableData,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$PhrRecordsTableTableCreateCompanionBuilder =
    PhrRecordsTableCompanion Function({
      required String id,
      required String title,
      required PhrRecordCategory category,
      required DateTime recordDate,
      Value<String?> description,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PhrRecordsTableTableUpdateCompanionBuilder =
    PhrRecordsTableCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<PhrRecordCategory> category,
      Value<DateTime> recordDate,
      Value<String?> description,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PhrRecordsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PhrRecordsTableTable,
          PhrRecordsTableData
        > {
  $$PhrRecordsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $PhrAttachmentsTableTable,
    List<PhrAttachmentsTableData>
  >
  _phrAttachmentsTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.phrAttachmentsTable,
        aliasName: 'phr_records_table__id__phr_attachments_table__record_id',
      );

  $$PhrAttachmentsTableTableProcessedTableManager get phrAttachmentsTableRefs {
    final manager = $$PhrAttachmentsTableTableTableManager(
      $_db,
      $_db.phrAttachmentsTable,
    ).filter((f) => f.recordId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _phrAttachmentsTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PhrRecordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PhrRecordsTableTable> {
  $$PhrRecordsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PhrRecordCategory, PhrRecordCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get recordDate => $composableBuilder(
    column: $table.recordDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> phrAttachmentsTableRefs(
    Expression<bool> Function($$PhrAttachmentsTableTableFilterComposer f) f,
  ) {
    final $$PhrAttachmentsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.phrAttachmentsTable,
      getReferencedColumn: (t) => t.recordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhrAttachmentsTableTableFilterComposer(
            $db: $db,
            $table: $db.phrAttachmentsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhrRecordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PhrRecordsTableTable> {
  $$PhrRecordsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordDate => $composableBuilder(
    column: $table.recordDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhrRecordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhrRecordsTableTable> {
  $$PhrRecordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PhrRecordCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<DateTime> get recordDate => $composableBuilder(
    column: $table.recordDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> phrAttachmentsTableRefs<T extends Object>(
    Expression<T> Function($$PhrAttachmentsTableTableAnnotationComposer a) f,
  ) {
    final $$PhrAttachmentsTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.phrAttachmentsTable,
          getReferencedColumn: (t) => t.recordId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PhrAttachmentsTableTableAnnotationComposer(
                $db: $db,
                $table: $db.phrAttachmentsTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PhrRecordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhrRecordsTableTable,
          PhrRecordsTableData,
          $$PhrRecordsTableTableFilterComposer,
          $$PhrRecordsTableTableOrderingComposer,
          $$PhrRecordsTableTableAnnotationComposer,
          $$PhrRecordsTableTableCreateCompanionBuilder,
          $$PhrRecordsTableTableUpdateCompanionBuilder,
          (PhrRecordsTableData, $$PhrRecordsTableTableReferences),
          PhrRecordsTableData,
          PrefetchHooks Function({bool phrAttachmentsTableRefs})
        > {
  $$PhrRecordsTableTableTableManager(
    _$AppDatabase db,
    $PhrRecordsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhrRecordsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhrRecordsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhrRecordsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<PhrRecordCategory> category = const Value.absent(),
                Value<DateTime> recordDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhrRecordsTableCompanion(
                id: id,
                title: title,
                category: category,
                recordDate: recordDate,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required PhrRecordCategory category,
                required DateTime recordDate,
                Value<String?> description = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PhrRecordsTableCompanion.insert(
                id: id,
                title: title,
                category: category,
                recordDate: recordDate,
                description: description,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhrRecordsTableTable, PhrRecordsTableData>(
                    table,
                  ),
                  $$PhrRecordsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({phrAttachmentsTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (phrAttachmentsTableRefs) db.phrAttachmentsTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (phrAttachmentsTableRefs)
                    await $_getPrefetchedDataByColumns<
                      PhrRecordsTableData,
                      $PhrRecordsTableTable,
                      PhrAttachmentsTableData,
                      $PhrAttachmentsTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$PhrRecordsTableTableReferences
                          ._phrAttachmentsTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PhrRecordsTableTableReferences(
                            db,
                            table,
                            p0,
                          ).phrAttachmentsTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'record_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PhrRecordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhrRecordsTableTable,
      PhrRecordsTableData,
      $$PhrRecordsTableTableFilterComposer,
      $$PhrRecordsTableTableOrderingComposer,
      $$PhrRecordsTableTableAnnotationComposer,
      $$PhrRecordsTableTableCreateCompanionBuilder,
      $$PhrRecordsTableTableUpdateCompanionBuilder,
      (PhrRecordsTableData, $$PhrRecordsTableTableReferences),
      PhrRecordsTableData,
      PrefetchHooks Function({bool phrAttachmentsTableRefs})
    >;
typedef $$PhrAttachmentsTableTableCreateCompanionBuilder =
    PhrAttachmentsTableCompanion Function({
      required String id,
      required String recordId,
      required String fileName,
      required String localPath,
      required String mimeType,
      required int sizeBytes,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$PhrAttachmentsTableTableUpdateCompanionBuilder =
    PhrAttachmentsTableCompanion Function({
      Value<String> id,
      Value<String> recordId,
      Value<String> fileName,
      Value<String> localPath,
      Value<String> mimeType,
      Value<int> sizeBytes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$PhrAttachmentsTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PhrAttachmentsTableTable,
          PhrAttachmentsTableData
        > {
  $$PhrAttachmentsTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PhrRecordsTableTable _recordIdTable(_$AppDatabase db) => db
      .phrRecordsTable
      .createAlias('phr_attachments_table__record_id__phr_records_table__id');

  $$PhrRecordsTableTableProcessedTableManager get recordId {
    final $_column = $_itemColumn<String>('record_id')!;

    final manager = $$PhrRecordsTableTableTableManager(
      $_db,
      $_db.phrRecordsTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PhrAttachmentsTableTableFilterComposer
    extends Composer<_$AppDatabase, $PhrAttachmentsTableTable> {
  $$PhrAttachmentsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PhrRecordsTableTableFilterComposer get recordId {
    final $$PhrRecordsTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recordId,
      referencedTable: $db.phrRecordsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhrRecordsTableTableFilterComposer(
            $db: $db,
            $table: $db.phrRecordsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhrAttachmentsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PhrAttachmentsTableTable> {
  $$PhrAttachmentsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mimeType => $composableBuilder(
    column: $table.mimeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PhrRecordsTableTableOrderingComposer get recordId {
    final $$PhrRecordsTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recordId,
      referencedTable: $db.phrRecordsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhrRecordsTableTableOrderingComposer(
            $db: $db,
            $table: $db.phrRecordsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhrAttachmentsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhrAttachmentsTableTable> {
  $$PhrAttachmentsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get mimeType =>
      $composableBuilder(column: $table.mimeType, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PhrRecordsTableTableAnnotationComposer get recordId {
    final $$PhrRecordsTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recordId,
      referencedTable: $db.phrRecordsTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhrRecordsTableTableAnnotationComposer(
            $db: $db,
            $table: $db.phrRecordsTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PhrAttachmentsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhrAttachmentsTableTable,
          PhrAttachmentsTableData,
          $$PhrAttachmentsTableTableFilterComposer,
          $$PhrAttachmentsTableTableOrderingComposer,
          $$PhrAttachmentsTableTableAnnotationComposer,
          $$PhrAttachmentsTableTableCreateCompanionBuilder,
          $$PhrAttachmentsTableTableUpdateCompanionBuilder,
          (PhrAttachmentsTableData, $$PhrAttachmentsTableTableReferences),
          PhrAttachmentsTableData,
          PrefetchHooks Function({bool recordId})
        > {
  $$PhrAttachmentsTableTableTableManager(
    _$AppDatabase db,
    $PhrAttachmentsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhrAttachmentsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhrAttachmentsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PhrAttachmentsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> recordId = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String> mimeType = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PhrAttachmentsTableCompanion(
                id: id,
                recordId: recordId,
                fileName: fileName,
                localPath: localPath,
                mimeType: mimeType,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String recordId,
                required String fileName,
                required String localPath,
                required String mimeType,
                required int sizeBytes,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PhrAttachmentsTableCompanion.insert(
                id: id,
                recordId: recordId,
                fileName: fileName,
                localPath: localPath,
                mimeType: mimeType,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PhrAttachmentsTableTable,
                    PhrAttachmentsTableData
                  >(table),
                  $$PhrAttachmentsTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recordId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recordId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recordId,
                        referencedTable: $$PhrAttachmentsTableTableReferences
                            ._recordIdTable(db),
                        referencedColumn: $$PhrAttachmentsTableTableReferences
                            ._recordIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PhrAttachmentsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhrAttachmentsTableTable,
      PhrAttachmentsTableData,
      $$PhrAttachmentsTableTableFilterComposer,
      $$PhrAttachmentsTableTableOrderingComposer,
      $$PhrAttachmentsTableTableAnnotationComposer,
      $$PhrAttachmentsTableTableCreateCompanionBuilder,
      $$PhrAttachmentsTableTableUpdateCompanionBuilder,
      (PhrAttachmentsTableData, $$PhrAttachmentsTableTableReferences),
      PhrAttachmentsTableData,
      PrefetchHooks Function({bool recordId})
    >;
typedef $$SafetyCircleContactsTableTableCreateCompanionBuilder =
    SafetyCircleContactsTableCompanion Function({
      required String id,
      required SafetyCircleSlot slot,
      required String name,
      Value<String?> phoneNumber,
      Value<String?> address,
      Value<String?> town,
      Value<String?> lga,
      Value<bool> isOpen24Hours,
      Value<bool> isHidden,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$SafetyCircleContactsTableTableUpdateCompanionBuilder =
    SafetyCircleContactsTableCompanion Function({
      Value<String> id,
      Value<SafetyCircleSlot> slot,
      Value<String> name,
      Value<String?> phoneNumber,
      Value<String?> address,
      Value<String?> town,
      Value<String?> lga,
      Value<bool> isOpen24Hours,
      Value<bool> isHidden,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$SafetyCircleContactsTableTableFilterComposer
    extends Composer<_$AppDatabase, $SafetyCircleContactsTableTable> {
  $$SafetyCircleContactsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SafetyCircleSlot, SafetyCircleSlot, String>
  get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get town => $composableBuilder(
    column: $table.town,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lga => $composableBuilder(
    column: $table.lga,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isOpen24Hours => $composableBuilder(
    column: $table.isOpen24Hours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SafetyCircleContactsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SafetyCircleContactsTableTable> {
  $$SafetyCircleContactsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get town => $composableBuilder(
    column: $table.town,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lga => $composableBuilder(
    column: $table.lga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isOpen24Hours => $composableBuilder(
    column: $table.isOpen24Hours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isHidden => $composableBuilder(
    column: $table.isHidden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SafetyCircleContactsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SafetyCircleContactsTableTable> {
  $$SafetyCircleContactsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SafetyCircleSlot, String> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get town =>
      $composableBuilder(column: $table.town, builder: (column) => column);

  GeneratedColumn<String> get lga =>
      $composableBuilder(column: $table.lga, builder: (column) => column);

  GeneratedColumn<bool> get isOpen24Hours => $composableBuilder(
    column: $table.isOpen24Hours,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SafetyCircleContactsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SafetyCircleContactsTableTable,
          SafetyCircleContactsTableData,
          $$SafetyCircleContactsTableTableFilterComposer,
          $$SafetyCircleContactsTableTableOrderingComposer,
          $$SafetyCircleContactsTableTableAnnotationComposer,
          $$SafetyCircleContactsTableTableCreateCompanionBuilder,
          $$SafetyCircleContactsTableTableUpdateCompanionBuilder,
          (
            SafetyCircleContactsTableData,
            BaseReferences<
              _$AppDatabase,
              $SafetyCircleContactsTableTable,
              SafetyCircleContactsTableData
            >,
          ),
          SafetyCircleContactsTableData,
          PrefetchHooks Function()
        > {
  $$SafetyCircleContactsTableTableTableManager(
    _$AppDatabase db,
    $SafetyCircleContactsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SafetyCircleContactsTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$SafetyCircleContactsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SafetyCircleContactsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<SafetyCircleSlot> slot = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> town = const Value.absent(),
                Value<String?> lga = const Value.absent(),
                Value<bool> isOpen24Hours = const Value.absent(),
                Value<bool> isHidden = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SafetyCircleContactsTableCompanion(
                id: id,
                slot: slot,
                name: name,
                phoneNumber: phoneNumber,
                address: address,
                town: town,
                lga: lga,
                isOpen24Hours: isOpen24Hours,
                isHidden: isHidden,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required SafetyCircleSlot slot,
                required String name,
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> town = const Value.absent(),
                Value<String?> lga = const Value.absent(),
                Value<bool> isOpen24Hours = const Value.absent(),
                Value<bool> isHidden = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SafetyCircleContactsTableCompanion.insert(
                id: id,
                slot: slot,
                name: name,
                phoneNumber: phoneNumber,
                address: address,
                town: town,
                lga: lga,
                isOpen24Hours: isOpen24Hours,
                isHidden: isHidden,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $SafetyCircleContactsTableTable,
                    SafetyCircleContactsTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SafetyCircleContactsTableTable,
                    SafetyCircleContactsTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SafetyCircleContactsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SafetyCircleContactsTableTable,
      SafetyCircleContactsTableData,
      $$SafetyCircleContactsTableTableFilterComposer,
      $$SafetyCircleContactsTableTableOrderingComposer,
      $$SafetyCircleContactsTableTableAnnotationComposer,
      $$SafetyCircleContactsTableTableCreateCompanionBuilder,
      $$SafetyCircleContactsTableTableUpdateCompanionBuilder,
      (
        SafetyCircleContactsTableData,
        BaseReferences<
          _$AppDatabase,
          $SafetyCircleContactsTableTable,
          SafetyCircleContactsTableData
        >,
      ),
      SafetyCircleContactsTableData,
      PrefetchHooks Function()
    >;
typedef $$PreparationChecklistProgressTableTableCreateCompanionBuilder =
    PreparationChecklistProgressTableCompanion Function({
      required String itemId,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$PreparationChecklistProgressTableTableUpdateCompanionBuilder =
    PreparationChecklistProgressTableCompanion Function({
      Value<String> itemId,
      Value<bool> isCompleted,
      Value<DateTime?> completedAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$PreparationChecklistProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $PreparationChecklistProgressTableTable> {
  $$PreparationChecklistProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PreparationChecklistProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PreparationChecklistProgressTableTable> {
  $$PreparationChecklistProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
    column: $table.itemId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PreparationChecklistProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PreparationChecklistProgressTableTable> {
  $$PreparationChecklistProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PreparationChecklistProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PreparationChecklistProgressTableTable,
          PreparationChecklistProgressTableData,
          $$PreparationChecklistProgressTableTableFilterComposer,
          $$PreparationChecklistProgressTableTableOrderingComposer,
          $$PreparationChecklistProgressTableTableAnnotationComposer,
          $$PreparationChecklistProgressTableTableCreateCompanionBuilder,
          $$PreparationChecklistProgressTableTableUpdateCompanionBuilder,
          (
            PreparationChecklistProgressTableData,
            BaseReferences<
              _$AppDatabase,
              $PreparationChecklistProgressTableTable,
              PreparationChecklistProgressTableData
            >,
          ),
          PreparationChecklistProgressTableData,
          PrefetchHooks Function()
        > {
  $$PreparationChecklistProgressTableTableTableManager(
    _$AppDatabase db,
    $PreparationChecklistProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PreparationChecklistProgressTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PreparationChecklistProgressTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PreparationChecklistProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> itemId = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PreparationChecklistProgressTableCompanion(
                itemId: itemId,
                isCompleted: isCompleted,
                completedAt: completedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String itemId,
                Value<bool> isCompleted = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => PreparationChecklistProgressTableCompanion.insert(
                itemId: itemId,
                isCompleted: isCompleted,
                completedAt: completedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PreparationChecklistProgressTableTable,
                    PreparationChecklistProgressTableData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PreparationChecklistProgressTableTable,
                    PreparationChecklistProgressTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PreparationChecklistProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PreparationChecklistProgressTableTable,
      PreparationChecklistProgressTableData,
      $$PreparationChecklistProgressTableTableFilterComposer,
      $$PreparationChecklistProgressTableTableOrderingComposer,
      $$PreparationChecklistProgressTableTableAnnotationComposer,
      $$PreparationChecklistProgressTableTableCreateCompanionBuilder,
      $$PreparationChecklistProgressTableTableUpdateCompanionBuilder,
      (
        PreparationChecklistProgressTableData,
        BaseReferences<
          _$AppDatabase,
          $PreparationChecklistProgressTableTable,
          PreparationChecklistProgressTableData
        >,
      ),
      PreparationChecklistProgressTableData,
      PrefetchHooks Function()
    >;
typedef $$UserProfilesTableTableCreateCompanionBuilder =
    UserProfilesTableCompanion Function({
      required String userId,
      required String name,
      Value<DateTime?> dateOfBirth,
      Value<String?> country,
      Value<String?> state,
      Value<String?> city,
      Value<String?> avatarUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$UserProfilesTableTableUpdateCompanionBuilder =
    UserProfilesTableCompanion Function({
      Value<String> userId,
      Value<String> name,
      Value<DateTime?> dateOfBirth,
      Value<String?> country,
      Value<String?> state,
      Value<String?> city,
      Value<String?> avatarUrl,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserProfilesTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTableTable> {
  $$UserProfilesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get dateOfBirth =>
      $composableBuilder(
        column: $table.dateOfBirth,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTableTable> {
  $$UserProfilesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirth => $composableBuilder(
    column: $table.dateOfBirth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarUrl => $composableBuilder(
    column: $table.avatarUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTableTable> {
  $$UserProfilesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get dateOfBirth =>
      $composableBuilder(
        column: $table.dateOfBirth,
        builder: (column) => column,
      );

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get avatarUrl =>
      $composableBuilder(column: $table.avatarUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTableTable,
          UserProfilesTableData,
          $$UserProfilesTableTableFilterComposer,
          $$UserProfilesTableTableOrderingComposer,
          $$UserProfilesTableTableAnnotationComposer,
          $$UserProfilesTableTableCreateCompanionBuilder,
          $$UserProfilesTableTableUpdateCompanionBuilder,
          (
            UserProfilesTableData,
            BaseReferences<
              _$AppDatabase,
              $UserProfilesTableTable,
              UserProfilesTableData
            >,
          ),
          UserProfilesTableData,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableTableManager(
    _$AppDatabase db,
    $UserProfilesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> state = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesTableCompanion(
                userId: userId,
                name: name,
                dateOfBirth: dateOfBirth,
                country: country,
                state: state,
                city: city,
                avatarUrl: avatarUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String name,
                Value<DateTime?> dateOfBirth = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> state = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<String?> avatarUrl = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesTableCompanion.insert(
                userId: userId,
                name: name,
                dateOfBirth: dateOfBirth,
                country: country,
                state: state,
                city: city,
                avatarUrl: avatarUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTableTable, UserProfilesTableData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTableTable,
                    UserProfilesTableData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTableTable,
      UserProfilesTableData,
      $$UserProfilesTableTableFilterComposer,
      $$UserProfilesTableTableOrderingComposer,
      $$UserProfilesTableTableAnnotationComposer,
      $$UserProfilesTableTableCreateCompanionBuilder,
      $$UserProfilesTableTableUpdateCompanionBuilder,
      (
        UserProfilesTableData,
        BaseReferences<
          _$AppDatabase,
          $UserProfilesTableTable,
          UserProfilesTableData
        >,
      ),
      UserProfilesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AppSettingsTableTableTableManager get appSettingsTable =>
      $$AppSettingsTableTableTableManager(_db, _db.appSettingsTable);
  $$PregnancyTableTableTableManager get pregnancyTable =>
      $$PregnancyTableTableTableManager(_db, _db.pregnancyTable);
  $$JournalEntriesTableTableTableManager get journalEntriesTable =>
      $$JournalEntriesTableTableTableManager(_db, _db.journalEntriesTable);
  $$MoodEntriesTableTableTableManager get moodEntriesTable =>
      $$MoodEntriesTableTableTableManager(_db, _db.moodEntriesTable);
  $$ExperienceSubmissionsTableTableTableManager
  get experienceSubmissionsTable =>
      $$ExperienceSubmissionsTableTableTableManager(
        _db,
        _db.experienceSubmissionsTable,
      );
  $$SharedExperiencesTableTableTableManager get sharedExperiencesTable =>
      $$SharedExperiencesTableTableTableManager(
        _db,
        _db.sharedExperiencesTable,
      );
  $$CalmSessionsTableTableTableManager get calmSessionsTable =>
      $$CalmSessionsTableTableTableManager(_db, _db.calmSessionsTable);
  $$ContractionSessionsTableTableTableManager get contractionSessionsTable =>
      $$ContractionSessionsTableTableTableManager(
        _db,
        _db.contractionSessionsTable,
      );
  $$ContractionsTableTableTableManager get contractionsTable =>
      $$ContractionsTableTableTableManager(_db, _db.contractionsTable);
  $$MovementSessionsTableTableTableManager get movementSessionsTable =>
      $$MovementSessionsTableTableTableManager(_db, _db.movementSessionsTable);
  $$BabyMovementsTableTableTableManager get babyMovementsTable =>
      $$BabyMovementsTableTableTableManager(_db, _db.babyMovementsTable);
  $$PhrRecordsTableTableTableManager get phrRecordsTable =>
      $$PhrRecordsTableTableTableManager(_db, _db.phrRecordsTable);
  $$PhrAttachmentsTableTableTableManager get phrAttachmentsTable =>
      $$PhrAttachmentsTableTableTableManager(_db, _db.phrAttachmentsTable);
  $$SafetyCircleContactsTableTableTableManager get safetyCircleContactsTable =>
      $$SafetyCircleContactsTableTableTableManager(
        _db,
        _db.safetyCircleContactsTable,
      );
  $$PreparationChecklistProgressTableTableTableManager
  get preparationChecklistProgressTable =>
      $$PreparationChecklistProgressTableTableTableManager(
        _db,
        _db.preparationChecklistProgressTable,
      );
  $$UserProfilesTableTableTableManager get userProfilesTable =>
      $$UserProfilesTableTableTableManager(_db, _db.userProfilesTable);
}
