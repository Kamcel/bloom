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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themeMode,
    onboardingCompleted,
    currentStep,
    partialData,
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
  final bool onboardingCompleted;
  final int currentStep;
  final String? partialData;
  const AppSettingsTableData({
    required this.id,
    required this.themeMode,
    required this.onboardingCompleted,
    required this.currentStep,
    this.partialData,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme_mode'] = Variable<String>(themeMode);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['current_step'] = Variable<int>(currentStep);
    if (!nullToAbsent || partialData != null) {
      map['partial_data'] = Variable<String>(partialData);
    }
    return map;
  }

  AppSettingsTableCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsTableCompanion(
      id: Value(id),
      themeMode: Value(themeMode),
      onboardingCompleted: Value(onboardingCompleted),
      currentStep: Value(currentStep),
      partialData: partialData == null && nullToAbsent
          ? const Value.absent()
          : Value(partialData),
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
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      currentStep: serializer.fromJson<int>(json['currentStep']),
      partialData: serializer.fromJson<String?>(json['partialData']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'themeMode': serializer.toJson<String>(themeMode),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'currentStep': serializer.toJson<int>(currentStep),
      'partialData': serializer.toJson<String?>(partialData),
    };
  }

  AppSettingsTableData copyWith({
    int? id,
    String? themeMode,
    bool? onboardingCompleted,
    int? currentStep,
    Value<String?> partialData = const Value.absent(),
  }) => AppSettingsTableData(
    id: id ?? this.id,
    themeMode: themeMode ?? this.themeMode,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    currentStep: currentStep ?? this.currentStep,
    partialData: partialData.present ? partialData.value : this.partialData,
  );
  AppSettingsTableData copyWithCompanion(AppSettingsTableCompanion data) {
    return AppSettingsTableData(
      id: data.id.present ? data.id.value : this.id,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      currentStep: data.currentStep.present
          ? data.currentStep.value
          : this.currentStep,
      partialData: data.partialData.present
          ? data.partialData.value
          : this.partialData,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableData(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('currentStep: $currentStep, ')
          ..write('partialData: $partialData')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, themeMode, onboardingCompleted, currentStep, partialData);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsTableData &&
          other.id == this.id &&
          other.themeMode == this.themeMode &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.currentStep == this.currentStep &&
          other.partialData == this.partialData);
}

class AppSettingsTableCompanion extends UpdateCompanion<AppSettingsTableData> {
  final Value<int> id;
  final Value<String> themeMode;
  final Value<bool> onboardingCompleted;
  final Value<int> currentStep;
  final Value<String?> partialData;
  const AppSettingsTableCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.currentStep = const Value.absent(),
    this.partialData = const Value.absent(),
  });
  AppSettingsTableCompanion.insert({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.currentStep = const Value.absent(),
    this.partialData = const Value.absent(),
  });
  static Insertable<AppSettingsTableData> custom({
    Expression<int>? id,
    Expression<String>? themeMode,
    Expression<bool>? onboardingCompleted,
    Expression<int>? currentStep,
    Expression<String>? partialData,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themeMode != null) 'theme_mode': themeMode,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (currentStep != null) 'current_step': currentStep,
      if (partialData != null) 'partial_data': partialData,
    });
  }

  AppSettingsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? themeMode,
    Value<bool>? onboardingCompleted,
    Value<int>? currentStep,
    Value<String?>? partialData,
  }) {
    return AppSettingsTableCompanion(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      currentStep: currentStep ?? this.currentStep,
      partialData: partialData ?? this.partialData,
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
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (currentStep.present) {
      map['current_step'] = Variable<int>(currentStep.value);
    }
    if (partialData.present) {
      map['partial_data'] = Variable<String>(partialData.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsTableCompanion(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('currentStep: $currentStep, ')
          ..write('partialData: $partialData')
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
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  late final PregnancyDao pregnancyDao = PregnancyDao(this as AppDatabase);
  late final JournalDao journalDao = JournalDao(this as AppDatabase);
  late final MoodDao moodDao = MoodDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    appSettingsTable,
    pregnancyTable,
    journalEntriesTable,
    moodEntriesTable,
  ];
}

typedef $$AppSettingsTableTableCreateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<bool> onboardingCompleted,
      Value<int> currentStep,
      Value<String?> partialData,
    });
typedef $$AppSettingsTableTableUpdateCompanionBuilder =
    AppSettingsTableCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<bool> onboardingCompleted,
      Value<int> currentStep,
      Value<String?> partialData,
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
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<int> currentStep = const Value.absent(),
                Value<String?> partialData = const Value.absent(),
              }) => AppSettingsTableCompanion(
                id: id,
                themeMode: themeMode,
                onboardingCompleted: onboardingCompleted,
                currentStep: currentStep,
                partialData: partialData,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<int> currentStep = const Value.absent(),
                Value<String?> partialData = const Value.absent(),
              }) => AppSettingsTableCompanion.insert(
                id: id,
                themeMode: themeMode,
                onboardingCompleted: onboardingCompleted,
                currentStep: currentStep,
                partialData: partialData,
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
}
