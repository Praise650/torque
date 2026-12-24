// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, UserRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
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
  @override
  late final GeneratedColumnWithTypeConverter<UnitSystem, String> unitSystem =
      GeneratedColumn<String>(
        'unit_system',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<UnitSystem>($UsersTable.$converterunitSystem);
  static const VerificationMeta _pushEnabledMeta = const VerificationMeta(
    'pushEnabled',
  );
  @override
  late final GeneratedColumn<bool> pushEnabled = GeneratedColumn<bool>(
    'push_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("push_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _leadDistanceMilesMeta = const VerificationMeta(
    'leadDistanceMiles',
  );
  @override
  late final GeneratedColumn<int> leadDistanceMiles = GeneratedColumn<int>(
    'lead_distance_miles',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1000),
  );
  static const VerificationMeta _leadTimeDaysMeta = const VerificationMeta(
    'leadTimeDays',
  );
  @override
  late final GeneratedColumn<int> leadTimeDays = GeneratedColumn<int>(
    'lead_time_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _quietHoursStartMinuteMeta =
      const VerificationMeta('quietHoursStartMinute');
  @override
  late final GeneratedColumn<int> quietHoursStartMinute = GeneratedColumn<int>(
    'quiet_hours_start_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quietHoursEndMinuteMeta =
      const VerificationMeta('quietHoursEndMinute');
  @override
  late final GeneratedColumn<int> quietHoursEndMinute = GeneratedColumn<int>(
    'quiet_hours_end_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recallCheckDaysMeta = const VerificationMeta(
    'recallCheckDays',
  );
  @override
  late final GeneratedColumn<int> recallCheckDays = GeneratedColumn<int>(
    'recall_check_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    email,
    city,
    unitSystem,
    pushEnabled,
    leadDistanceMiles,
    leadTimeDays,
    quietHoursStartMinute,
    quietHoursEndMinute,
    recallCheckDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserRow> instance, {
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
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('push_enabled')) {
      context.handle(
        _pushEnabledMeta,
        pushEnabled.isAcceptableOrUnknown(
          data['push_enabled']!,
          _pushEnabledMeta,
        ),
      );
    }
    if (data.containsKey('lead_distance_miles')) {
      context.handle(
        _leadDistanceMilesMeta,
        leadDistanceMiles.isAcceptableOrUnknown(
          data['lead_distance_miles']!,
          _leadDistanceMilesMeta,
        ),
      );
    }
    if (data.containsKey('lead_time_days')) {
      context.handle(
        _leadTimeDaysMeta,
        leadTimeDays.isAcceptableOrUnknown(
          data['lead_time_days']!,
          _leadTimeDaysMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_start_minute')) {
      context.handle(
        _quietHoursStartMinuteMeta,
        quietHoursStartMinute.isAcceptableOrUnknown(
          data['quiet_hours_start_minute']!,
          _quietHoursStartMinuteMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_end_minute')) {
      context.handle(
        _quietHoursEndMinuteMeta,
        quietHoursEndMinute.isAcceptableOrUnknown(
          data['quiet_hours_end_minute']!,
          _quietHoursEndMinuteMeta,
        ),
      );
    }
    if (data.containsKey('recall_check_days')) {
      context.handle(
        _recallCheckDaysMeta,
        recallCheckDays.isAcceptableOrUnknown(
          data['recall_check_days']!,
          _recallCheckDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      ),
      unitSystem: $UsersTable.$converterunitSystem.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}unit_system'],
        )!,
      ),
      pushEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}push_enabled'],
      )!,
      leadDistanceMiles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lead_distance_miles'],
      )!,
      leadTimeDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lead_time_days'],
      )!,
      quietHoursStartMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_start_minute'],
      ),
      quietHoursEndMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_end_minute'],
      ),
      recallCheckDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}recall_check_days'],
      )!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<UnitSystem, String, String> $converterunitSystem =
      const EnumNameConverter<UnitSystem>(UnitSystem.values);
}

class UserRow extends DataClass implements Insertable<UserRow> {
  final String id;
  final String name;
  final String? email;
  final String? city;
  final UnitSystem unitSystem;
  final bool pushEnabled;
  final int leadDistanceMiles;
  final int leadTimeDays;
  final int? quietHoursStartMinute;
  final int? quietHoursEndMinute;
  final int recallCheckDays;
  const UserRow({
    required this.id,
    required this.name,
    this.email,
    this.city,
    required this.unitSystem,
    required this.pushEnabled,
    required this.leadDistanceMiles,
    required this.leadTimeDays,
    this.quietHoursStartMinute,
    this.quietHoursEndMinute,
    required this.recallCheckDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || city != null) {
      map['city'] = Variable<String>(city);
    }
    {
      map['unit_system'] = Variable<String>(
        $UsersTable.$converterunitSystem.toSql(unitSystem),
      );
    }
    map['push_enabled'] = Variable<bool>(pushEnabled);
    map['lead_distance_miles'] = Variable<int>(leadDistanceMiles);
    map['lead_time_days'] = Variable<int>(leadTimeDays);
    if (!nullToAbsent || quietHoursStartMinute != null) {
      map['quiet_hours_start_minute'] = Variable<int>(quietHoursStartMinute);
    }
    if (!nullToAbsent || quietHoursEndMinute != null) {
      map['quiet_hours_end_minute'] = Variable<int>(quietHoursEndMinute);
    }
    map['recall_check_days'] = Variable<int>(recallCheckDays);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      name: Value(name),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      city: city == null && nullToAbsent ? const Value.absent() : Value(city),
      unitSystem: Value(unitSystem),
      pushEnabled: Value(pushEnabled),
      leadDistanceMiles: Value(leadDistanceMiles),
      leadTimeDays: Value(leadTimeDays),
      quietHoursStartMinute: quietHoursStartMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(quietHoursStartMinute),
      quietHoursEndMinute: quietHoursEndMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(quietHoursEndMinute),
      recallCheckDays: Value(recallCheckDays),
    );
  }

  factory UserRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      email: serializer.fromJson<String?>(json['email']),
      city: serializer.fromJson<String?>(json['city']),
      unitSystem: $UsersTable.$converterunitSystem.fromJson(
        serializer.fromJson<String>(json['unitSystem']),
      ),
      pushEnabled: serializer.fromJson<bool>(json['pushEnabled']),
      leadDistanceMiles: serializer.fromJson<int>(json['leadDistanceMiles']),
      leadTimeDays: serializer.fromJson<int>(json['leadTimeDays']),
      quietHoursStartMinute: serializer.fromJson<int?>(
        json['quietHoursStartMinute'],
      ),
      quietHoursEndMinute: serializer.fromJson<int?>(
        json['quietHoursEndMinute'],
      ),
      recallCheckDays: serializer.fromJson<int>(json['recallCheckDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'email': serializer.toJson<String?>(email),
      'city': serializer.toJson<String?>(city),
      'unitSystem': serializer.toJson<String>(
        $UsersTable.$converterunitSystem.toJson(unitSystem),
      ),
      'pushEnabled': serializer.toJson<bool>(pushEnabled),
      'leadDistanceMiles': serializer.toJson<int>(leadDistanceMiles),
      'leadTimeDays': serializer.toJson<int>(leadTimeDays),
      'quietHoursStartMinute': serializer.toJson<int?>(quietHoursStartMinute),
      'quietHoursEndMinute': serializer.toJson<int?>(quietHoursEndMinute),
      'recallCheckDays': serializer.toJson<int>(recallCheckDays),
    };
  }

  UserRow copyWith({
    String? id,
    String? name,
    Value<String?> email = const Value.absent(),
    Value<String?> city = const Value.absent(),
    UnitSystem? unitSystem,
    bool? pushEnabled,
    int? leadDistanceMiles,
    int? leadTimeDays,
    Value<int?> quietHoursStartMinute = const Value.absent(),
    Value<int?> quietHoursEndMinute = const Value.absent(),
    int? recallCheckDays,
  }) => UserRow(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email.present ? email.value : this.email,
    city: city.present ? city.value : this.city,
    unitSystem: unitSystem ?? this.unitSystem,
    pushEnabled: pushEnabled ?? this.pushEnabled,
    leadDistanceMiles: leadDistanceMiles ?? this.leadDistanceMiles,
    leadTimeDays: leadTimeDays ?? this.leadTimeDays,
    quietHoursStartMinute: quietHoursStartMinute.present
        ? quietHoursStartMinute.value
        : this.quietHoursStartMinute,
    quietHoursEndMinute: quietHoursEndMinute.present
        ? quietHoursEndMinute.value
        : this.quietHoursEndMinute,
    recallCheckDays: recallCheckDays ?? this.recallCheckDays,
  );
  UserRow copyWithCompanion(UsersCompanion data) {
    return UserRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      email: data.email.present ? data.email.value : this.email,
      city: data.city.present ? data.city.value : this.city,
      unitSystem: data.unitSystem.present
          ? data.unitSystem.value
          : this.unitSystem,
      pushEnabled: data.pushEnabled.present
          ? data.pushEnabled.value
          : this.pushEnabled,
      leadDistanceMiles: data.leadDistanceMiles.present
          ? data.leadDistanceMiles.value
          : this.leadDistanceMiles,
      leadTimeDays: data.leadTimeDays.present
          ? data.leadTimeDays.value
          : this.leadTimeDays,
      quietHoursStartMinute: data.quietHoursStartMinute.present
          ? data.quietHoursStartMinute.value
          : this.quietHoursStartMinute,
      quietHoursEndMinute: data.quietHoursEndMinute.present
          ? data.quietHoursEndMinute.value
          : this.quietHoursEndMinute,
      recallCheckDays: data.recallCheckDays.present
          ? data.recallCheckDays.value
          : this.recallCheckDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('city: $city, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('pushEnabled: $pushEnabled, ')
          ..write('leadDistanceMiles: $leadDistanceMiles, ')
          ..write('leadTimeDays: $leadTimeDays, ')
          ..write('quietHoursStartMinute: $quietHoursStartMinute, ')
          ..write('quietHoursEndMinute: $quietHoursEndMinute, ')
          ..write('recallCheckDays: $recallCheckDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    email,
    city,
    unitSystem,
    pushEnabled,
    leadDistanceMiles,
    leadTimeDays,
    quietHoursStartMinute,
    quietHoursEndMinute,
    recallCheckDays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.email == this.email &&
          other.city == this.city &&
          other.unitSystem == this.unitSystem &&
          other.pushEnabled == this.pushEnabled &&
          other.leadDistanceMiles == this.leadDistanceMiles &&
          other.leadTimeDays == this.leadTimeDays &&
          other.quietHoursStartMinute == this.quietHoursStartMinute &&
          other.quietHoursEndMinute == this.quietHoursEndMinute &&
          other.recallCheckDays == this.recallCheckDays);
}

class UsersCompanion extends UpdateCompanion<UserRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> email;
  final Value<String?> city;
  final Value<UnitSystem> unitSystem;
  final Value<bool> pushEnabled;
  final Value<int> leadDistanceMiles;
  final Value<int> leadTimeDays;
  final Value<int?> quietHoursStartMinute;
  final Value<int?> quietHoursEndMinute;
  final Value<int> recallCheckDays;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.email = const Value.absent(),
    this.city = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.pushEnabled = const Value.absent(),
    this.leadDistanceMiles = const Value.absent(),
    this.leadTimeDays = const Value.absent(),
    this.quietHoursStartMinute = const Value.absent(),
    this.quietHoursEndMinute = const Value.absent(),
    this.recallCheckDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String name,
    this.email = const Value.absent(),
    this.city = const Value.absent(),
    required UnitSystem unitSystem,
    this.pushEnabled = const Value.absent(),
    this.leadDistanceMiles = const Value.absent(),
    this.leadTimeDays = const Value.absent(),
    this.quietHoursStartMinute = const Value.absent(),
    this.quietHoursEndMinute = const Value.absent(),
    this.recallCheckDays = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       unitSystem = Value(unitSystem);
  static Insertable<UserRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? email,
    Expression<String>? city,
    Expression<String>? unitSystem,
    Expression<bool>? pushEnabled,
    Expression<int>? leadDistanceMiles,
    Expression<int>? leadTimeDays,
    Expression<int>? quietHoursStartMinute,
    Expression<int>? quietHoursEndMinute,
    Expression<int>? recallCheckDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (city != null) 'city': city,
      if (unitSystem != null) 'unit_system': unitSystem,
      if (pushEnabled != null) 'push_enabled': pushEnabled,
      if (leadDistanceMiles != null) 'lead_distance_miles': leadDistanceMiles,
      if (leadTimeDays != null) 'lead_time_days': leadTimeDays,
      if (quietHoursStartMinute != null)
        'quiet_hours_start_minute': quietHoursStartMinute,
      if (quietHoursEndMinute != null)
        'quiet_hours_end_minute': quietHoursEndMinute,
      if (recallCheckDays != null) 'recall_check_days': recallCheckDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? email,
    Value<String?>? city,
    Value<UnitSystem>? unitSystem,
    Value<bool>? pushEnabled,
    Value<int>? leadDistanceMiles,
    Value<int>? leadTimeDays,
    Value<int?>? quietHoursStartMinute,
    Value<int?>? quietHoursEndMinute,
    Value<int>? recallCheckDays,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      city: city ?? this.city,
      unitSystem: unitSystem ?? this.unitSystem,
      pushEnabled: pushEnabled ?? this.pushEnabled,
      leadDistanceMiles: leadDistanceMiles ?? this.leadDistanceMiles,
      leadTimeDays: leadTimeDays ?? this.leadTimeDays,
      quietHoursStartMinute:
          quietHoursStartMinute ?? this.quietHoursStartMinute,
      quietHoursEndMinute: quietHoursEndMinute ?? this.quietHoursEndMinute,
      recallCheckDays: recallCheckDays ?? this.recallCheckDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (unitSystem.present) {
      map['unit_system'] = Variable<String>(
        $UsersTable.$converterunitSystem.toSql(unitSystem.value),
      );
    }
    if (pushEnabled.present) {
      map['push_enabled'] = Variable<bool>(pushEnabled.value);
    }
    if (leadDistanceMiles.present) {
      map['lead_distance_miles'] = Variable<int>(leadDistanceMiles.value);
    }
    if (leadTimeDays.present) {
      map['lead_time_days'] = Variable<int>(leadTimeDays.value);
    }
    if (quietHoursStartMinute.present) {
      map['quiet_hours_start_minute'] = Variable<int>(
        quietHoursStartMinute.value,
      );
    }
    if (quietHoursEndMinute.present) {
      map['quiet_hours_end_minute'] = Variable<int>(quietHoursEndMinute.value);
    }
    if (recallCheckDays.present) {
      map['recall_check_days'] = Variable<int>(recallCheckDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('email: $email, ')
          ..write('city: $city, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('pushEnabled: $pushEnabled, ')
          ..write('leadDistanceMiles: $leadDistanceMiles, ')
          ..write('leadTimeDays: $leadTimeDays, ')
          ..write('quietHoursStartMinute: $quietHoursStartMinute, ')
          ..write('quietHoursEndMinute: $quietHoursEndMinute, ')
          ..write('recallCheckDays: $recallCheckDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VehiclesTable extends Vehicles
    with TableInfo<$VehiclesTable, VehicleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vinMeta = const VerificationMeta('vin');
  @override
  late final GeneratedColumn<String> vin = GeneratedColumn<String>(
    'vin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _makeMeta = const VerificationMeta('make');
  @override
  late final GeneratedColumn<String> make = GeneratedColumn<String>(
    'make',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trimMeta = const VerificationMeta('trim');
  @override
  late final GeneratedColumn<String> trim = GeneratedColumn<String>(
    'trim',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Powertrain, String> powertrain =
      GeneratedColumn<String>(
        'powertrain',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Powertrain>($VehiclesTable.$converterpowertrain);
  static const VerificationMeta _engineMeta = const VerificationMeta('engine');
  @override
  late final GeneratedColumn<String> engine = GeneratedColumn<String>(
    'engine',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outputMeta = const VerificationMeta('output');
  @override
  late final GeneratedColumn<String> output = GeneratedColumn<String>(
    'output',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transmissionMeta = const VerificationMeta(
    'transmission',
  );
  @override
  late final GeneratedColumn<String> transmission = GeneratedColumn<String>(
    'transmission',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oilSpecMeta = const VerificationMeta(
    'oilSpec',
  );
  @override
  late final GeneratedColumn<String> oilSpec = GeneratedColumn<String>(
    'oil_spec',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _coolantMeta = const VerificationMeta(
    'coolant',
  );
  @override
  late final GeneratedColumn<String> coolant = GeneratedColumn<String>(
    'coolant',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tiresMeta = const VerificationMeta('tires');
  @override
  late final GeneratedColumn<String> tires = GeneratedColumn<String>(
    'tires',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pressureFrontMeta = const VerificationMeta(
    'pressureFront',
  );
  @override
  late final GeneratedColumn<int> pressureFront = GeneratedColumn<int>(
    'pressure_front',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pressureRearMeta = const VerificationMeta(
    'pressureRear',
  );
  @override
  late final GeneratedColumn<int> pressureRear = GeneratedColumn<int>(
    'pressure_rear',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odometerMilesMeta = const VerificationMeta(
    'odometerMiles',
  );
  @override
  late final GeneratedColumn<int> odometerMiles = GeneratedColumn<int>(
    'odometer_miles',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OdometerSource, String>
  odometerSource = GeneratedColumn<String>(
    'odometer_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<OdometerSource>($VehiclesTable.$converterodometerSource);
  static const VerificationMeta _lastSyncMeta = const VerificationMeta(
    'lastSync',
  );
  @override
  late final GeneratedColumn<DateTime> lastSync = GeneratedColumn<DateTime>(
    'last_sync',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plateMeta = const VerificationMeta('plate');
  @override
  late final GeneratedColumn<String> plate = GeneratedColumn<String>(
    'plate',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vin,
    year,
    make,
    model,
    trim,
    powertrain,
    engine,
    output,
    transmission,
    oilSpec,
    coolant,
    tires,
    pressureFront,
    pressureRear,
    odometerMiles,
    odometerSource,
    lastSync,
    plate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<VehicleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vin')) {
      context.handle(
        _vinMeta,
        vin.isAcceptableOrUnknown(data['vin']!, _vinMeta),
      );
    } else if (isInserting) {
      context.missing(_vinMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('make')) {
      context.handle(
        _makeMeta,
        make.isAcceptableOrUnknown(data['make']!, _makeMeta),
      );
    } else if (isInserting) {
      context.missing(_makeMeta);
    }
    if (data.containsKey('model')) {
      context.handle(
        _modelMeta,
        model.isAcceptableOrUnknown(data['model']!, _modelMeta),
      );
    } else if (isInserting) {
      context.missing(_modelMeta);
    }
    if (data.containsKey('trim')) {
      context.handle(
        _trimMeta,
        trim.isAcceptableOrUnknown(data['trim']!, _trimMeta),
      );
    }
    if (data.containsKey('engine')) {
      context.handle(
        _engineMeta,
        engine.isAcceptableOrUnknown(data['engine']!, _engineMeta),
      );
    }
    if (data.containsKey('output')) {
      context.handle(
        _outputMeta,
        output.isAcceptableOrUnknown(data['output']!, _outputMeta),
      );
    }
    if (data.containsKey('transmission')) {
      context.handle(
        _transmissionMeta,
        transmission.isAcceptableOrUnknown(
          data['transmission']!,
          _transmissionMeta,
        ),
      );
    }
    if (data.containsKey('oil_spec')) {
      context.handle(
        _oilSpecMeta,
        oilSpec.isAcceptableOrUnknown(data['oil_spec']!, _oilSpecMeta),
      );
    }
    if (data.containsKey('coolant')) {
      context.handle(
        _coolantMeta,
        coolant.isAcceptableOrUnknown(data['coolant']!, _coolantMeta),
      );
    }
    if (data.containsKey('tires')) {
      context.handle(
        _tiresMeta,
        tires.isAcceptableOrUnknown(data['tires']!, _tiresMeta),
      );
    }
    if (data.containsKey('pressure_front')) {
      context.handle(
        _pressureFrontMeta,
        pressureFront.isAcceptableOrUnknown(
          data['pressure_front']!,
          _pressureFrontMeta,
        ),
      );
    }
    if (data.containsKey('pressure_rear')) {
      context.handle(
        _pressureRearMeta,
        pressureRear.isAcceptableOrUnknown(
          data['pressure_rear']!,
          _pressureRearMeta,
        ),
      );
    }
    if (data.containsKey('odometer_miles')) {
      context.handle(
        _odometerMilesMeta,
        odometerMiles.isAcceptableOrUnknown(
          data['odometer_miles']!,
          _odometerMilesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_odometerMilesMeta);
    }
    if (data.containsKey('last_sync')) {
      context.handle(
        _lastSyncMeta,
        lastSync.isAcceptableOrUnknown(data['last_sync']!, _lastSyncMeta),
      );
    }
    if (data.containsKey('plate')) {
      context.handle(
        _plateMeta,
        plate.isAcceptableOrUnknown(data['plate']!, _plateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VehicleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VehicleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vin'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      make: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}make'],
      )!,
      model: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model'],
      )!,
      trim: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trim'],
      ),
      powertrain: $VehiclesTable.$converterpowertrain.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}powertrain'],
        )!,
      ),
      engine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine'],
      ),
      output: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}output'],
      ),
      transmission: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transmission'],
      ),
      oilSpec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oil_spec'],
      ),
      coolant: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coolant'],
      ),
      tires: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tires'],
      ),
      pressureFront: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pressure_front'],
      ),
      pressureRear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pressure_rear'],
      ),
      odometerMiles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}odometer_miles'],
      )!,
      odometerSource: $VehiclesTable.$converterodometerSource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}odometer_source'],
        )!,
      ),
      lastSync: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_sync'],
      ),
      plate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plate'],
      ),
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Powertrain, String, String> $converterpowertrain =
      const EnumNameConverter<Powertrain>(Powertrain.values);
  static JsonTypeConverter2<OdometerSource, String, String>
  $converterodometerSource = const EnumNameConverter<OdometerSource>(
    OdometerSource.values,
  );
}

class VehicleRow extends DataClass implements Insertable<VehicleRow> {
  final String id;
  final String vin;
  final int year;
  final String make;
  final String model;
  final String? trim;
  final Powertrain powertrain;
  final String? engine;
  final String? output;
  final String? transmission;
  final String? oilSpec;
  final String? coolant;
  final String? tires;
  final int? pressureFront;
  final int? pressureRear;
  final int odometerMiles;
  final OdometerSource odometerSource;
  final DateTime? lastSync;
  final String? plate;
  const VehicleRow({
    required this.id,
    required this.vin,
    required this.year,
    required this.make,
    required this.model,
    this.trim,
    required this.powertrain,
    this.engine,
    this.output,
    this.transmission,
    this.oilSpec,
    this.coolant,
    this.tires,
    this.pressureFront,
    this.pressureRear,
    required this.odometerMiles,
    required this.odometerSource,
    this.lastSync,
    this.plate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vin'] = Variable<String>(vin);
    map['year'] = Variable<int>(year);
    map['make'] = Variable<String>(make);
    map['model'] = Variable<String>(model);
    if (!nullToAbsent || trim != null) {
      map['trim'] = Variable<String>(trim);
    }
    {
      map['powertrain'] = Variable<String>(
        $VehiclesTable.$converterpowertrain.toSql(powertrain),
      );
    }
    if (!nullToAbsent || engine != null) {
      map['engine'] = Variable<String>(engine);
    }
    if (!nullToAbsent || output != null) {
      map['output'] = Variable<String>(output);
    }
    if (!nullToAbsent || transmission != null) {
      map['transmission'] = Variable<String>(transmission);
    }
    if (!nullToAbsent || oilSpec != null) {
      map['oil_spec'] = Variable<String>(oilSpec);
    }
    if (!nullToAbsent || coolant != null) {
      map['coolant'] = Variable<String>(coolant);
    }
    if (!nullToAbsent || tires != null) {
      map['tires'] = Variable<String>(tires);
    }
    if (!nullToAbsent || pressureFront != null) {
      map['pressure_front'] = Variable<int>(pressureFront);
    }
    if (!nullToAbsent || pressureRear != null) {
      map['pressure_rear'] = Variable<int>(pressureRear);
    }
    map['odometer_miles'] = Variable<int>(odometerMiles);
    {
      map['odometer_source'] = Variable<String>(
        $VehiclesTable.$converterodometerSource.toSql(odometerSource),
      );
    }
    if (!nullToAbsent || lastSync != null) {
      map['last_sync'] = Variable<DateTime>(lastSync);
    }
    if (!nullToAbsent || plate != null) {
      map['plate'] = Variable<String>(plate);
    }
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      vin: Value(vin),
      year: Value(year),
      make: Value(make),
      model: Value(model),
      trim: trim == null && nullToAbsent ? const Value.absent() : Value(trim),
      powertrain: Value(powertrain),
      engine: engine == null && nullToAbsent
          ? const Value.absent()
          : Value(engine),
      output: output == null && nullToAbsent
          ? const Value.absent()
          : Value(output),
      transmission: transmission == null && nullToAbsent
          ? const Value.absent()
          : Value(transmission),
      oilSpec: oilSpec == null && nullToAbsent
          ? const Value.absent()
          : Value(oilSpec),
      coolant: coolant == null && nullToAbsent
          ? const Value.absent()
          : Value(coolant),
      tires: tires == null && nullToAbsent
          ? const Value.absent()
          : Value(tires),
      pressureFront: pressureFront == null && nullToAbsent
          ? const Value.absent()
          : Value(pressureFront),
      pressureRear: pressureRear == null && nullToAbsent
          ? const Value.absent()
          : Value(pressureRear),
      odometerMiles: Value(odometerMiles),
      odometerSource: Value(odometerSource),
      lastSync: lastSync == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSync),
      plate: plate == null && nullToAbsent
          ? const Value.absent()
          : Value(plate),
    );
  }

  factory VehicleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VehicleRow(
      id: serializer.fromJson<String>(json['id']),
      vin: serializer.fromJson<String>(json['vin']),
      year: serializer.fromJson<int>(json['year']),
      make: serializer.fromJson<String>(json['make']),
      model: serializer.fromJson<String>(json['model']),
      trim: serializer.fromJson<String?>(json['trim']),
      powertrain: $VehiclesTable.$converterpowertrain.fromJson(
        serializer.fromJson<String>(json['powertrain']),
      ),
      engine: serializer.fromJson<String?>(json['engine']),
      output: serializer.fromJson<String?>(json['output']),
      transmission: serializer.fromJson<String?>(json['transmission']),
      oilSpec: serializer.fromJson<String?>(json['oilSpec']),
      coolant: serializer.fromJson<String?>(json['coolant']),
      tires: serializer.fromJson<String?>(json['tires']),
      pressureFront: serializer.fromJson<int?>(json['pressureFront']),
      pressureRear: serializer.fromJson<int?>(json['pressureRear']),
      odometerMiles: serializer.fromJson<int>(json['odometerMiles']),
      odometerSource: $VehiclesTable.$converterodometerSource.fromJson(
        serializer.fromJson<String>(json['odometerSource']),
      ),
      lastSync: serializer.fromJson<DateTime?>(json['lastSync']),
      plate: serializer.fromJson<String?>(json['plate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vin': serializer.toJson<String>(vin),
      'year': serializer.toJson<int>(year),
      'make': serializer.toJson<String>(make),
      'model': serializer.toJson<String>(model),
      'trim': serializer.toJson<String?>(trim),
      'powertrain': serializer.toJson<String>(
        $VehiclesTable.$converterpowertrain.toJson(powertrain),
      ),
      'engine': serializer.toJson<String?>(engine),
      'output': serializer.toJson<String?>(output),
      'transmission': serializer.toJson<String?>(transmission),
      'oilSpec': serializer.toJson<String?>(oilSpec),
      'coolant': serializer.toJson<String?>(coolant),
      'tires': serializer.toJson<String?>(tires),
      'pressureFront': serializer.toJson<int?>(pressureFront),
      'pressureRear': serializer.toJson<int?>(pressureRear),
      'odometerMiles': serializer.toJson<int>(odometerMiles),
      'odometerSource': serializer.toJson<String>(
        $VehiclesTable.$converterodometerSource.toJson(odometerSource),
      ),
      'lastSync': serializer.toJson<DateTime?>(lastSync),
      'plate': serializer.toJson<String?>(plate),
    };
  }

  VehicleRow copyWith({
    String? id,
    String? vin,
    int? year,
    String? make,
    String? model,
    Value<String?> trim = const Value.absent(),
    Powertrain? powertrain,
    Value<String?> engine = const Value.absent(),
    Value<String?> output = const Value.absent(),
    Value<String?> transmission = const Value.absent(),
    Value<String?> oilSpec = const Value.absent(),
    Value<String?> coolant = const Value.absent(),
    Value<String?> tires = const Value.absent(),
    Value<int?> pressureFront = const Value.absent(),
    Value<int?> pressureRear = const Value.absent(),
    int? odometerMiles,
    OdometerSource? odometerSource,
    Value<DateTime?> lastSync = const Value.absent(),
    Value<String?> plate = const Value.absent(),
  }) => VehicleRow(
    id: id ?? this.id,
    vin: vin ?? this.vin,
    year: year ?? this.year,
    make: make ?? this.make,
    model: model ?? this.model,
    trim: trim.present ? trim.value : this.trim,
    powertrain: powertrain ?? this.powertrain,
    engine: engine.present ? engine.value : this.engine,
    output: output.present ? output.value : this.output,
    transmission: transmission.present ? transmission.value : this.transmission,
    oilSpec: oilSpec.present ? oilSpec.value : this.oilSpec,
    coolant: coolant.present ? coolant.value : this.coolant,
    tires: tires.present ? tires.value : this.tires,
    pressureFront: pressureFront.present
        ? pressureFront.value
        : this.pressureFront,
    pressureRear: pressureRear.present ? pressureRear.value : this.pressureRear,
    odometerMiles: odometerMiles ?? this.odometerMiles,
    odometerSource: odometerSource ?? this.odometerSource,
    lastSync: lastSync.present ? lastSync.value : this.lastSync,
    plate: plate.present ? plate.value : this.plate,
  );
  VehicleRow copyWithCompanion(VehiclesCompanion data) {
    return VehicleRow(
      id: data.id.present ? data.id.value : this.id,
      vin: data.vin.present ? data.vin.value : this.vin,
      year: data.year.present ? data.year.value : this.year,
      make: data.make.present ? data.make.value : this.make,
      model: data.model.present ? data.model.value : this.model,
      trim: data.trim.present ? data.trim.value : this.trim,
      powertrain: data.powertrain.present
          ? data.powertrain.value
          : this.powertrain,
      engine: data.engine.present ? data.engine.value : this.engine,
      output: data.output.present ? data.output.value : this.output,
      transmission: data.transmission.present
          ? data.transmission.value
          : this.transmission,
      oilSpec: data.oilSpec.present ? data.oilSpec.value : this.oilSpec,
      coolant: data.coolant.present ? data.coolant.value : this.coolant,
      tires: data.tires.present ? data.tires.value : this.tires,
      pressureFront: data.pressureFront.present
          ? data.pressureFront.value
          : this.pressureFront,
      pressureRear: data.pressureRear.present
          ? data.pressureRear.value
          : this.pressureRear,
      odometerMiles: data.odometerMiles.present
          ? data.odometerMiles.value
          : this.odometerMiles,
      odometerSource: data.odometerSource.present
          ? data.odometerSource.value
          : this.odometerSource,
      lastSync: data.lastSync.present ? data.lastSync.value : this.lastSync,
      plate: data.plate.present ? data.plate.value : this.plate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VehicleRow(')
          ..write('id: $id, ')
          ..write('vin: $vin, ')
          ..write('year: $year, ')
          ..write('make: $make, ')
          ..write('model: $model, ')
          ..write('trim: $trim, ')
          ..write('powertrain: $powertrain, ')
          ..write('engine: $engine, ')
          ..write('output: $output, ')
          ..write('transmission: $transmission, ')
          ..write('oilSpec: $oilSpec, ')
          ..write('coolant: $coolant, ')
          ..write('tires: $tires, ')
          ..write('pressureFront: $pressureFront, ')
          ..write('pressureRear: $pressureRear, ')
          ..write('odometerMiles: $odometerMiles, ')
          ..write('odometerSource: $odometerSource, ')
          ..write('lastSync: $lastSync, ')
          ..write('plate: $plate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vin,
    year,
    make,
    model,
    trim,
    powertrain,
    engine,
    output,
    transmission,
    oilSpec,
    coolant,
    tires,
    pressureFront,
    pressureRear,
    odometerMiles,
    odometerSource,
    lastSync,
    plate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VehicleRow &&
          other.id == this.id &&
          other.vin == this.vin &&
          other.year == this.year &&
          other.make == this.make &&
          other.model == this.model &&
          other.trim == this.trim &&
          other.powertrain == this.powertrain &&
          other.engine == this.engine &&
          other.output == this.output &&
          other.transmission == this.transmission &&
          other.oilSpec == this.oilSpec &&
          other.coolant == this.coolant &&
          other.tires == this.tires &&
          other.pressureFront == this.pressureFront &&
          other.pressureRear == this.pressureRear &&
          other.odometerMiles == this.odometerMiles &&
          other.odometerSource == this.odometerSource &&
          other.lastSync == this.lastSync &&
          other.plate == this.plate);
}

class VehiclesCompanion extends UpdateCompanion<VehicleRow> {
  final Value<String> id;
  final Value<String> vin;
  final Value<int> year;
  final Value<String> make;
  final Value<String> model;
  final Value<String?> trim;
  final Value<Powertrain> powertrain;
  final Value<String?> engine;
  final Value<String?> output;
  final Value<String?> transmission;
  final Value<String?> oilSpec;
  final Value<String?> coolant;
  final Value<String?> tires;
  final Value<int?> pressureFront;
  final Value<int?> pressureRear;
  final Value<int> odometerMiles;
  final Value<OdometerSource> odometerSource;
  final Value<DateTime?> lastSync;
  final Value<String?> plate;
  final Value<int> rowid;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.vin = const Value.absent(),
    this.year = const Value.absent(),
    this.make = const Value.absent(),
    this.model = const Value.absent(),
    this.trim = const Value.absent(),
    this.powertrain = const Value.absent(),
    this.engine = const Value.absent(),
    this.output = const Value.absent(),
    this.transmission = const Value.absent(),
    this.oilSpec = const Value.absent(),
    this.coolant = const Value.absent(),
    this.tires = const Value.absent(),
    this.pressureFront = const Value.absent(),
    this.pressureRear = const Value.absent(),
    this.odometerMiles = const Value.absent(),
    this.odometerSource = const Value.absent(),
    this.lastSync = const Value.absent(),
    this.plate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VehiclesCompanion.insert({
    required String id,
    required String vin,
    required int year,
    required String make,
    required String model,
    this.trim = const Value.absent(),
    required Powertrain powertrain,
    this.engine = const Value.absent(),
    this.output = const Value.absent(),
    this.transmission = const Value.absent(),
    this.oilSpec = const Value.absent(),
    this.coolant = const Value.absent(),
    this.tires = const Value.absent(),
    this.pressureFront = const Value.absent(),
    this.pressureRear = const Value.absent(),
    required int odometerMiles,
    required OdometerSource odometerSource,
    this.lastSync = const Value.absent(),
    this.plate = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vin = Value(vin),
       year = Value(year),
       make = Value(make),
       model = Value(model),
       powertrain = Value(powertrain),
       odometerMiles = Value(odometerMiles),
       odometerSource = Value(odometerSource);
  static Insertable<VehicleRow> custom({
    Expression<String>? id,
    Expression<String>? vin,
    Expression<int>? year,
    Expression<String>? make,
    Expression<String>? model,
    Expression<String>? trim,
    Expression<String>? powertrain,
    Expression<String>? engine,
    Expression<String>? output,
    Expression<String>? transmission,
    Expression<String>? oilSpec,
    Expression<String>? coolant,
    Expression<String>? tires,
    Expression<int>? pressureFront,
    Expression<int>? pressureRear,
    Expression<int>? odometerMiles,
    Expression<String>? odometerSource,
    Expression<DateTime>? lastSync,
    Expression<String>? plate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vin != null) 'vin': vin,
      if (year != null) 'year': year,
      if (make != null) 'make': make,
      if (model != null) 'model': model,
      if (trim != null) 'trim': trim,
      if (powertrain != null) 'powertrain': powertrain,
      if (engine != null) 'engine': engine,
      if (output != null) 'output': output,
      if (transmission != null) 'transmission': transmission,
      if (oilSpec != null) 'oil_spec': oilSpec,
      if (coolant != null) 'coolant': coolant,
      if (tires != null) 'tires': tires,
      if (pressureFront != null) 'pressure_front': pressureFront,
      if (pressureRear != null) 'pressure_rear': pressureRear,
      if (odometerMiles != null) 'odometer_miles': odometerMiles,
      if (odometerSource != null) 'odometer_source': odometerSource,
      if (lastSync != null) 'last_sync': lastSync,
      if (plate != null) 'plate': plate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VehiclesCompanion copyWith({
    Value<String>? id,
    Value<String>? vin,
    Value<int>? year,
    Value<String>? make,
    Value<String>? model,
    Value<String?>? trim,
    Value<Powertrain>? powertrain,
    Value<String?>? engine,
    Value<String?>? output,
    Value<String?>? transmission,
    Value<String?>? oilSpec,
    Value<String?>? coolant,
    Value<String?>? tires,
    Value<int?>? pressureFront,
    Value<int?>? pressureRear,
    Value<int>? odometerMiles,
    Value<OdometerSource>? odometerSource,
    Value<DateTime?>? lastSync,
    Value<String?>? plate,
    Value<int>? rowid,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      vin: vin ?? this.vin,
      year: year ?? this.year,
      make: make ?? this.make,
      model: model ?? this.model,
      trim: trim ?? this.trim,
      powertrain: powertrain ?? this.powertrain,
      engine: engine ?? this.engine,
      output: output ?? this.output,
      transmission: transmission ?? this.transmission,
      oilSpec: oilSpec ?? this.oilSpec,
      coolant: coolant ?? this.coolant,
      tires: tires ?? this.tires,
      pressureFront: pressureFront ?? this.pressureFront,
      pressureRear: pressureRear ?? this.pressureRear,
      odometerMiles: odometerMiles ?? this.odometerMiles,
      odometerSource: odometerSource ?? this.odometerSource,
      lastSync: lastSync ?? this.lastSync,
      plate: plate ?? this.plate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vin.present) {
      map['vin'] = Variable<String>(vin.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (make.present) {
      map['make'] = Variable<String>(make.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (trim.present) {
      map['trim'] = Variable<String>(trim.value);
    }
    if (powertrain.present) {
      map['powertrain'] = Variable<String>(
        $VehiclesTable.$converterpowertrain.toSql(powertrain.value),
      );
    }
    if (engine.present) {
      map['engine'] = Variable<String>(engine.value);
    }
    if (output.present) {
      map['output'] = Variable<String>(output.value);
    }
    if (transmission.present) {
      map['transmission'] = Variable<String>(transmission.value);
    }
    if (oilSpec.present) {
      map['oil_spec'] = Variable<String>(oilSpec.value);
    }
    if (coolant.present) {
      map['coolant'] = Variable<String>(coolant.value);
    }
    if (tires.present) {
      map['tires'] = Variable<String>(tires.value);
    }
    if (pressureFront.present) {
      map['pressure_front'] = Variable<int>(pressureFront.value);
    }
    if (pressureRear.present) {
      map['pressure_rear'] = Variable<int>(pressureRear.value);
    }
    if (odometerMiles.present) {
      map['odometer_miles'] = Variable<int>(odometerMiles.value);
    }
    if (odometerSource.present) {
      map['odometer_source'] = Variable<String>(
        $VehiclesTable.$converterodometerSource.toSql(odometerSource.value),
      );
    }
    if (lastSync.present) {
      map['last_sync'] = Variable<DateTime>(lastSync.value);
    }
    if (plate.present) {
      map['plate'] = Variable<String>(plate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('vin: $vin, ')
          ..write('year: $year, ')
          ..write('make: $make, ')
          ..write('model: $model, ')
          ..write('trim: $trim, ')
          ..write('powertrain: $powertrain, ')
          ..write('engine: $engine, ')
          ..write('output: $output, ')
          ..write('transmission: $transmission, ')
          ..write('oilSpec: $oilSpec, ')
          ..write('coolant: $coolant, ')
          ..write('tires: $tires, ')
          ..write('pressureFront: $pressureFront, ')
          ..write('pressureRear: $pressureRear, ')
          ..write('odometerMiles: $odometerMiles, ')
          ..write('odometerSource: $odometerSource, ')
          ..write('lastSync: $lastSync, ')
          ..write('plate: $plate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OdometerReadingsTable extends OdometerReadings
    with TableInfo<$OdometerReadingsTable, OdometerReadingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OdometerReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _rowIdMeta = const VerificationMeta('rowId');
  @override
  late final GeneratedColumn<int> rowId = GeneratedColumn<int>(
    'row_id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milesMeta = const VerificationMeta('miles');
  @override
  late final GeneratedColumn<int> miles = GeneratedColumn<int>(
    'miles',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [rowId, vehicleId, date, miles];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'odometer_readings';
  @override
  VerificationContext validateIntegrity(
    Insertable<OdometerReadingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('row_id')) {
      context.handle(
        _rowIdMeta,
        rowId.isAcceptableOrUnknown(data['row_id']!, _rowIdMeta),
      );
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('miles')) {
      context.handle(
        _milesMeta,
        miles.isAcceptableOrUnknown(data['miles']!, _milesMeta),
      );
    } else if (isInserting) {
      context.missing(_milesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {rowId};
  @override
  OdometerReadingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OdometerReadingRow(
      rowId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}row_id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      miles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}miles'],
      )!,
    );
  }

  @override
  $OdometerReadingsTable createAlias(String alias) {
    return $OdometerReadingsTable(attachedDatabase, alias);
  }
}

class OdometerReadingRow extends DataClass
    implements Insertable<OdometerReadingRow> {
  final int rowId;
  final String vehicleId;
  final DateTime date;
  final int miles;
  const OdometerReadingRow({
    required this.rowId,
    required this.vehicleId,
    required this.date,
    required this.miles,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['row_id'] = Variable<int>(rowId);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['date'] = Variable<DateTime>(date);
    map['miles'] = Variable<int>(miles);
    return map;
  }

  OdometerReadingsCompanion toCompanion(bool nullToAbsent) {
    return OdometerReadingsCompanion(
      rowId: Value(rowId),
      vehicleId: Value(vehicleId),
      date: Value(date),
      miles: Value(miles),
    );
  }

  factory OdometerReadingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OdometerReadingRow(
      rowId: serializer.fromJson<int>(json['rowId']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      date: serializer.fromJson<DateTime>(json['date']),
      miles: serializer.fromJson<int>(json['miles']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'rowId': serializer.toJson<int>(rowId),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'date': serializer.toJson<DateTime>(date),
      'miles': serializer.toJson<int>(miles),
    };
  }

  OdometerReadingRow copyWith({
    int? rowId,
    String? vehicleId,
    DateTime? date,
    int? miles,
  }) => OdometerReadingRow(
    rowId: rowId ?? this.rowId,
    vehicleId: vehicleId ?? this.vehicleId,
    date: date ?? this.date,
    miles: miles ?? this.miles,
  );
  OdometerReadingRow copyWithCompanion(OdometerReadingsCompanion data) {
    return OdometerReadingRow(
      rowId: data.rowId.present ? data.rowId.value : this.rowId,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      date: data.date.present ? data.date.value : this.date,
      miles: data.miles.present ? data.miles.value : this.miles,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OdometerReadingRow(')
          ..write('rowId: $rowId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('date: $date, ')
          ..write('miles: $miles')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(rowId, vehicleId, date, miles);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OdometerReadingRow &&
          other.rowId == this.rowId &&
          other.vehicleId == this.vehicleId &&
          other.date == this.date &&
          other.miles == this.miles);
}

class OdometerReadingsCompanion extends UpdateCompanion<OdometerReadingRow> {
  final Value<int> rowId;
  final Value<String> vehicleId;
  final Value<DateTime> date;
  final Value<int> miles;
  const OdometerReadingsCompanion({
    this.rowId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.date = const Value.absent(),
    this.miles = const Value.absent(),
  });
  OdometerReadingsCompanion.insert({
    this.rowId = const Value.absent(),
    required String vehicleId,
    required DateTime date,
    required int miles,
  }) : vehicleId = Value(vehicleId),
       date = Value(date),
       miles = Value(miles);
  static Insertable<OdometerReadingRow> custom({
    Expression<int>? rowId,
    Expression<String>? vehicleId,
    Expression<DateTime>? date,
    Expression<int>? miles,
  }) {
    return RawValuesInsertable({
      if (rowId != null) 'row_id': rowId,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (date != null) 'date': date,
      if (miles != null) 'miles': miles,
    });
  }

  OdometerReadingsCompanion copyWith({
    Value<int>? rowId,
    Value<String>? vehicleId,
    Value<DateTime>? date,
    Value<int>? miles,
  }) {
    return OdometerReadingsCompanion(
      rowId: rowId ?? this.rowId,
      vehicleId: vehicleId ?? this.vehicleId,
      date: date ?? this.date,
      miles: miles ?? this.miles,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (rowId.present) {
      map['row_id'] = Variable<int>(rowId.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (miles.present) {
      map['miles'] = Variable<int>(miles.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OdometerReadingsCompanion(')
          ..write('rowId: $rowId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('date: $date, ')
          ..write('miles: $miles')
          ..write(')'))
        .toString();
  }
}

class $ModsTable extends Mods with TableInfo<$ModsTable, ModRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _installedOnMeta = const VerificationMeta(
    'installedOn',
  );
  @override
  late final GeneratedColumn<DateTime> installedOn = GeneratedColumn<DateTime>(
    'installed_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installedAtMileageMeta =
      const VerificationMeta('installedAtMileage');
  @override
  late final GeneratedColumn<int> installedAtMileage = GeneratedColumn<int>(
    'installed_at_mileage',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    name,
    installedOn,
    installedAtMileage,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mods';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('installed_on')) {
      context.handle(
        _installedOnMeta,
        installedOn.isAcceptableOrUnknown(
          data['installed_on']!,
          _installedOnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installedOnMeta);
    }
    if (data.containsKey('installed_at_mileage')) {
      context.handle(
        _installedAtMileageMeta,
        installedAtMileage.isAcceptableOrUnknown(
          data['installed_at_mileage']!,
          _installedAtMileageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ModRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      installedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}installed_on'],
      )!,
      installedAtMileage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installed_at_mileage'],
      ),
    );
  }

  @override
  $ModsTable createAlias(String alias) {
    return $ModsTable(attachedDatabase, alias);
  }
}

class ModRow extends DataClass implements Insertable<ModRow> {
  final String id;
  final String vehicleId;
  final String name;
  final DateTime installedOn;
  final int? installedAtMileage;
  const ModRow({
    required this.id,
    required this.vehicleId,
    required this.name,
    required this.installedOn,
    this.installedAtMileage,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['name'] = Variable<String>(name);
    map['installed_on'] = Variable<DateTime>(installedOn);
    if (!nullToAbsent || installedAtMileage != null) {
      map['installed_at_mileage'] = Variable<int>(installedAtMileage);
    }
    return map;
  }

  ModsCompanion toCompanion(bool nullToAbsent) {
    return ModsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      name: Value(name),
      installedOn: Value(installedOn),
      installedAtMileage: installedAtMileage == null && nullToAbsent
          ? const Value.absent()
          : Value(installedAtMileage),
    );
  }

  factory ModRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      name: serializer.fromJson<String>(json['name']),
      installedOn: serializer.fromJson<DateTime>(json['installedOn']),
      installedAtMileage: serializer.fromJson<int?>(json['installedAtMileage']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'name': serializer.toJson<String>(name),
      'installedOn': serializer.toJson<DateTime>(installedOn),
      'installedAtMileage': serializer.toJson<int?>(installedAtMileage),
    };
  }

  ModRow copyWith({
    String? id,
    String? vehicleId,
    String? name,
    DateTime? installedOn,
    Value<int?> installedAtMileage = const Value.absent(),
  }) => ModRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    name: name ?? this.name,
    installedOn: installedOn ?? this.installedOn,
    installedAtMileage: installedAtMileage.present
        ? installedAtMileage.value
        : this.installedAtMileage,
  );
  ModRow copyWithCompanion(ModsCompanion data) {
    return ModRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      name: data.name.present ? data.name.value : this.name,
      installedOn: data.installedOn.present
          ? data.installedOn.value
          : this.installedOn,
      installedAtMileage: data.installedAtMileage.present
          ? data.installedAtMileage.value
          : this.installedAtMileage,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('name: $name, ')
          ..write('installedOn: $installedOn, ')
          ..write('installedAtMileage: $installedAtMileage')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, vehicleId, name, installedOn, installedAtMileage);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.name == this.name &&
          other.installedOn == this.installedOn &&
          other.installedAtMileage == this.installedAtMileage);
}

class ModsCompanion extends UpdateCompanion<ModRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> name;
  final Value<DateTime> installedOn;
  final Value<int?> installedAtMileage;
  final Value<int> rowid;
  const ModsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.name = const Value.absent(),
    this.installedOn = const Value.absent(),
    this.installedAtMileage = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModsCompanion.insert({
    required String id,
    required String vehicleId,
    required String name,
    required DateTime installedOn,
    this.installedAtMileage = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       name = Value(name),
       installedOn = Value(installedOn);
  static Insertable<ModRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? name,
    Expression<DateTime>? installedOn,
    Expression<int>? installedAtMileage,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (name != null) 'name': name,
      if (installedOn != null) 'installed_on': installedOn,
      if (installedAtMileage != null)
        'installed_at_mileage': installedAtMileage,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? name,
    Value<DateTime>? installedOn,
    Value<int?>? installedAtMileage,
    Value<int>? rowid,
  }) {
    return ModsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      name: name ?? this.name,
      installedOn: installedOn ?? this.installedOn,
      installedAtMileage: installedAtMileage ?? this.installedAtMileage,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (installedOn.present) {
      map['installed_on'] = Variable<DateTime>(installedOn.value);
    }
    if (installedAtMileage.present) {
      map['installed_at_mileage'] = Variable<int>(installedAtMileage.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('name: $name, ')
          ..write('installedOn: $installedOn, ')
          ..write('installedAtMileage: $installedAtMileage, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ModTemplatesTable extends ModTemplates
    with TableInfo<$ModTemplatesTable, ModTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ModTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _modIdMeta = const VerificationMeta('modId');
  @override
  late final GeneratedColumn<String> modId = GeneratedColumn<String>(
    'mod_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mods (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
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
  static const VerificationMeta _specMeta = const VerificationMeta('spec');
  @override
  late final GeneratedColumn<String> spec = GeneratedColumn<String>(
    'spec',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ServiceCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ServiceCategory>($ModTemplatesTable.$convertercategory);
  static const VerificationMeta _distanceIntervalMilesMeta =
      const VerificationMeta('distanceIntervalMiles');
  @override
  late final GeneratedColumn<int> distanceIntervalMiles = GeneratedColumn<int>(
    'distance_interval_miles',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeIntervalDaysMeta = const VerificationMeta(
    'timeIntervalDays',
  );
  @override
  late final GeneratedColumn<int> timeIntervalDays = GeneratedColumn<int>(
    'time_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    modId,
    key,
    name,
    spec,
    category,
    distanceIntervalMiles,
    timeIntervalDays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mod_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<ModTemplateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mod_id')) {
      context.handle(
        _modIdMeta,
        modId.isAcceptableOrUnknown(data['mod_id']!, _modIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('spec')) {
      context.handle(
        _specMeta,
        spec.isAcceptableOrUnknown(data['spec']!, _specMeta),
      );
    }
    if (data.containsKey('distance_interval_miles')) {
      context.handle(
        _distanceIntervalMilesMeta,
        distanceIntervalMiles.isAcceptableOrUnknown(
          data['distance_interval_miles']!,
          _distanceIntervalMilesMeta,
        ),
      );
    }
    if (data.containsKey('time_interval_days')) {
      context.handle(
        _timeIntervalDaysMeta,
        timeIntervalDays.isAcceptableOrUnknown(
          data['time_interval_days']!,
          _timeIntervalDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {modId, key};
  @override
  ModTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ModTemplateRow(
      modId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mod_id'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      spec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spec'],
      ),
      category: $ModTemplatesTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      distanceIntervalMiles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_interval_miles'],
      ),
      timeIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_interval_days'],
      ),
    );
  }

  @override
  $ModTemplatesTable createAlias(String alias) {
    return $ModTemplatesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ServiceCategory, String, String>
  $convertercategory = const EnumNameConverter<ServiceCategory>(
    ServiceCategory.values,
  );
}

class ModTemplateRow extends DataClass implements Insertable<ModTemplateRow> {
  final String modId;
  final String key;
  final String name;
  final String? spec;
  final ServiceCategory category;
  final int? distanceIntervalMiles;
  final int? timeIntervalDays;
  const ModTemplateRow({
    required this.modId,
    required this.key,
    required this.name,
    this.spec,
    required this.category,
    this.distanceIntervalMiles,
    this.timeIntervalDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mod_id'] = Variable<String>(modId);
    map['key'] = Variable<String>(key);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || spec != null) {
      map['spec'] = Variable<String>(spec);
    }
    {
      map['category'] = Variable<String>(
        $ModTemplatesTable.$convertercategory.toSql(category),
      );
    }
    if (!nullToAbsent || distanceIntervalMiles != null) {
      map['distance_interval_miles'] = Variable<int>(distanceIntervalMiles);
    }
    if (!nullToAbsent || timeIntervalDays != null) {
      map['time_interval_days'] = Variable<int>(timeIntervalDays);
    }
    return map;
  }

  ModTemplatesCompanion toCompanion(bool nullToAbsent) {
    return ModTemplatesCompanion(
      modId: Value(modId),
      key: Value(key),
      name: Value(name),
      spec: spec == null && nullToAbsent ? const Value.absent() : Value(spec),
      category: Value(category),
      distanceIntervalMiles: distanceIntervalMiles == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceIntervalMiles),
      timeIntervalDays: timeIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(timeIntervalDays),
    );
  }

  factory ModTemplateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ModTemplateRow(
      modId: serializer.fromJson<String>(json['modId']),
      key: serializer.fromJson<String>(json['key']),
      name: serializer.fromJson<String>(json['name']),
      spec: serializer.fromJson<String?>(json['spec']),
      category: $ModTemplatesTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      distanceIntervalMiles: serializer.fromJson<int?>(
        json['distanceIntervalMiles'],
      ),
      timeIntervalDays: serializer.fromJson<int?>(json['timeIntervalDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'modId': serializer.toJson<String>(modId),
      'key': serializer.toJson<String>(key),
      'name': serializer.toJson<String>(name),
      'spec': serializer.toJson<String?>(spec),
      'category': serializer.toJson<String>(
        $ModTemplatesTable.$convertercategory.toJson(category),
      ),
      'distanceIntervalMiles': serializer.toJson<int?>(distanceIntervalMiles),
      'timeIntervalDays': serializer.toJson<int?>(timeIntervalDays),
    };
  }

  ModTemplateRow copyWith({
    String? modId,
    String? key,
    String? name,
    Value<String?> spec = const Value.absent(),
    ServiceCategory? category,
    Value<int?> distanceIntervalMiles = const Value.absent(),
    Value<int?> timeIntervalDays = const Value.absent(),
  }) => ModTemplateRow(
    modId: modId ?? this.modId,
    key: key ?? this.key,
    name: name ?? this.name,
    spec: spec.present ? spec.value : this.spec,
    category: category ?? this.category,
    distanceIntervalMiles: distanceIntervalMiles.present
        ? distanceIntervalMiles.value
        : this.distanceIntervalMiles,
    timeIntervalDays: timeIntervalDays.present
        ? timeIntervalDays.value
        : this.timeIntervalDays,
  );
  ModTemplateRow copyWithCompanion(ModTemplatesCompanion data) {
    return ModTemplateRow(
      modId: data.modId.present ? data.modId.value : this.modId,
      key: data.key.present ? data.key.value : this.key,
      name: data.name.present ? data.name.value : this.name,
      spec: data.spec.present ? data.spec.value : this.spec,
      category: data.category.present ? data.category.value : this.category,
      distanceIntervalMiles: data.distanceIntervalMiles.present
          ? data.distanceIntervalMiles.value
          : this.distanceIntervalMiles,
      timeIntervalDays: data.timeIntervalDays.present
          ? data.timeIntervalDays.value
          : this.timeIntervalDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ModTemplateRow(')
          ..write('modId: $modId, ')
          ..write('key: $key, ')
          ..write('name: $name, ')
          ..write('spec: $spec, ')
          ..write('category: $category, ')
          ..write('distanceIntervalMiles: $distanceIntervalMiles, ')
          ..write('timeIntervalDays: $timeIntervalDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    modId,
    key,
    name,
    spec,
    category,
    distanceIntervalMiles,
    timeIntervalDays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ModTemplateRow &&
          other.modId == this.modId &&
          other.key == this.key &&
          other.name == this.name &&
          other.spec == this.spec &&
          other.category == this.category &&
          other.distanceIntervalMiles == this.distanceIntervalMiles &&
          other.timeIntervalDays == this.timeIntervalDays);
}

class ModTemplatesCompanion extends UpdateCompanion<ModTemplateRow> {
  final Value<String> modId;
  final Value<String> key;
  final Value<String> name;
  final Value<String?> spec;
  final Value<ServiceCategory> category;
  final Value<int?> distanceIntervalMiles;
  final Value<int?> timeIntervalDays;
  final Value<int> rowid;
  const ModTemplatesCompanion({
    this.modId = const Value.absent(),
    this.key = const Value.absent(),
    this.name = const Value.absent(),
    this.spec = const Value.absent(),
    this.category = const Value.absent(),
    this.distanceIntervalMiles = const Value.absent(),
    this.timeIntervalDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ModTemplatesCompanion.insert({
    required String modId,
    required String key,
    required String name,
    this.spec = const Value.absent(),
    required ServiceCategory category,
    this.distanceIntervalMiles = const Value.absent(),
    this.timeIntervalDays = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : modId = Value(modId),
       key = Value(key),
       name = Value(name),
       category = Value(category);
  static Insertable<ModTemplateRow> custom({
    Expression<String>? modId,
    Expression<String>? key,
    Expression<String>? name,
    Expression<String>? spec,
    Expression<String>? category,
    Expression<int>? distanceIntervalMiles,
    Expression<int>? timeIntervalDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (modId != null) 'mod_id': modId,
      if (key != null) 'key': key,
      if (name != null) 'name': name,
      if (spec != null) 'spec': spec,
      if (category != null) 'category': category,
      if (distanceIntervalMiles != null)
        'distance_interval_miles': distanceIntervalMiles,
      if (timeIntervalDays != null) 'time_interval_days': timeIntervalDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ModTemplatesCompanion copyWith({
    Value<String>? modId,
    Value<String>? key,
    Value<String>? name,
    Value<String?>? spec,
    Value<ServiceCategory>? category,
    Value<int?>? distanceIntervalMiles,
    Value<int?>? timeIntervalDays,
    Value<int>? rowid,
  }) {
    return ModTemplatesCompanion(
      modId: modId ?? this.modId,
      key: key ?? this.key,
      name: name ?? this.name,
      spec: spec ?? this.spec,
      category: category ?? this.category,
      distanceIntervalMiles:
          distanceIntervalMiles ?? this.distanceIntervalMiles,
      timeIntervalDays: timeIntervalDays ?? this.timeIntervalDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (modId.present) {
      map['mod_id'] = Variable<String>(modId.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (spec.present) {
      map['spec'] = Variable<String>(spec.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $ModTemplatesTable.$convertercategory.toSql(category.value),
      );
    }
    if (distanceIntervalMiles.present) {
      map['distance_interval_miles'] = Variable<int>(
        distanceIntervalMiles.value,
      );
    }
    if (timeIntervalDays.present) {
      map['time_interval_days'] = Variable<int>(timeIntervalDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ModTemplatesCompanion(')
          ..write('modId: $modId, ')
          ..write('key: $key, ')
          ..write('name: $name, ')
          ..write('spec: $spec, ')
          ..write('category: $category, ')
          ..write('distanceIntervalMiles: $distanceIntervalMiles, ')
          ..write('timeIntervalDays: $timeIntervalDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiceItemsTable extends ServiceItems
    with TableInfo<$ServiceItemsTable, ServiceItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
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
  static const VerificationMeta _specMeta = const VerificationMeta('spec');
  @override
  late final GeneratedColumn<String> spec = GeneratedColumn<String>(
    'spec',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ServiceCategory, String>
  category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ServiceCategory>($ServiceItemsTable.$convertercategory);
  static const VerificationMeta _distanceIntervalMilesMeta =
      const VerificationMeta('distanceIntervalMiles');
  @override
  late final GeneratedColumn<int> distanceIntervalMiles = GeneratedColumn<int>(
    'distance_interval_miles',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timeIntervalDaysMeta = const VerificationMeta(
    'timeIntervalDays',
  );
  @override
  late final GeneratedColumn<int> timeIntervalDays = GeneratedColumn<int>(
    'time_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDoneMileageMeta = const VerificationMeta(
    'lastDoneMileage',
  );
  @override
  late final GeneratedColumn<int> lastDoneMileage = GeneratedColumn<int>(
    'last_done_mileage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastDoneDateMeta = const VerificationMeta(
    'lastDoneDate',
  );
  @override
  late final GeneratedColumn<DateTime> lastDoneDate = GeneratedColumn<DateTime>(
    'last_done_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _guideIdMeta = const VerificationMeta(
    'guideId',
  );
  @override
  late final GeneratedColumn<String> guideId = GeneratedColumn<String>(
    'guide_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceModIdMeta = const VerificationMeta(
    'sourceModId',
  );
  @override
  late final GeneratedColumn<String> sourceModId = GeneratedColumn<String>(
    'source_mod_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    name,
    spec,
    category,
    distanceIntervalMiles,
    timeIntervalDays,
    lastDoneMileage,
    lastDoneDate,
    guideId,
    sourceModId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('spec')) {
      context.handle(
        _specMeta,
        spec.isAcceptableOrUnknown(data['spec']!, _specMeta),
      );
    }
    if (data.containsKey('distance_interval_miles')) {
      context.handle(
        _distanceIntervalMilesMeta,
        distanceIntervalMiles.isAcceptableOrUnknown(
          data['distance_interval_miles']!,
          _distanceIntervalMilesMeta,
        ),
      );
    }
    if (data.containsKey('time_interval_days')) {
      context.handle(
        _timeIntervalDaysMeta,
        timeIntervalDays.isAcceptableOrUnknown(
          data['time_interval_days']!,
          _timeIntervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('last_done_mileage')) {
      context.handle(
        _lastDoneMileageMeta,
        lastDoneMileage.isAcceptableOrUnknown(
          data['last_done_mileage']!,
          _lastDoneMileageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastDoneMileageMeta);
    }
    if (data.containsKey('last_done_date')) {
      context.handle(
        _lastDoneDateMeta,
        lastDoneDate.isAcceptableOrUnknown(
          data['last_done_date']!,
          _lastDoneDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastDoneDateMeta);
    }
    if (data.containsKey('guide_id')) {
      context.handle(
        _guideIdMeta,
        guideId.isAcceptableOrUnknown(data['guide_id']!, _guideIdMeta),
      );
    }
    if (data.containsKey('source_mod_id')) {
      context.handle(
        _sourceModIdMeta,
        sourceModId.isAcceptableOrUnknown(
          data['source_mod_id']!,
          _sourceModIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      spec: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}spec'],
      ),
      category: $ServiceItemsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}category'],
        )!,
      ),
      distanceIntervalMiles: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_interval_miles'],
      ),
      timeIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}time_interval_days'],
      ),
      lastDoneMileage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_done_mileage'],
      )!,
      lastDoneDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_done_date'],
      )!,
      guideId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guide_id'],
      ),
      sourceModId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_mod_id'],
      ),
    );
  }

  @override
  $ServiceItemsTable createAlias(String alias) {
    return $ServiceItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ServiceCategory, String, String>
  $convertercategory = const EnumNameConverter<ServiceCategory>(
    ServiceCategory.values,
  );
}

class ServiceItemRow extends DataClass implements Insertable<ServiceItemRow> {
  final String id;
  final String vehicleId;
  final String name;
  final String? spec;
  final ServiceCategory category;
  final int? distanceIntervalMiles;
  final int? timeIntervalDays;
  final int lastDoneMileage;
  final DateTime lastDoneDate;
  final String? guideId;
  final String? sourceModId;
  const ServiceItemRow({
    required this.id,
    required this.vehicleId,
    required this.name,
    this.spec,
    required this.category,
    this.distanceIntervalMiles,
    this.timeIntervalDays,
    required this.lastDoneMileage,
    required this.lastDoneDate,
    this.guideId,
    this.sourceModId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || spec != null) {
      map['spec'] = Variable<String>(spec);
    }
    {
      map['category'] = Variable<String>(
        $ServiceItemsTable.$convertercategory.toSql(category),
      );
    }
    if (!nullToAbsent || distanceIntervalMiles != null) {
      map['distance_interval_miles'] = Variable<int>(distanceIntervalMiles);
    }
    if (!nullToAbsent || timeIntervalDays != null) {
      map['time_interval_days'] = Variable<int>(timeIntervalDays);
    }
    map['last_done_mileage'] = Variable<int>(lastDoneMileage);
    map['last_done_date'] = Variable<DateTime>(lastDoneDate);
    if (!nullToAbsent || guideId != null) {
      map['guide_id'] = Variable<String>(guideId);
    }
    if (!nullToAbsent || sourceModId != null) {
      map['source_mod_id'] = Variable<String>(sourceModId);
    }
    return map;
  }

  ServiceItemsCompanion toCompanion(bool nullToAbsent) {
    return ServiceItemsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      name: Value(name),
      spec: spec == null && nullToAbsent ? const Value.absent() : Value(spec),
      category: Value(category),
      distanceIntervalMiles: distanceIntervalMiles == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceIntervalMiles),
      timeIntervalDays: timeIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(timeIntervalDays),
      lastDoneMileage: Value(lastDoneMileage),
      lastDoneDate: Value(lastDoneDate),
      guideId: guideId == null && nullToAbsent
          ? const Value.absent()
          : Value(guideId),
      sourceModId: sourceModId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceModId),
    );
  }

  factory ServiceItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceItemRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      name: serializer.fromJson<String>(json['name']),
      spec: serializer.fromJson<String?>(json['spec']),
      category: $ServiceItemsTable.$convertercategory.fromJson(
        serializer.fromJson<String>(json['category']),
      ),
      distanceIntervalMiles: serializer.fromJson<int?>(
        json['distanceIntervalMiles'],
      ),
      timeIntervalDays: serializer.fromJson<int?>(json['timeIntervalDays']),
      lastDoneMileage: serializer.fromJson<int>(json['lastDoneMileage']),
      lastDoneDate: serializer.fromJson<DateTime>(json['lastDoneDate']),
      guideId: serializer.fromJson<String?>(json['guideId']),
      sourceModId: serializer.fromJson<String?>(json['sourceModId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'name': serializer.toJson<String>(name),
      'spec': serializer.toJson<String?>(spec),
      'category': serializer.toJson<String>(
        $ServiceItemsTable.$convertercategory.toJson(category),
      ),
      'distanceIntervalMiles': serializer.toJson<int?>(distanceIntervalMiles),
      'timeIntervalDays': serializer.toJson<int?>(timeIntervalDays),
      'lastDoneMileage': serializer.toJson<int>(lastDoneMileage),
      'lastDoneDate': serializer.toJson<DateTime>(lastDoneDate),
      'guideId': serializer.toJson<String?>(guideId),
      'sourceModId': serializer.toJson<String?>(sourceModId),
    };
  }

  ServiceItemRow copyWith({
    String? id,
    String? vehicleId,
    String? name,
    Value<String?> spec = const Value.absent(),
    ServiceCategory? category,
    Value<int?> distanceIntervalMiles = const Value.absent(),
    Value<int?> timeIntervalDays = const Value.absent(),
    int? lastDoneMileage,
    DateTime? lastDoneDate,
    Value<String?> guideId = const Value.absent(),
    Value<String?> sourceModId = const Value.absent(),
  }) => ServiceItemRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    name: name ?? this.name,
    spec: spec.present ? spec.value : this.spec,
    category: category ?? this.category,
    distanceIntervalMiles: distanceIntervalMiles.present
        ? distanceIntervalMiles.value
        : this.distanceIntervalMiles,
    timeIntervalDays: timeIntervalDays.present
        ? timeIntervalDays.value
        : this.timeIntervalDays,
    lastDoneMileage: lastDoneMileage ?? this.lastDoneMileage,
    lastDoneDate: lastDoneDate ?? this.lastDoneDate,
    guideId: guideId.present ? guideId.value : this.guideId,
    sourceModId: sourceModId.present ? sourceModId.value : this.sourceModId,
  );
  ServiceItemRow copyWithCompanion(ServiceItemsCompanion data) {
    return ServiceItemRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      name: data.name.present ? data.name.value : this.name,
      spec: data.spec.present ? data.spec.value : this.spec,
      category: data.category.present ? data.category.value : this.category,
      distanceIntervalMiles: data.distanceIntervalMiles.present
          ? data.distanceIntervalMiles.value
          : this.distanceIntervalMiles,
      timeIntervalDays: data.timeIntervalDays.present
          ? data.timeIntervalDays.value
          : this.timeIntervalDays,
      lastDoneMileage: data.lastDoneMileage.present
          ? data.lastDoneMileage.value
          : this.lastDoneMileage,
      lastDoneDate: data.lastDoneDate.present
          ? data.lastDoneDate.value
          : this.lastDoneDate,
      guideId: data.guideId.present ? data.guideId.value : this.guideId,
      sourceModId: data.sourceModId.present
          ? data.sourceModId.value
          : this.sourceModId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceItemRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('name: $name, ')
          ..write('spec: $spec, ')
          ..write('category: $category, ')
          ..write('distanceIntervalMiles: $distanceIntervalMiles, ')
          ..write('timeIntervalDays: $timeIntervalDays, ')
          ..write('lastDoneMileage: $lastDoneMileage, ')
          ..write('lastDoneDate: $lastDoneDate, ')
          ..write('guideId: $guideId, ')
          ..write('sourceModId: $sourceModId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    name,
    spec,
    category,
    distanceIntervalMiles,
    timeIntervalDays,
    lastDoneMileage,
    lastDoneDate,
    guideId,
    sourceModId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceItemRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.name == this.name &&
          other.spec == this.spec &&
          other.category == this.category &&
          other.distanceIntervalMiles == this.distanceIntervalMiles &&
          other.timeIntervalDays == this.timeIntervalDays &&
          other.lastDoneMileage == this.lastDoneMileage &&
          other.lastDoneDate == this.lastDoneDate &&
          other.guideId == this.guideId &&
          other.sourceModId == this.sourceModId);
}

class ServiceItemsCompanion extends UpdateCompanion<ServiceItemRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<String> name;
  final Value<String?> spec;
  final Value<ServiceCategory> category;
  final Value<int?> distanceIntervalMiles;
  final Value<int?> timeIntervalDays;
  final Value<int> lastDoneMileage;
  final Value<DateTime> lastDoneDate;
  final Value<String?> guideId;
  final Value<String?> sourceModId;
  final Value<int> rowid;
  const ServiceItemsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.name = const Value.absent(),
    this.spec = const Value.absent(),
    this.category = const Value.absent(),
    this.distanceIntervalMiles = const Value.absent(),
    this.timeIntervalDays = const Value.absent(),
    this.lastDoneMileage = const Value.absent(),
    this.lastDoneDate = const Value.absent(),
    this.guideId = const Value.absent(),
    this.sourceModId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceItemsCompanion.insert({
    required String id,
    required String vehicleId,
    required String name,
    this.spec = const Value.absent(),
    required ServiceCategory category,
    this.distanceIntervalMiles = const Value.absent(),
    this.timeIntervalDays = const Value.absent(),
    required int lastDoneMileage,
    required DateTime lastDoneDate,
    this.guideId = const Value.absent(),
    this.sourceModId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       name = Value(name),
       category = Value(category),
       lastDoneMileage = Value(lastDoneMileage),
       lastDoneDate = Value(lastDoneDate);
  static Insertable<ServiceItemRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<String>? name,
    Expression<String>? spec,
    Expression<String>? category,
    Expression<int>? distanceIntervalMiles,
    Expression<int>? timeIntervalDays,
    Expression<int>? lastDoneMileage,
    Expression<DateTime>? lastDoneDate,
    Expression<String>? guideId,
    Expression<String>? sourceModId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (name != null) 'name': name,
      if (spec != null) 'spec': spec,
      if (category != null) 'category': category,
      if (distanceIntervalMiles != null)
        'distance_interval_miles': distanceIntervalMiles,
      if (timeIntervalDays != null) 'time_interval_days': timeIntervalDays,
      if (lastDoneMileage != null) 'last_done_mileage': lastDoneMileage,
      if (lastDoneDate != null) 'last_done_date': lastDoneDate,
      if (guideId != null) 'guide_id': guideId,
      if (sourceModId != null) 'source_mod_id': sourceModId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<String>? name,
    Value<String?>? spec,
    Value<ServiceCategory>? category,
    Value<int?>? distanceIntervalMiles,
    Value<int?>? timeIntervalDays,
    Value<int>? lastDoneMileage,
    Value<DateTime>? lastDoneDate,
    Value<String?>? guideId,
    Value<String?>? sourceModId,
    Value<int>? rowid,
  }) {
    return ServiceItemsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      name: name ?? this.name,
      spec: spec ?? this.spec,
      category: category ?? this.category,
      distanceIntervalMiles:
          distanceIntervalMiles ?? this.distanceIntervalMiles,
      timeIntervalDays: timeIntervalDays ?? this.timeIntervalDays,
      lastDoneMileage: lastDoneMileage ?? this.lastDoneMileage,
      lastDoneDate: lastDoneDate ?? this.lastDoneDate,
      guideId: guideId ?? this.guideId,
      sourceModId: sourceModId ?? this.sourceModId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (spec.present) {
      map['spec'] = Variable<String>(spec.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(
        $ServiceItemsTable.$convertercategory.toSql(category.value),
      );
    }
    if (distanceIntervalMiles.present) {
      map['distance_interval_miles'] = Variable<int>(
        distanceIntervalMiles.value,
      );
    }
    if (timeIntervalDays.present) {
      map['time_interval_days'] = Variable<int>(timeIntervalDays.value);
    }
    if (lastDoneMileage.present) {
      map['last_done_mileage'] = Variable<int>(lastDoneMileage.value);
    }
    if (lastDoneDate.present) {
      map['last_done_date'] = Variable<DateTime>(lastDoneDate.value);
    }
    if (guideId.present) {
      map['guide_id'] = Variable<String>(guideId.value);
    }
    if (sourceModId.present) {
      map['source_mod_id'] = Variable<String>(sourceModId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceItemsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('name: $name, ')
          ..write('spec: $spec, ')
          ..write('category: $category, ')
          ..write('distanceIntervalMiles: $distanceIntervalMiles, ')
          ..write('timeIntervalDays: $timeIntervalDays, ')
          ..write('lastDoneMileage: $lastDoneMileage, ')
          ..write('lastDoneDate: $lastDoneDate, ')
          ..write('guideId: $guideId, ')
          ..write('sourceModId: $sourceModId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiceItemPartsTable extends ServiceItemParts
    with TableInfo<$ServiceItemPartsTable, ServiceItemPartRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceItemPartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES service_items (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _partIdMeta = const VerificationMeta('partId');
  @override
  late final GeneratedColumn<String> partId = GeneratedColumn<String>(
    'part_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [itemId, partId, quantity];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_item_parts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceItemPartRow> instance, {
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
    if (data.containsKey('part_id')) {
      context.handle(
        _partIdMeta,
        partId.isAcceptableOrUnknown(data['part_id']!, _partIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId, partId};
  @override
  ServiceItemPartRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceItemPartRow(
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
      partId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $ServiceItemPartsTable createAlias(String alias) {
    return $ServiceItemPartsTable(attachedDatabase, alias);
  }
}

class ServiceItemPartRow extends DataClass
    implements Insertable<ServiceItemPartRow> {
  final String itemId;
  final String partId;
  final int quantity;
  const ServiceItemPartRow({
    required this.itemId,
    required this.partId,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['part_id'] = Variable<String>(partId);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  ServiceItemPartsCompanion toCompanion(bool nullToAbsent) {
    return ServiceItemPartsCompanion(
      itemId: Value(itemId),
      partId: Value(partId),
      quantity: Value(quantity),
    );
  }

  factory ServiceItemPartRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceItemPartRow(
      itemId: serializer.fromJson<String>(json['itemId']),
      partId: serializer.fromJson<String>(json['partId']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'partId': serializer.toJson<String>(partId),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  ServiceItemPartRow copyWith({
    String? itemId,
    String? partId,
    int? quantity,
  }) => ServiceItemPartRow(
    itemId: itemId ?? this.itemId,
    partId: partId ?? this.partId,
    quantity: quantity ?? this.quantity,
  );
  ServiceItemPartRow copyWithCompanion(ServiceItemPartsCompanion data) {
    return ServiceItemPartRow(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      partId: data.partId.present ? data.partId.value : this.partId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceItemPartRow(')
          ..write('itemId: $itemId, ')
          ..write('partId: $partId, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(itemId, partId, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceItemPartRow &&
          other.itemId == this.itemId &&
          other.partId == this.partId &&
          other.quantity == this.quantity);
}

class ServiceItemPartsCompanion extends UpdateCompanion<ServiceItemPartRow> {
  final Value<String> itemId;
  final Value<String> partId;
  final Value<int> quantity;
  final Value<int> rowid;
  const ServiceItemPartsCompanion({
    this.itemId = const Value.absent(),
    this.partId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceItemPartsCompanion.insert({
    required String itemId,
    required String partId,
    this.quantity = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : itemId = Value(itemId),
       partId = Value(partId);
  static Insertable<ServiceItemPartRow> custom({
    Expression<String>? itemId,
    Expression<String>? partId,
    Expression<int>? quantity,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (partId != null) 'part_id': partId,
      if (quantity != null) 'quantity': quantity,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceItemPartsCompanion copyWith({
    Value<String>? itemId,
    Value<String>? partId,
    Value<int>? quantity,
    Value<int>? rowid,
  }) {
    return ServiceItemPartsCompanion(
      itemId: itemId ?? this.itemId,
      partId: partId ?? this.partId,
      quantity: quantity ?? this.quantity,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (partId.present) {
      map['part_id'] = Variable<String>(partId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceItemPartsCompanion(')
          ..write('itemId: $itemId, ')
          ..write('partId: $partId, ')
          ..write('quantity: $quantity, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiceLogEntriesTable extends ServiceLogEntries
    with TableInfo<$ServiceLogEntriesTable, ServiceLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceLogEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mileageMeta = const VerificationMeta(
    'mileage',
  );
  @override
  late final GeneratedColumn<int> mileage = GeneratedColumn<int>(
    'mileage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costCentsMeta = const VerificationMeta(
    'costCents',
  );
  @override
  late final GeneratedColumn<int> costCents = GeneratedColumn<int>(
    'cost_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shopMeta = const VerificationMeta('shop');
  @override
  late final GeneratedColumn<String> shop = GeneratedColumn<String>(
    'shop',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    date,
    mileage,
    costCents,
    shop,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_log_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('mileage')) {
      context.handle(
        _mileageMeta,
        mileage.isAcceptableOrUnknown(data['mileage']!, _mileageMeta),
      );
    } else if (isInserting) {
      context.missing(_mileageMeta);
    }
    if (data.containsKey('cost_cents')) {
      context.handle(
        _costCentsMeta,
        costCents.isAcceptableOrUnknown(data['cost_cents']!, _costCentsMeta),
      );
    }
    if (data.containsKey('shop')) {
      context.handle(
        _shopMeta,
        shop.isAcceptableOrUnknown(data['shop']!, _shopMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      mileage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mileage'],
      )!,
      costCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cost_cents'],
      ),
      shop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shop'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $ServiceLogEntriesTable createAlias(String alias) {
    return $ServiceLogEntriesTable(attachedDatabase, alias);
  }
}

class ServiceLogRow extends DataClass implements Insertable<ServiceLogRow> {
  final String id;
  final String vehicleId;
  final DateTime date;
  final int mileage;
  final int? costCents;
  final String? shop;
  final String? notes;
  const ServiceLogRow({
    required this.id,
    required this.vehicleId,
    required this.date,
    required this.mileage,
    this.costCents,
    this.shop,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['date'] = Variable<DateTime>(date);
    map['mileage'] = Variable<int>(mileage);
    if (!nullToAbsent || costCents != null) {
      map['cost_cents'] = Variable<int>(costCents);
    }
    if (!nullToAbsent || shop != null) {
      map['shop'] = Variable<String>(shop);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  ServiceLogEntriesCompanion toCompanion(bool nullToAbsent) {
    return ServiceLogEntriesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      date: Value(date),
      mileage: Value(mileage),
      costCents: costCents == null && nullToAbsent
          ? const Value.absent()
          : Value(costCents),
      shop: shop == null && nullToAbsent ? const Value.absent() : Value(shop),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory ServiceLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceLogRow(
      id: serializer.fromJson<String>(json['id']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      date: serializer.fromJson<DateTime>(json['date']),
      mileage: serializer.fromJson<int>(json['mileage']),
      costCents: serializer.fromJson<int?>(json['costCents']),
      shop: serializer.fromJson<String?>(json['shop']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'date': serializer.toJson<DateTime>(date),
      'mileage': serializer.toJson<int>(mileage),
      'costCents': serializer.toJson<int?>(costCents),
      'shop': serializer.toJson<String?>(shop),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  ServiceLogRow copyWith({
    String? id,
    String? vehicleId,
    DateTime? date,
    int? mileage,
    Value<int?> costCents = const Value.absent(),
    Value<String?> shop = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => ServiceLogRow(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    date: date ?? this.date,
    mileage: mileage ?? this.mileage,
    costCents: costCents.present ? costCents.value : this.costCents,
    shop: shop.present ? shop.value : this.shop,
    notes: notes.present ? notes.value : this.notes,
  );
  ServiceLogRow copyWithCompanion(ServiceLogEntriesCompanion data) {
    return ServiceLogRow(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      date: data.date.present ? data.date.value : this.date,
      mileage: data.mileage.present ? data.mileage.value : this.mileage,
      costCents: data.costCents.present ? data.costCents.value : this.costCents,
      shop: data.shop.present ? data.shop.value : this.shop,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogRow(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('date: $date, ')
          ..write('mileage: $mileage, ')
          ..write('costCents: $costCents, ')
          ..write('shop: $shop, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, vehicleId, date, mileage, costCents, shop, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceLogRow &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.date == this.date &&
          other.mileage == this.mileage &&
          other.costCents == this.costCents &&
          other.shop == this.shop &&
          other.notes == this.notes);
}

class ServiceLogEntriesCompanion extends UpdateCompanion<ServiceLogRow> {
  final Value<String> id;
  final Value<String> vehicleId;
  final Value<DateTime> date;
  final Value<int> mileage;
  final Value<int?> costCents;
  final Value<String?> shop;
  final Value<String?> notes;
  final Value<int> rowid;
  const ServiceLogEntriesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.date = const Value.absent(),
    this.mileage = const Value.absent(),
    this.costCents = const Value.absent(),
    this.shop = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceLogEntriesCompanion.insert({
    required String id,
    required String vehicleId,
    required DateTime date,
    required int mileage,
    this.costCents = const Value.absent(),
    this.shop = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       vehicleId = Value(vehicleId),
       date = Value(date),
       mileage = Value(mileage);
  static Insertable<ServiceLogRow> custom({
    Expression<String>? id,
    Expression<String>? vehicleId,
    Expression<DateTime>? date,
    Expression<int>? mileage,
    Expression<int>? costCents,
    Expression<String>? shop,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (date != null) 'date': date,
      if (mileage != null) 'mileage': mileage,
      if (costCents != null) 'cost_cents': costCents,
      if (shop != null) 'shop': shop,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceLogEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? vehicleId,
    Value<DateTime>? date,
    Value<int>? mileage,
    Value<int?>? costCents,
    Value<String?>? shop,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return ServiceLogEntriesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      date: date ?? this.date,
      mileage: mileage ?? this.mileage,
      costCents: costCents ?? this.costCents,
      shop: shop ?? this.shop,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (mileage.present) {
      map['mileage'] = Variable<int>(mileage.value);
    }
    if (costCents.present) {
      map['cost_cents'] = Variable<int>(costCents.value);
    }
    if (shop.present) {
      map['shop'] = Variable<String>(shop.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogEntriesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('date: $date, ')
          ..write('mileage: $mileage, ')
          ..write('costCents: $costCents, ')
          ..write('shop: $shop, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiceLogItemsTable extends ServiceLogItems
    with TableInfo<$ServiceLogItemsTable, ServiceLogItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceLogItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES service_log_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [entryId, itemId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_log_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceLogItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(
        _itemIdMeta,
        itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId, itemId};
  @override
  ServiceLogItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceLogItemRow(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      itemId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_id'],
      )!,
    );
  }

  @override
  $ServiceLogItemsTable createAlias(String alias) {
    return $ServiceLogItemsTable(attachedDatabase, alias);
  }
}

class ServiceLogItemRow extends DataClass
    implements Insertable<ServiceLogItemRow> {
  final String entryId;
  final String itemId;
  const ServiceLogItemRow({required this.entryId, required this.itemId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['item_id'] = Variable<String>(itemId);
    return map;
  }

  ServiceLogItemsCompanion toCompanion(bool nullToAbsent) {
    return ServiceLogItemsCompanion(
      entryId: Value(entryId),
      itemId: Value(itemId),
    );
  }

  factory ServiceLogItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceLogItemRow(
      entryId: serializer.fromJson<String>(json['entryId']),
      itemId: serializer.fromJson<String>(json['itemId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entryId': serializer.toJson<String>(entryId),
      'itemId': serializer.toJson<String>(itemId),
    };
  }

  ServiceLogItemRow copyWith({String? entryId, String? itemId}) =>
      ServiceLogItemRow(
        entryId: entryId ?? this.entryId,
        itemId: itemId ?? this.itemId,
      );
  ServiceLogItemRow copyWithCompanion(ServiceLogItemsCompanion data) {
    return ServiceLogItemRow(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogItemRow(')
          ..write('entryId: $entryId, ')
          ..write('itemId: $itemId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, itemId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceLogItemRow &&
          other.entryId == this.entryId &&
          other.itemId == this.itemId);
}

class ServiceLogItemsCompanion extends UpdateCompanion<ServiceLogItemRow> {
  final Value<String> entryId;
  final Value<String> itemId;
  final Value<int> rowid;
  const ServiceLogItemsCompanion({
    this.entryId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceLogItemsCompanion.insert({
    required String entryId,
    required String itemId,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       itemId = Value(itemId);
  static Insertable<ServiceLogItemRow> custom({
    Expression<String>? entryId,
    Expression<String>? itemId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (itemId != null) 'item_id': itemId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceLogItemsCompanion copyWith({
    Value<String>? entryId,
    Value<String>? itemId,
    Value<int>? rowid,
  }) {
    return ServiceLogItemsCompanion(
      entryId: entryId ?? this.entryId,
      itemId: itemId ?? this.itemId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogItemsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('itemId: $itemId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ServiceLogReceiptsTable extends ServiceLogReceipts
    with TableInfo<$ServiceLogReceiptsTable, ServiceLogReceiptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceLogReceiptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _entryIdMeta = const VerificationMeta(
    'entryId',
  );
  @override
  late final GeneratedColumn<String> entryId = GeneratedColumn<String>(
    'entry_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES service_log_entries (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [entryId, path];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_log_receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServiceLogReceiptRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('entry_id')) {
      context.handle(
        _entryIdMeta,
        entryId.isAcceptableOrUnknown(data['entry_id']!, _entryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entryIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {entryId, path};
  @override
  ServiceLogReceiptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceLogReceiptRow(
      entryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
    );
  }

  @override
  $ServiceLogReceiptsTable createAlias(String alias) {
    return $ServiceLogReceiptsTable(attachedDatabase, alias);
  }
}

class ServiceLogReceiptRow extends DataClass
    implements Insertable<ServiceLogReceiptRow> {
  final String entryId;
  final String path;
  const ServiceLogReceiptRow({required this.entryId, required this.path});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['entry_id'] = Variable<String>(entryId);
    map['path'] = Variable<String>(path);
    return map;
  }

  ServiceLogReceiptsCompanion toCompanion(bool nullToAbsent) {
    return ServiceLogReceiptsCompanion(
      entryId: Value(entryId),
      path: Value(path),
    );
  }

  factory ServiceLogReceiptRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceLogReceiptRow(
      entryId: serializer.fromJson<String>(json['entryId']),
      path: serializer.fromJson<String>(json['path']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'entryId': serializer.toJson<String>(entryId),
      'path': serializer.toJson<String>(path),
    };
  }

  ServiceLogReceiptRow copyWith({String? entryId, String? path}) =>
      ServiceLogReceiptRow(
        entryId: entryId ?? this.entryId,
        path: path ?? this.path,
      );
  ServiceLogReceiptRow copyWithCompanion(ServiceLogReceiptsCompanion data) {
    return ServiceLogReceiptRow(
      entryId: data.entryId.present ? data.entryId.value : this.entryId,
      path: data.path.present ? data.path.value : this.path,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogReceiptRow(')
          ..write('entryId: $entryId, ')
          ..write('path: $path')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(entryId, path);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceLogReceiptRow &&
          other.entryId == this.entryId &&
          other.path == this.path);
}

class ServiceLogReceiptsCompanion
    extends UpdateCompanion<ServiceLogReceiptRow> {
  final Value<String> entryId;
  final Value<String> path;
  final Value<int> rowid;
  const ServiceLogReceiptsCompanion({
    this.entryId = const Value.absent(),
    this.path = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ServiceLogReceiptsCompanion.insert({
    required String entryId,
    required String path,
    this.rowid = const Value.absent(),
  }) : entryId = Value(entryId),
       path = Value(path);
  static Insertable<ServiceLogReceiptRow> custom({
    Expression<String>? entryId,
    Expression<String>? path,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (entryId != null) 'entry_id': entryId,
      if (path != null) 'path': path,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ServiceLogReceiptsCompanion copyWith({
    Value<String>? entryId,
    Value<String>? path,
    Value<int>? rowid,
  }) {
    return ServiceLogReceiptsCompanion(
      entryId: entryId ?? this.entryId,
      path: path ?? this.path,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (entryId.present) {
      map['entry_id'] = Variable<String>(entryId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceLogReceiptsCompanion(')
          ..write('entryId: $entryId, ')
          ..write('path: $path, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PartsTable extends Parts with TableInfo<$PartsTable, PartRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _partNumberMeta = const VerificationMeta(
    'partNumber',
  );
  @override
  late final GeneratedColumn<String> partNumber = GeneratedColumn<String>(
    'part_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ea'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, partNumber, quantity, unit];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PartRow> instance, {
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
    if (data.containsKey('part_number')) {
      context.handle(
        _partNumberMeta,
        partNumber.isAcceptableOrUnknown(data['part_number']!, _partNumberMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PartRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PartRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      partNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_number'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
    );
  }

  @override
  $PartsTable createAlias(String alias) {
    return $PartsTable(attachedDatabase, alias);
  }
}

class PartRow extends DataClass implements Insertable<PartRow> {
  final String id;
  final String name;
  final String? partNumber;
  final int quantity;
  final String unit;
  const PartRow({
    required this.id,
    required this.name,
    this.partNumber,
    required this.quantity,
    required this.unit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || partNumber != null) {
      map['part_number'] = Variable<String>(partNumber);
    }
    map['quantity'] = Variable<int>(quantity);
    map['unit'] = Variable<String>(unit);
    return map;
  }

  PartsCompanion toCompanion(bool nullToAbsent) {
    return PartsCompanion(
      id: Value(id),
      name: Value(name),
      partNumber: partNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(partNumber),
      quantity: Value(quantity),
      unit: Value(unit),
    );
  }

  factory PartRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PartRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      partNumber: serializer.fromJson<String?>(json['partNumber']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'partNumber': serializer.toJson<String?>(partNumber),
      'quantity': serializer.toJson<int>(quantity),
      'unit': serializer.toJson<String>(unit),
    };
  }

  PartRow copyWith({
    String? id,
    String? name,
    Value<String?> partNumber = const Value.absent(),
    int? quantity,
    String? unit,
  }) => PartRow(
    id: id ?? this.id,
    name: name ?? this.name,
    partNumber: partNumber.present ? partNumber.value : this.partNumber,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
  );
  PartRow copyWithCompanion(PartsCompanion data) {
    return PartRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      partNumber: data.partNumber.present
          ? data.partNumber.value
          : this.partNumber,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PartRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('partNumber: $partNumber, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, partNumber, quantity, unit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PartRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.partNumber == this.partNumber &&
          other.quantity == this.quantity &&
          other.unit == this.unit);
}

class PartsCompanion extends UpdateCompanion<PartRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> partNumber;
  final Value<int> quantity;
  final Value<String> unit;
  final Value<int> rowid;
  const PartsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.partNumber = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PartsCompanion.insert({
    required String id,
    required String name,
    this.partNumber = const Value.absent(),
    required int quantity,
    this.unit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       quantity = Value(quantity);
  static Insertable<PartRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? partNumber,
    Expression<int>? quantity,
    Expression<String>? unit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (partNumber != null) 'part_number': partNumber,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PartsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? partNumber,
    Value<int>? quantity,
    Value<String>? unit,
    Value<int>? rowid,
  }) {
    return PartsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      partNumber: partNumber ?? this.partNumber,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (partNumber.present) {
      map['part_number'] = Variable<String>(partNumber.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('partNumber: $partNumber, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PartVehiclesTable extends PartVehicles
    with TableInfo<$PartVehiclesTable, PartVehicleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartVehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _partIdMeta = const VerificationMeta('partId');
  @override
  late final GeneratedColumn<String> partId = GeneratedColumn<String>(
    'part_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES parts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [partId, vehicleId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'part_vehicles';
  @override
  VerificationContext validateIntegrity(
    Insertable<PartVehicleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('part_id')) {
      context.handle(
        _partIdMeta,
        partId.isAcceptableOrUnknown(data['part_id']!, _partIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partIdMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {partId, vehicleId};
  @override
  PartVehicleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PartVehicleRow(
      partId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
    );
  }

  @override
  $PartVehiclesTable createAlias(String alias) {
    return $PartVehiclesTable(attachedDatabase, alias);
  }
}

class PartVehicleRow extends DataClass implements Insertable<PartVehicleRow> {
  final String partId;
  final String vehicleId;
  const PartVehicleRow({required this.partId, required this.vehicleId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['part_id'] = Variable<String>(partId);
    map['vehicle_id'] = Variable<String>(vehicleId);
    return map;
  }

  PartVehiclesCompanion toCompanion(bool nullToAbsent) {
    return PartVehiclesCompanion(
      partId: Value(partId),
      vehicleId: Value(vehicleId),
    );
  }

  factory PartVehicleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PartVehicleRow(
      partId: serializer.fromJson<String>(json['partId']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'partId': serializer.toJson<String>(partId),
      'vehicleId': serializer.toJson<String>(vehicleId),
    };
  }

  PartVehicleRow copyWith({String? partId, String? vehicleId}) =>
      PartVehicleRow(
        partId: partId ?? this.partId,
        vehicleId: vehicleId ?? this.vehicleId,
      );
  PartVehicleRow copyWithCompanion(PartVehiclesCompanion data) {
    return PartVehicleRow(
      partId: data.partId.present ? data.partId.value : this.partId,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PartVehicleRow(')
          ..write('partId: $partId, ')
          ..write('vehicleId: $vehicleId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(partId, vehicleId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PartVehicleRow &&
          other.partId == this.partId &&
          other.vehicleId == this.vehicleId);
}

class PartVehiclesCompanion extends UpdateCompanion<PartVehicleRow> {
  final Value<String> partId;
  final Value<String> vehicleId;
  final Value<int> rowid;
  const PartVehiclesCompanion({
    this.partId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PartVehiclesCompanion.insert({
    required String partId,
    required String vehicleId,
    this.rowid = const Value.absent(),
  }) : partId = Value(partId),
       vehicleId = Value(vehicleId);
  static Insertable<PartVehicleRow> custom({
    Expression<String>? partId,
    Expression<String>? vehicleId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (partId != null) 'part_id': partId,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PartVehiclesCompanion copyWith({
    Value<String>? partId,
    Value<String>? vehicleId,
    Value<int>? rowid,
  }) {
    return PartVehiclesCompanion(
      partId: partId ?? this.partId,
      vehicleId: vehicleId ?? this.vehicleId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (partId.present) {
      map['part_id'] = Variable<String>(partId.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartVehiclesCompanion(')
          ..write('partId: $partId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PartOrdersTable extends PartOrders
    with TableInfo<$PartOrdersTable, PartOrderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partIdMeta = const VerificationMeta('partId');
  @override
  late final GeneratedColumn<String> partId = GeneratedColumn<String>(
    'part_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _partNameMeta = const VerificationMeta(
    'partName',
  );
  @override
  late final GeneratedColumn<String> partName = GeneratedColumn<String>(
    'part_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ea'),
  );
  static const VerificationMeta _vendorMeta = const VerificationMeta('vendor');
  @override
  late final GeneratedColumn<String> vendor = GeneratedColumn<String>(
    'vendor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceCentsMeta = const VerificationMeta(
    'priceCents',
  );
  @override
  late final GeneratedColumn<int> priceCents = GeneratedColumn<int>(
    'price_cents',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _orderedOnMeta = const VerificationMeta(
    'orderedOn',
  );
  @override
  late final GeneratedColumn<DateTime> orderedOn = GeneratedColumn<DateTime>(
    'ordered_on',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedOnMeta = const VerificationMeta(
    'expectedOn',
  );
  @override
  late final GeneratedColumn<DateTime> expectedOn = GeneratedColumn<DateTime>(
    'expected_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receivedOnMeta = const VerificationMeta(
    'receivedOn',
  );
  @override
  late final GeneratedColumn<DateTime> receivedOn = GeneratedColumn<DateTime>(
    'received_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    partId,
    partName,
    quantity,
    unit,
    vendor,
    priceCents,
    orderedOn,
    expectedOn,
    receivedOn,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'part_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<PartOrderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('part_id')) {
      context.handle(
        _partIdMeta,
        partId.isAcceptableOrUnknown(data['part_id']!, _partIdMeta),
      );
    }
    if (data.containsKey('part_name')) {
      context.handle(
        _partNameMeta,
        partName.isAcceptableOrUnknown(data['part_name']!, _partNameMeta),
      );
    } else if (isInserting) {
      context.missing(_partNameMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('vendor')) {
      context.handle(
        _vendorMeta,
        vendor.isAcceptableOrUnknown(data['vendor']!, _vendorMeta),
      );
    }
    if (data.containsKey('price_cents')) {
      context.handle(
        _priceCentsMeta,
        priceCents.isAcceptableOrUnknown(data['price_cents']!, _priceCentsMeta),
      );
    }
    if (data.containsKey('ordered_on')) {
      context.handle(
        _orderedOnMeta,
        orderedOn.isAcceptableOrUnknown(data['ordered_on']!, _orderedOnMeta),
      );
    } else if (isInserting) {
      context.missing(_orderedOnMeta);
    }
    if (data.containsKey('expected_on')) {
      context.handle(
        _expectedOnMeta,
        expectedOn.isAcceptableOrUnknown(data['expected_on']!, _expectedOnMeta),
      );
    }
    if (data.containsKey('received_on')) {
      context.handle(
        _receivedOnMeta,
        receivedOn.isAcceptableOrUnknown(data['received_on']!, _receivedOnMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PartOrderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PartOrderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      partId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_id'],
      ),
      partName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_name'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      vendor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vendor'],
      ),
      priceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_cents'],
      ),
      orderedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ordered_on'],
      )!,
      expectedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expected_on'],
      ),
      receivedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}received_on'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $PartOrdersTable createAlias(String alias) {
    return $PartOrdersTable(attachedDatabase, alias);
  }
}

class PartOrderRow extends DataClass implements Insertable<PartOrderRow> {
  final String id;
  final String? partId;
  final String partName;
  final int quantity;
  final String unit;
  final String? vendor;
  final int? priceCents;
  final DateTime orderedOn;
  final DateTime? expectedOn;
  final DateTime? receivedOn;

  /// `OrderStatus.name`.
  final String status;
  final String? notes;
  const PartOrderRow({
    required this.id,
    this.partId,
    required this.partName,
    required this.quantity,
    required this.unit,
    this.vendor,
    this.priceCents,
    required this.orderedOn,
    this.expectedOn,
    this.receivedOn,
    required this.status,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || partId != null) {
      map['part_id'] = Variable<String>(partId);
    }
    map['part_name'] = Variable<String>(partName);
    map['quantity'] = Variable<int>(quantity);
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || vendor != null) {
      map['vendor'] = Variable<String>(vendor);
    }
    if (!nullToAbsent || priceCents != null) {
      map['price_cents'] = Variable<int>(priceCents);
    }
    map['ordered_on'] = Variable<DateTime>(orderedOn);
    if (!nullToAbsent || expectedOn != null) {
      map['expected_on'] = Variable<DateTime>(expectedOn);
    }
    if (!nullToAbsent || receivedOn != null) {
      map['received_on'] = Variable<DateTime>(receivedOn);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  PartOrdersCompanion toCompanion(bool nullToAbsent) {
    return PartOrdersCompanion(
      id: Value(id),
      partId: partId == null && nullToAbsent
          ? const Value.absent()
          : Value(partId),
      partName: Value(partName),
      quantity: Value(quantity),
      unit: Value(unit),
      vendor: vendor == null && nullToAbsent
          ? const Value.absent()
          : Value(vendor),
      priceCents: priceCents == null && nullToAbsent
          ? const Value.absent()
          : Value(priceCents),
      orderedOn: Value(orderedOn),
      expectedOn: expectedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(expectedOn),
      receivedOn: receivedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(receivedOn),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory PartOrderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PartOrderRow(
      id: serializer.fromJson<String>(json['id']),
      partId: serializer.fromJson<String?>(json['partId']),
      partName: serializer.fromJson<String>(json['partName']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      vendor: serializer.fromJson<String?>(json['vendor']),
      priceCents: serializer.fromJson<int?>(json['priceCents']),
      orderedOn: serializer.fromJson<DateTime>(json['orderedOn']),
      expectedOn: serializer.fromJson<DateTime?>(json['expectedOn']),
      receivedOn: serializer.fromJson<DateTime?>(json['receivedOn']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'partId': serializer.toJson<String?>(partId),
      'partName': serializer.toJson<String>(partName),
      'quantity': serializer.toJson<int>(quantity),
      'unit': serializer.toJson<String>(unit),
      'vendor': serializer.toJson<String?>(vendor),
      'priceCents': serializer.toJson<int?>(priceCents),
      'orderedOn': serializer.toJson<DateTime>(orderedOn),
      'expectedOn': serializer.toJson<DateTime?>(expectedOn),
      'receivedOn': serializer.toJson<DateTime?>(receivedOn),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  PartOrderRow copyWith({
    String? id,
    Value<String?> partId = const Value.absent(),
    String? partName,
    int? quantity,
    String? unit,
    Value<String?> vendor = const Value.absent(),
    Value<int?> priceCents = const Value.absent(),
    DateTime? orderedOn,
    Value<DateTime?> expectedOn = const Value.absent(),
    Value<DateTime?> receivedOn = const Value.absent(),
    String? status,
    Value<String?> notes = const Value.absent(),
  }) => PartOrderRow(
    id: id ?? this.id,
    partId: partId.present ? partId.value : this.partId,
    partName: partName ?? this.partName,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    vendor: vendor.present ? vendor.value : this.vendor,
    priceCents: priceCents.present ? priceCents.value : this.priceCents,
    orderedOn: orderedOn ?? this.orderedOn,
    expectedOn: expectedOn.present ? expectedOn.value : this.expectedOn,
    receivedOn: receivedOn.present ? receivedOn.value : this.receivedOn,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
  );
  PartOrderRow copyWithCompanion(PartOrdersCompanion data) {
    return PartOrderRow(
      id: data.id.present ? data.id.value : this.id,
      partId: data.partId.present ? data.partId.value : this.partId,
      partName: data.partName.present ? data.partName.value : this.partName,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      vendor: data.vendor.present ? data.vendor.value : this.vendor,
      priceCents: data.priceCents.present
          ? data.priceCents.value
          : this.priceCents,
      orderedOn: data.orderedOn.present ? data.orderedOn.value : this.orderedOn,
      expectedOn: data.expectedOn.present
          ? data.expectedOn.value
          : this.expectedOn,
      receivedOn: data.receivedOn.present
          ? data.receivedOn.value
          : this.receivedOn,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PartOrderRow(')
          ..write('id: $id, ')
          ..write('partId: $partId, ')
          ..write('partName: $partName, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('vendor: $vendor, ')
          ..write('priceCents: $priceCents, ')
          ..write('orderedOn: $orderedOn, ')
          ..write('expectedOn: $expectedOn, ')
          ..write('receivedOn: $receivedOn, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    partId,
    partName,
    quantity,
    unit,
    vendor,
    priceCents,
    orderedOn,
    expectedOn,
    receivedOn,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PartOrderRow &&
          other.id == this.id &&
          other.partId == this.partId &&
          other.partName == this.partName &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.vendor == this.vendor &&
          other.priceCents == this.priceCents &&
          other.orderedOn == this.orderedOn &&
          other.expectedOn == this.expectedOn &&
          other.receivedOn == this.receivedOn &&
          other.status == this.status &&
          other.notes == this.notes);
}

class PartOrdersCompanion extends UpdateCompanion<PartOrderRow> {
  final Value<String> id;
  final Value<String?> partId;
  final Value<String> partName;
  final Value<int> quantity;
  final Value<String> unit;
  final Value<String?> vendor;
  final Value<int?> priceCents;
  final Value<DateTime> orderedOn;
  final Value<DateTime?> expectedOn;
  final Value<DateTime?> receivedOn;
  final Value<String> status;
  final Value<String?> notes;
  final Value<int> rowid;
  const PartOrdersCompanion({
    this.id = const Value.absent(),
    this.partId = const Value.absent(),
    this.partName = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.vendor = const Value.absent(),
    this.priceCents = const Value.absent(),
    this.orderedOn = const Value.absent(),
    this.expectedOn = const Value.absent(),
    this.receivedOn = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PartOrdersCompanion.insert({
    required String id,
    this.partId = const Value.absent(),
    required String partName,
    required int quantity,
    this.unit = const Value.absent(),
    this.vendor = const Value.absent(),
    this.priceCents = const Value.absent(),
    required DateTime orderedOn,
    this.expectedOn = const Value.absent(),
    this.receivedOn = const Value.absent(),
    required String status,
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       partName = Value(partName),
       quantity = Value(quantity),
       orderedOn = Value(orderedOn),
       status = Value(status);
  static Insertable<PartOrderRow> custom({
    Expression<String>? id,
    Expression<String>? partId,
    Expression<String>? partName,
    Expression<int>? quantity,
    Expression<String>? unit,
    Expression<String>? vendor,
    Expression<int>? priceCents,
    Expression<DateTime>? orderedOn,
    Expression<DateTime>? expectedOn,
    Expression<DateTime>? receivedOn,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (partId != null) 'part_id': partId,
      if (partName != null) 'part_name': partName,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (vendor != null) 'vendor': vendor,
      if (priceCents != null) 'price_cents': priceCents,
      if (orderedOn != null) 'ordered_on': orderedOn,
      if (expectedOn != null) 'expected_on': expectedOn,
      if (receivedOn != null) 'received_on': receivedOn,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PartOrdersCompanion copyWith({
    Value<String>? id,
    Value<String?>? partId,
    Value<String>? partName,
    Value<int>? quantity,
    Value<String>? unit,
    Value<String?>? vendor,
    Value<int?>? priceCents,
    Value<DateTime>? orderedOn,
    Value<DateTime?>? expectedOn,
    Value<DateTime?>? receivedOn,
    Value<String>? status,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return PartOrdersCompanion(
      id: id ?? this.id,
      partId: partId ?? this.partId,
      partName: partName ?? this.partName,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      vendor: vendor ?? this.vendor,
      priceCents: priceCents ?? this.priceCents,
      orderedOn: orderedOn ?? this.orderedOn,
      expectedOn: expectedOn ?? this.expectedOn,
      receivedOn: receivedOn ?? this.receivedOn,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (partId.present) {
      map['part_id'] = Variable<String>(partId.value);
    }
    if (partName.present) {
      map['part_name'] = Variable<String>(partName.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (vendor.present) {
      map['vendor'] = Variable<String>(vendor.value);
    }
    if (priceCents.present) {
      map['price_cents'] = Variable<int>(priceCents.value);
    }
    if (orderedOn.present) {
      map['ordered_on'] = Variable<DateTime>(orderedOn.value);
    }
    if (expectedOn.present) {
      map['expected_on'] = Variable<DateTime>(expectedOn.value);
    }
    if (receivedOn.present) {
      map['received_on'] = Variable<DateTime>(receivedOn.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartOrdersCompanion(')
          ..write('id: $id, ')
          ..write('partId: $partId, ')
          ..write('partName: $partName, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('vendor: $vendor, ')
          ..write('priceCents: $priceCents, ')
          ..write('orderedOn: $orderedOn, ')
          ..write('expectedOn: $expectedOn, ')
          ..write('receivedOn: $receivedOn, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecallsTable extends Recalls with TableInfo<$RecallsTable, RecallRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecallsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _campaignIdMeta = const VerificationMeta(
    'campaignId',
  );
  @override
  late final GeneratedColumn<String> campaignId = GeneratedColumn<String>(
    'campaign_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<RecallStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<RecallStatus>($RecallsTable.$converterstatus);
  static const VerificationMeta _reportedOnMeta = const VerificationMeta(
    'reportedOn',
  );
  @override
  late final GeneratedColumn<DateTime> reportedOn = GeneratedColumn<DateTime>(
    'reported_on',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _componentMeta = const VerificationMeta(
    'component',
  );
  @override
  late final GeneratedColumn<String> component = GeneratedColumn<String>(
    'component',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _consequenceMeta = const VerificationMeta(
    'consequence',
  );
  @override
  late final GeneratedColumn<String> consequence = GeneratedColumn<String>(
    'consequence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remedyMeta = const VerificationMeta('remedy');
  @override
  late final GeneratedColumn<String> remedy = GeneratedColumn<String>(
    'remedy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parkItMeta = const VerificationMeta('parkIt');
  @override
  late final GeneratedColumn<bool> parkIt = GeneratedColumn<bool>(
    'park_it',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("park_it" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _parkOutsideMeta = const VerificationMeta(
    'parkOutside',
  );
  @override
  late final GeneratedColumn<bool> parkOutside = GeneratedColumn<bool>(
    'park_outside',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("park_outside" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    campaignId,
    vehicleId,
    summary,
    status,
    reportedOn,
    component,
    consequence,
    remedy,
    parkIt,
    parkOutside,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recalls';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecallRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('campaign_id')) {
      context.handle(
        _campaignIdMeta,
        campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta),
      );
    } else if (isInserting) {
      context.missing(_campaignIdMeta);
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    } else if (isInserting) {
      context.missing(_summaryMeta);
    }
    if (data.containsKey('reported_on')) {
      context.handle(
        _reportedOnMeta,
        reportedOn.isAcceptableOrUnknown(data['reported_on']!, _reportedOnMeta),
      );
    }
    if (data.containsKey('component')) {
      context.handle(
        _componentMeta,
        component.isAcceptableOrUnknown(data['component']!, _componentMeta),
      );
    }
    if (data.containsKey('consequence')) {
      context.handle(
        _consequenceMeta,
        consequence.isAcceptableOrUnknown(
          data['consequence']!,
          _consequenceMeta,
        ),
      );
    }
    if (data.containsKey('remedy')) {
      context.handle(
        _remedyMeta,
        remedy.isAcceptableOrUnknown(data['remedy']!, _remedyMeta),
      );
    }
    if (data.containsKey('park_it')) {
      context.handle(
        _parkItMeta,
        parkIt.isAcceptableOrUnknown(data['park_it']!, _parkItMeta),
      );
    }
    if (data.containsKey('park_outside')) {
      context.handle(
        _parkOutsideMeta,
        parkOutside.isAcceptableOrUnknown(
          data['park_outside']!,
          _parkOutsideMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {campaignId, vehicleId};
  @override
  RecallRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecallRow(
      campaignId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}campaign_id'],
      )!,
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      status: $RecallsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      reportedOn: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reported_on'],
      ),
      component: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}component'],
      ),
      consequence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consequence'],
      ),
      remedy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remedy'],
      ),
      parkIt: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}park_it'],
      )!,
      parkOutside: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}park_outside'],
      )!,
    );
  }

  @override
  $RecallsTable createAlias(String alias) {
    return $RecallsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<RecallStatus, String, String> $converterstatus =
      const EnumNameConverter<RecallStatus>(RecallStatus.values);
}

class RecallRow extends DataClass implements Insertable<RecallRow> {
  final String campaignId;
  final String vehicleId;
  final String summary;
  final RecallStatus status;
  final DateTime? reportedOn;
  final String? component;
  final String? consequence;
  final String? remedy;
  final bool parkIt;
  final bool parkOutside;
  const RecallRow({
    required this.campaignId,
    required this.vehicleId,
    required this.summary,
    required this.status,
    this.reportedOn,
    this.component,
    this.consequence,
    this.remedy,
    required this.parkIt,
    required this.parkOutside,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['campaign_id'] = Variable<String>(campaignId);
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['summary'] = Variable<String>(summary);
    {
      map['status'] = Variable<String>(
        $RecallsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || reportedOn != null) {
      map['reported_on'] = Variable<DateTime>(reportedOn);
    }
    if (!nullToAbsent || component != null) {
      map['component'] = Variable<String>(component);
    }
    if (!nullToAbsent || consequence != null) {
      map['consequence'] = Variable<String>(consequence);
    }
    if (!nullToAbsent || remedy != null) {
      map['remedy'] = Variable<String>(remedy);
    }
    map['park_it'] = Variable<bool>(parkIt);
    map['park_outside'] = Variable<bool>(parkOutside);
    return map;
  }

  RecallsCompanion toCompanion(bool nullToAbsent) {
    return RecallsCompanion(
      campaignId: Value(campaignId),
      vehicleId: Value(vehicleId),
      summary: Value(summary),
      status: Value(status),
      reportedOn: reportedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(reportedOn),
      component: component == null && nullToAbsent
          ? const Value.absent()
          : Value(component),
      consequence: consequence == null && nullToAbsent
          ? const Value.absent()
          : Value(consequence),
      remedy: remedy == null && nullToAbsent
          ? const Value.absent()
          : Value(remedy),
      parkIt: Value(parkIt),
      parkOutside: Value(parkOutside),
    );
  }

  factory RecallRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecallRow(
      campaignId: serializer.fromJson<String>(json['campaignId']),
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      summary: serializer.fromJson<String>(json['summary']),
      status: $RecallsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      reportedOn: serializer.fromJson<DateTime?>(json['reportedOn']),
      component: serializer.fromJson<String?>(json['component']),
      consequence: serializer.fromJson<String?>(json['consequence']),
      remedy: serializer.fromJson<String?>(json['remedy']),
      parkIt: serializer.fromJson<bool>(json['parkIt']),
      parkOutside: serializer.fromJson<bool>(json['parkOutside']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'campaignId': serializer.toJson<String>(campaignId),
      'vehicleId': serializer.toJson<String>(vehicleId),
      'summary': serializer.toJson<String>(summary),
      'status': serializer.toJson<String>(
        $RecallsTable.$converterstatus.toJson(status),
      ),
      'reportedOn': serializer.toJson<DateTime?>(reportedOn),
      'component': serializer.toJson<String?>(component),
      'consequence': serializer.toJson<String?>(consequence),
      'remedy': serializer.toJson<String?>(remedy),
      'parkIt': serializer.toJson<bool>(parkIt),
      'parkOutside': serializer.toJson<bool>(parkOutside),
    };
  }

  RecallRow copyWith({
    String? campaignId,
    String? vehicleId,
    String? summary,
    RecallStatus? status,
    Value<DateTime?> reportedOn = const Value.absent(),
    Value<String?> component = const Value.absent(),
    Value<String?> consequence = const Value.absent(),
    Value<String?> remedy = const Value.absent(),
    bool? parkIt,
    bool? parkOutside,
  }) => RecallRow(
    campaignId: campaignId ?? this.campaignId,
    vehicleId: vehicleId ?? this.vehicleId,
    summary: summary ?? this.summary,
    status: status ?? this.status,
    reportedOn: reportedOn.present ? reportedOn.value : this.reportedOn,
    component: component.present ? component.value : this.component,
    consequence: consequence.present ? consequence.value : this.consequence,
    remedy: remedy.present ? remedy.value : this.remedy,
    parkIt: parkIt ?? this.parkIt,
    parkOutside: parkOutside ?? this.parkOutside,
  );
  RecallRow copyWithCompanion(RecallsCompanion data) {
    return RecallRow(
      campaignId: data.campaignId.present
          ? data.campaignId.value
          : this.campaignId,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      summary: data.summary.present ? data.summary.value : this.summary,
      status: data.status.present ? data.status.value : this.status,
      reportedOn: data.reportedOn.present
          ? data.reportedOn.value
          : this.reportedOn,
      component: data.component.present ? data.component.value : this.component,
      consequence: data.consequence.present
          ? data.consequence.value
          : this.consequence,
      remedy: data.remedy.present ? data.remedy.value : this.remedy,
      parkIt: data.parkIt.present ? data.parkIt.value : this.parkIt,
      parkOutside: data.parkOutside.present
          ? data.parkOutside.value
          : this.parkOutside,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecallRow(')
          ..write('campaignId: $campaignId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('summary: $summary, ')
          ..write('status: $status, ')
          ..write('reportedOn: $reportedOn, ')
          ..write('component: $component, ')
          ..write('consequence: $consequence, ')
          ..write('remedy: $remedy, ')
          ..write('parkIt: $parkIt, ')
          ..write('parkOutside: $parkOutside')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    campaignId,
    vehicleId,
    summary,
    status,
    reportedOn,
    component,
    consequence,
    remedy,
    parkIt,
    parkOutside,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecallRow &&
          other.campaignId == this.campaignId &&
          other.vehicleId == this.vehicleId &&
          other.summary == this.summary &&
          other.status == this.status &&
          other.reportedOn == this.reportedOn &&
          other.component == this.component &&
          other.consequence == this.consequence &&
          other.remedy == this.remedy &&
          other.parkIt == this.parkIt &&
          other.parkOutside == this.parkOutside);
}

class RecallsCompanion extends UpdateCompanion<RecallRow> {
  final Value<String> campaignId;
  final Value<String> vehicleId;
  final Value<String> summary;
  final Value<RecallStatus> status;
  final Value<DateTime?> reportedOn;
  final Value<String?> component;
  final Value<String?> consequence;
  final Value<String?> remedy;
  final Value<bool> parkIt;
  final Value<bool> parkOutside;
  final Value<int> rowid;
  const RecallsCompanion({
    this.campaignId = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.summary = const Value.absent(),
    this.status = const Value.absent(),
    this.reportedOn = const Value.absent(),
    this.component = const Value.absent(),
    this.consequence = const Value.absent(),
    this.remedy = const Value.absent(),
    this.parkIt = const Value.absent(),
    this.parkOutside = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecallsCompanion.insert({
    required String campaignId,
    required String vehicleId,
    required String summary,
    required RecallStatus status,
    this.reportedOn = const Value.absent(),
    this.component = const Value.absent(),
    this.consequence = const Value.absent(),
    this.remedy = const Value.absent(),
    this.parkIt = const Value.absent(),
    this.parkOutside = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : campaignId = Value(campaignId),
       vehicleId = Value(vehicleId),
       summary = Value(summary),
       status = Value(status);
  static Insertable<RecallRow> custom({
    Expression<String>? campaignId,
    Expression<String>? vehicleId,
    Expression<String>? summary,
    Expression<String>? status,
    Expression<DateTime>? reportedOn,
    Expression<String>? component,
    Expression<String>? consequence,
    Expression<String>? remedy,
    Expression<bool>? parkIt,
    Expression<bool>? parkOutside,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (campaignId != null) 'campaign_id': campaignId,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (summary != null) 'summary': summary,
      if (status != null) 'status': status,
      if (reportedOn != null) 'reported_on': reportedOn,
      if (component != null) 'component': component,
      if (consequence != null) 'consequence': consequence,
      if (remedy != null) 'remedy': remedy,
      if (parkIt != null) 'park_it': parkIt,
      if (parkOutside != null) 'park_outside': parkOutside,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecallsCompanion copyWith({
    Value<String>? campaignId,
    Value<String>? vehicleId,
    Value<String>? summary,
    Value<RecallStatus>? status,
    Value<DateTime?>? reportedOn,
    Value<String?>? component,
    Value<String?>? consequence,
    Value<String?>? remedy,
    Value<bool>? parkIt,
    Value<bool>? parkOutside,
    Value<int>? rowid,
  }) {
    return RecallsCompanion(
      campaignId: campaignId ?? this.campaignId,
      vehicleId: vehicleId ?? this.vehicleId,
      summary: summary ?? this.summary,
      status: status ?? this.status,
      reportedOn: reportedOn ?? this.reportedOn,
      component: component ?? this.component,
      consequence: consequence ?? this.consequence,
      remedy: remedy ?? this.remedy,
      parkIt: parkIt ?? this.parkIt,
      parkOutside: parkOutside ?? this.parkOutside,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (campaignId.present) {
      map['campaign_id'] = Variable<String>(campaignId.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $RecallsTable.$converterstatus.toSql(status.value),
      );
    }
    if (reportedOn.present) {
      map['reported_on'] = Variable<DateTime>(reportedOn.value);
    }
    if (component.present) {
      map['component'] = Variable<String>(component.value);
    }
    if (consequence.present) {
      map['consequence'] = Variable<String>(consequence.value);
    }
    if (remedy.present) {
      map['remedy'] = Variable<String>(remedy.value);
    }
    if (parkIt.present) {
      map['park_it'] = Variable<bool>(parkIt.value);
    }
    if (parkOutside.present) {
      map['park_outside'] = Variable<bool>(parkOutside.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecallsCompanion(')
          ..write('campaignId: $campaignId, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('summary: $summary, ')
          ..write('status: $status, ')
          ..write('reportedOn: $reportedOn, ')
          ..write('component: $component, ')
          ..write('consequence: $consequence, ')
          ..write('remedy: $remedy, ')
          ..write('parkIt: $parkIt, ')
          ..write('parkOutside: $parkOutside, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecallChecksTable extends RecallChecks
    with TableInfo<$RecallChecksTable, RecallCheckRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecallChecksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta(
    'vehicleId',
  );
  @override
  late final GeneratedColumn<String> vehicleId = GeneratedColumn<String>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vehicles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _checkedAtMeta = const VerificationMeta(
    'checkedAt',
  );
  @override
  late final GeneratedColumn<DateTime> checkedAt = GeneratedColumn<DateTime>(
    'checked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [vehicleId, checkedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recall_checks';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecallCheckRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('vehicle_id')) {
      context.handle(
        _vehicleIdMeta,
        vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('checked_at')) {
      context.handle(
        _checkedAtMeta,
        checkedAt.isAcceptableOrUnknown(data['checked_at']!, _checkedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_checkedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {vehicleId};
  @override
  RecallCheckRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecallCheckRow(
      vehicleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vehicle_id'],
      )!,
      checkedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}checked_at'],
      )!,
    );
  }

  @override
  $RecallChecksTable createAlias(String alias) {
    return $RecallChecksTable(attachedDatabase, alias);
  }
}

class RecallCheckRow extends DataClass implements Insertable<RecallCheckRow> {
  final String vehicleId;
  final DateTime checkedAt;
  const RecallCheckRow({required this.vehicleId, required this.checkedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['vehicle_id'] = Variable<String>(vehicleId);
    map['checked_at'] = Variable<DateTime>(checkedAt);
    return map;
  }

  RecallChecksCompanion toCompanion(bool nullToAbsent) {
    return RecallChecksCompanion(
      vehicleId: Value(vehicleId),
      checkedAt: Value(checkedAt),
    );
  }

  factory RecallCheckRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecallCheckRow(
      vehicleId: serializer.fromJson<String>(json['vehicleId']),
      checkedAt: serializer.fromJson<DateTime>(json['checkedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'vehicleId': serializer.toJson<String>(vehicleId),
      'checkedAt': serializer.toJson<DateTime>(checkedAt),
    };
  }

  RecallCheckRow copyWith({String? vehicleId, DateTime? checkedAt}) =>
      RecallCheckRow(
        vehicleId: vehicleId ?? this.vehicleId,
        checkedAt: checkedAt ?? this.checkedAt,
      );
  RecallCheckRow copyWithCompanion(RecallChecksCompanion data) {
    return RecallCheckRow(
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      checkedAt: data.checkedAt.present ? data.checkedAt.value : this.checkedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecallCheckRow(')
          ..write('vehicleId: $vehicleId, ')
          ..write('checkedAt: $checkedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(vehicleId, checkedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecallCheckRow &&
          other.vehicleId == this.vehicleId &&
          other.checkedAt == this.checkedAt);
}

class RecallChecksCompanion extends UpdateCompanion<RecallCheckRow> {
  final Value<String> vehicleId;
  final Value<DateTime> checkedAt;
  final Value<int> rowid;
  const RecallChecksCompanion({
    this.vehicleId = const Value.absent(),
    this.checkedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecallChecksCompanion.insert({
    required String vehicleId,
    required DateTime checkedAt,
    this.rowid = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       checkedAt = Value(checkedAt);
  static Insertable<RecallCheckRow> custom({
    Expression<String>? vehicleId,
    Expression<DateTime>? checkedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (checkedAt != null) 'checked_at': checkedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecallChecksCompanion copyWith({
    Value<String>? vehicleId,
    Value<DateTime>? checkedAt,
    Value<int>? rowid,
  }) {
    return RecallChecksCompanion(
      vehicleId: vehicleId ?? this.vehicleId,
      checkedAt: checkedAt ?? this.checkedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<String>(vehicleId.value);
    }
    if (checkedAt.present) {
      map['checked_at'] = Variable<DateTime>(checkedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecallChecksCompanion(')
          ..write('vehicleId: $vehicleId, ')
          ..write('checkedAt: $checkedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GuidesTable extends Guides with TableInfo<$GuidesTable, GuideRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GuidesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _kickerMeta = const VerificationMeta('kicker');
  @override
  late final GeneratedColumn<String> kicker = GeneratedColumn<String>(
    'kicker',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<GuideDifficulty, String>
  difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<GuideDifficulty>($GuidesTable.$converterdifficulty);
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    kicker,
    difficulty,
    durationMinutes,
    body,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'guides';
  @override
  VerificationContext validateIntegrity(
    Insertable<GuideRow> instance, {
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
    if (data.containsKey('kicker')) {
      context.handle(
        _kickerMeta,
        kicker.isAcceptableOrUnknown(data['kicker']!, _kickerMeta),
      );
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationMinutesMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GuideRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GuideRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      kicker: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kicker'],
      ),
      difficulty: $GuidesTable.$converterdifficulty.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}difficulty'],
        )!,
      ),
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
    );
  }

  @override
  $GuidesTable createAlias(String alias) {
    return $GuidesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<GuideDifficulty, String, String>
  $converterdifficulty = const EnumNameConverter<GuideDifficulty>(
    GuideDifficulty.values,
  );
}

class GuideRow extends DataClass implements Insertable<GuideRow> {
  final String id;
  final String title;
  final String? kicker;
  final GuideDifficulty difficulty;
  final int durationMinutes;
  final String body;
  const GuideRow({
    required this.id,
    required this.title,
    this.kicker,
    required this.difficulty,
    required this.durationMinutes,
    required this.body,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || kicker != null) {
      map['kicker'] = Variable<String>(kicker);
    }
    {
      map['difficulty'] = Variable<String>(
        $GuidesTable.$converterdifficulty.toSql(difficulty),
      );
    }
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['body'] = Variable<String>(body);
    return map;
  }

  GuidesCompanion toCompanion(bool nullToAbsent) {
    return GuidesCompanion(
      id: Value(id),
      title: Value(title),
      kicker: kicker == null && nullToAbsent
          ? const Value.absent()
          : Value(kicker),
      difficulty: Value(difficulty),
      durationMinutes: Value(durationMinutes),
      body: Value(body),
    );
  }

  factory GuideRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GuideRow(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      kicker: serializer.fromJson<String?>(json['kicker']),
      difficulty: $GuidesTable.$converterdifficulty.fromJson(
        serializer.fromJson<String>(json['difficulty']),
      ),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      body: serializer.fromJson<String>(json['body']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'kicker': serializer.toJson<String?>(kicker),
      'difficulty': serializer.toJson<String>(
        $GuidesTable.$converterdifficulty.toJson(difficulty),
      ),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'body': serializer.toJson<String>(body),
    };
  }

  GuideRow copyWith({
    String? id,
    String? title,
    Value<String?> kicker = const Value.absent(),
    GuideDifficulty? difficulty,
    int? durationMinutes,
    String? body,
  }) => GuideRow(
    id: id ?? this.id,
    title: title ?? this.title,
    kicker: kicker.present ? kicker.value : this.kicker,
    difficulty: difficulty ?? this.difficulty,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    body: body ?? this.body,
  );
  GuideRow copyWithCompanion(GuidesCompanion data) {
    return GuideRow(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      kicker: data.kicker.present ? data.kicker.value : this.kicker,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      body: data.body.present ? data.body.value : this.body,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GuideRow(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('kicker: $kicker, ')
          ..write('difficulty: $difficulty, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('body: $body')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, kicker, difficulty, durationMinutes, body);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GuideRow &&
          other.id == this.id &&
          other.title == this.title &&
          other.kicker == this.kicker &&
          other.difficulty == this.difficulty &&
          other.durationMinutes == this.durationMinutes &&
          other.body == this.body);
}

class GuidesCompanion extends UpdateCompanion<GuideRow> {
  final Value<String> id;
  final Value<String> title;
  final Value<String?> kicker;
  final Value<GuideDifficulty> difficulty;
  final Value<int> durationMinutes;
  final Value<String> body;
  final Value<int> rowid;
  const GuidesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.kicker = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.body = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GuidesCompanion.insert({
    required String id,
    required String title,
    this.kicker = const Value.absent(),
    required GuideDifficulty difficulty,
    required int durationMinutes,
    required String body,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       difficulty = Value(difficulty),
       durationMinutes = Value(durationMinutes),
       body = Value(body);
  static Insertable<GuideRow> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? kicker,
    Expression<String>? difficulty,
    Expression<int>? durationMinutes,
    Expression<String>? body,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (kicker != null) 'kicker': kicker,
      if (difficulty != null) 'difficulty': difficulty,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (body != null) 'body': body,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GuidesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String?>? kicker,
    Value<GuideDifficulty>? difficulty,
    Value<int>? durationMinutes,
    Value<String>? body,
    Value<int>? rowid,
  }) {
    return GuidesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      kicker: kicker ?? this.kicker,
      difficulty: difficulty ?? this.difficulty,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      body: body ?? this.body,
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
    if (kicker.present) {
      map['kicker'] = Variable<String>(kicker.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(
        $GuidesTable.$converterdifficulty.toSql(difficulty.value),
      );
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GuidesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('kicker: $kicker, ')
          ..write('difficulty: $difficulty, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('body: $body, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedGuidesTable extends SavedGuides
    with TableInfo<$SavedGuidesTable, SavedGuideRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedGuidesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _guideIdMeta = const VerificationMeta(
    'guideId',
  );
  @override
  late final GeneratedColumn<String> guideId = GeneratedColumn<String>(
    'guide_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [guideId, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_guides';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedGuideRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('guide_id')) {
      context.handle(
        _guideIdMeta,
        guideId.isAcceptableOrUnknown(data['guide_id']!, _guideIdMeta),
      );
    } else if (isInserting) {
      context.missing(_guideIdMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {guideId};
  @override
  SavedGuideRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedGuideRow(
      guideId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}guide_id'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $SavedGuidesTable createAlias(String alias) {
    return $SavedGuidesTable(attachedDatabase, alias);
  }
}

class SavedGuideRow extends DataClass implements Insertable<SavedGuideRow> {
  final String guideId;
  final DateTime savedAt;
  const SavedGuideRow({required this.guideId, required this.savedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['guide_id'] = Variable<String>(guideId);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  SavedGuidesCompanion toCompanion(bool nullToAbsent) {
    return SavedGuidesCompanion(
      guideId: Value(guideId),
      savedAt: Value(savedAt),
    );
  }

  factory SavedGuideRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedGuideRow(
      guideId: serializer.fromJson<String>(json['guideId']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'guideId': serializer.toJson<String>(guideId),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  SavedGuideRow copyWith({String? guideId, DateTime? savedAt}) => SavedGuideRow(
    guideId: guideId ?? this.guideId,
    savedAt: savedAt ?? this.savedAt,
  );
  SavedGuideRow copyWithCompanion(SavedGuidesCompanion data) {
    return SavedGuideRow(
      guideId: data.guideId.present ? data.guideId.value : this.guideId,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedGuideRow(')
          ..write('guideId: $guideId, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(guideId, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedGuideRow &&
          other.guideId == this.guideId &&
          other.savedAt == this.savedAt);
}

class SavedGuidesCompanion extends UpdateCompanion<SavedGuideRow> {
  final Value<String> guideId;
  final Value<DateTime> savedAt;
  final Value<int> rowid;
  const SavedGuidesCompanion({
    this.guideId = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SavedGuidesCompanion.insert({
    required String guideId,
    required DateTime savedAt,
    this.rowid = const Value.absent(),
  }) : guideId = Value(guideId),
       savedAt = Value(savedAt);
  static Insertable<SavedGuideRow> custom({
    Expression<String>? guideId,
    Expression<DateTime>? savedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (guideId != null) 'guide_id': guideId,
      if (savedAt != null) 'saved_at': savedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SavedGuidesCompanion copyWith({
    Value<String>? guideId,
    Value<DateTime>? savedAt,
    Value<int>? rowid,
  }) {
    return SavedGuidesCompanion(
      guideId: guideId ?? this.guideId,
      savedAt: savedAt ?? this.savedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (guideId.present) {
      map['guide_id'] = Variable<String>(guideId.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedGuidesCompanion(')
          ..write('guideId: $guideId, ')
          ..write('savedAt: $savedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderLogTable extends ReminderLog
    with TableInfo<$ReminderLogTable, ReminderLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fireAtMeta = const VerificationMeta('fireAt');
  @override
  late final GeneratedColumn<DateTime> fireAt = GeneratedColumn<DateTime>(
    'fire_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, fireAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('fire_at')) {
      context.handle(
        _fireAtMeta,
        fireAt.isAcceptableOrUnknown(data['fire_at']!, _fireAtMeta),
      );
    } else if (isInserting) {
      context.missing(_fireAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  ReminderLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderLogRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      fireAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fire_at'],
      )!,
    );
  }

  @override
  $ReminderLogTable createAlias(String alias) {
    return $ReminderLogTable(attachedDatabase, alias);
  }
}

class ReminderLogRow extends DataClass implements Insertable<ReminderLogRow> {
  final String key;
  final DateTime fireAt;
  const ReminderLogRow({required this.key, required this.fireAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['fire_at'] = Variable<DateTime>(fireAt);
    return map;
  }

  ReminderLogCompanion toCompanion(bool nullToAbsent) {
    return ReminderLogCompanion(key: Value(key), fireAt: Value(fireAt));
  }

  factory ReminderLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderLogRow(
      key: serializer.fromJson<String>(json['key']),
      fireAt: serializer.fromJson<DateTime>(json['fireAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'fireAt': serializer.toJson<DateTime>(fireAt),
    };
  }

  ReminderLogRow copyWith({String? key, DateTime? fireAt}) =>
      ReminderLogRow(key: key ?? this.key, fireAt: fireAt ?? this.fireAt);
  ReminderLogRow copyWithCompanion(ReminderLogCompanion data) {
    return ReminderLogRow(
      key: data.key.present ? data.key.value : this.key,
      fireAt: data.fireAt.present ? data.fireAt.value : this.fireAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderLogRow(')
          ..write('key: $key, ')
          ..write('fireAt: $fireAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, fireAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderLogRow &&
          other.key == this.key &&
          other.fireAt == this.fireAt);
}

class ReminderLogCompanion extends UpdateCompanion<ReminderLogRow> {
  final Value<String> key;
  final Value<DateTime> fireAt;
  final Value<int> rowid;
  const ReminderLogCompanion({
    this.key = const Value.absent(),
    this.fireAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderLogCompanion.insert({
    required String key,
    required DateTime fireAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       fireAt = Value(fireAt);
  static Insertable<ReminderLogRow> custom({
    Expression<String>? key,
    Expression<DateTime>? fireAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (fireAt != null) 'fire_at': fireAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderLogCompanion copyWith({
    Value<String>? key,
    Value<DateTime>? fireAt,
    Value<int>? rowid,
  }) {
    return ReminderLogCompanion(
      key: key ?? this.key,
      fireAt: fireAt ?? this.fireAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (fireAt.present) {
      map['fire_at'] = Variable<DateTime>(fireAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderLogCompanion(')
          ..write('key: $key, ')
          ..write('fireAt: $fireAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $OdometerReadingsTable odometerReadings = $OdometerReadingsTable(
    this,
  );
  late final $ModsTable mods = $ModsTable(this);
  late final $ModTemplatesTable modTemplates = $ModTemplatesTable(this);
  late final $ServiceItemsTable serviceItems = $ServiceItemsTable(this);
  late final $ServiceItemPartsTable serviceItemParts = $ServiceItemPartsTable(
    this,
  );
  late final $ServiceLogEntriesTable serviceLogEntries =
      $ServiceLogEntriesTable(this);
  late final $ServiceLogItemsTable serviceLogItems = $ServiceLogItemsTable(
    this,
  );
  late final $ServiceLogReceiptsTable serviceLogReceipts =
      $ServiceLogReceiptsTable(this);
  late final $PartsTable parts = $PartsTable(this);
  late final $PartVehiclesTable partVehicles = $PartVehiclesTable(this);
  late final $PartOrdersTable partOrders = $PartOrdersTable(this);
  late final $RecallsTable recalls = $RecallsTable(this);
  late final $RecallChecksTable recallChecks = $RecallChecksTable(this);
  late final $GuidesTable guides = $GuidesTable(this);
  late final $SavedGuidesTable savedGuides = $SavedGuidesTable(this);
  late final $ReminderLogTable reminderLog = $ReminderLogTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    users,
    vehicles,
    odometerReadings,
    mods,
    modTemplates,
    serviceItems,
    serviceItemParts,
    serviceLogEntries,
    serviceLogItems,
    serviceLogReceipts,
    parts,
    partVehicles,
    partOrders,
    recalls,
    recallChecks,
    guides,
    savedGuides,
    reminderLog,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('odometer_readings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('mods', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'mods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('mod_templates', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'service_items',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_item_parts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_log_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'service_log_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_log_items', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'service_log_entries',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('service_log_receipts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'parts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('part_vehicles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recalls', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'vehicles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recall_checks', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      required String id,
      required String name,
      Value<String?> email,
      Value<String?> city,
      required UnitSystem unitSystem,
      Value<bool> pushEnabled,
      Value<int> leadDistanceMiles,
      Value<int> leadTimeDays,
      Value<int?> quietHoursStartMinute,
      Value<int?> quietHoursEndMinute,
      Value<int> recallCheckDays,
      Value<int> rowid,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> email,
      Value<String?> city,
      Value<UnitSystem> unitSystem,
      Value<bool> pushEnabled,
      Value<int> leadDistanceMiles,
      Value<int> leadTimeDays,
      Value<int?> quietHoursStartMinute,
      Value<int?> quietHoursEndMinute,
      Value<int> recallCheckDays,
      Value<int> rowid,
    });

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UnitSystem, UnitSystem, String>
  get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get pushEnabled => $composableBuilder(
    column: $table.pushEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leadDistanceMiles => $composableBuilder(
    column: $table.leadDistanceMiles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leadTimeDays => $composableBuilder(
    column: $table.leadTimeDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursStartMinute => $composableBuilder(
    column: $table.quietHoursStartMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursEndMinute => $composableBuilder(
    column: $table.quietHoursEndMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get recallCheckDays => $composableBuilder(
    column: $table.recallCheckDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pushEnabled => $composableBuilder(
    column: $table.pushEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leadDistanceMiles => $composableBuilder(
    column: $table.leadDistanceMiles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leadTimeDays => $composableBuilder(
    column: $table.leadTimeDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursStartMinute => $composableBuilder(
    column: $table.quietHoursStartMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursEndMinute => $composableBuilder(
    column: $table.quietHoursEndMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get recallCheckDays => $composableBuilder(
    column: $table.recallCheckDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UnitSystem, String> get unitSystem =>
      $composableBuilder(
        column: $table.unitSystem,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get pushEnabled => $composableBuilder(
    column: $table.pushEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get leadDistanceMiles => $composableBuilder(
    column: $table.leadDistanceMiles,
    builder: (column) => column,
  );

  GeneratedColumn<int> get leadTimeDays => $composableBuilder(
    column: $table.leadTimeDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursStartMinute => $composableBuilder(
    column: $table.quietHoursStartMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursEndMinute => $composableBuilder(
    column: $table.quietHoursEndMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get recallCheckDays => $composableBuilder(
    column: $table.recallCheckDays,
    builder: (column) => column,
  );
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTable,
          UserRow,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (UserRow, BaseReferences<_$AppDatabase, $UsersTable, UserRow>),
          UserRow,
          PrefetchHooks Function()
        > {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> city = const Value.absent(),
                Value<UnitSystem> unitSystem = const Value.absent(),
                Value<bool> pushEnabled = const Value.absent(),
                Value<int> leadDistanceMiles = const Value.absent(),
                Value<int> leadTimeDays = const Value.absent(),
                Value<int?> quietHoursStartMinute = const Value.absent(),
                Value<int?> quietHoursEndMinute = const Value.absent(),
                Value<int> recallCheckDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                name: name,
                email: email,
                city: city,
                unitSystem: unitSystem,
                pushEnabled: pushEnabled,
                leadDistanceMiles: leadDistanceMiles,
                leadTimeDays: leadTimeDays,
                quietHoursStartMinute: quietHoursStartMinute,
                quietHoursEndMinute: quietHoursEndMinute,
                recallCheckDays: recallCheckDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> email = const Value.absent(),
                Value<String?> city = const Value.absent(),
                required UnitSystem unitSystem,
                Value<bool> pushEnabled = const Value.absent(),
                Value<int> leadDistanceMiles = const Value.absent(),
                Value<int> leadTimeDays = const Value.absent(),
                Value<int?> quietHoursStartMinute = const Value.absent(),
                Value<int?> quietHoursEndMinute = const Value.absent(),
                Value<int> recallCheckDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                name: name,
                email: email,
                city: city,
                unitSystem: unitSystem,
                pushEnabled: pushEnabled,
                leadDistanceMiles: leadDistanceMiles,
                leadTimeDays: leadTimeDays,
                quietHoursStartMinute: quietHoursStartMinute,
                quietHoursEndMinute: quietHoursEndMinute,
                recallCheckDays: recallCheckDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTable,
      UserRow,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (UserRow, BaseReferences<_$AppDatabase, $UsersTable, UserRow>),
      UserRow,
      PrefetchHooks Function()
    >;
typedef $$VehiclesTableCreateCompanionBuilder =
    VehiclesCompanion Function({
      required String id,
      required String vin,
      required int year,
      required String make,
      required String model,
      Value<String?> trim,
      required Powertrain powertrain,
      Value<String?> engine,
      Value<String?> output,
      Value<String?> transmission,
      Value<String?> oilSpec,
      Value<String?> coolant,
      Value<String?> tires,
      Value<int?> pressureFront,
      Value<int?> pressureRear,
      required int odometerMiles,
      required OdometerSource odometerSource,
      Value<DateTime?> lastSync,
      Value<String?> plate,
      Value<int> rowid,
    });
typedef $$VehiclesTableUpdateCompanionBuilder =
    VehiclesCompanion Function({
      Value<String> id,
      Value<String> vin,
      Value<int> year,
      Value<String> make,
      Value<String> model,
      Value<String?> trim,
      Value<Powertrain> powertrain,
      Value<String?> engine,
      Value<String?> output,
      Value<String?> transmission,
      Value<String?> oilSpec,
      Value<String?> coolant,
      Value<String?> tires,
      Value<int?> pressureFront,
      Value<int?> pressureRear,
      Value<int> odometerMiles,
      Value<OdometerSource> odometerSource,
      Value<DateTime?> lastSync,
      Value<String?> plate,
      Value<int> rowid,
    });

final class $$VehiclesTableReferences
    extends BaseReferences<_$AppDatabase, $VehiclesTable, VehicleRow> {
  $$VehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OdometerReadingsTable, List<OdometerReadingRow>>
  _odometerReadingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.odometerReadings,
    aliasName: $_aliasNameGenerator(
      db.vehicles.id,
      db.odometerReadings.vehicleId,
    ),
  );

  $$OdometerReadingsTableProcessedTableManager get odometerReadingsRefs {
    final manager = $$OdometerReadingsTableTableManager(
      $_db,
      $_db.odometerReadings,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _odometerReadingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ModsTable, List<ModRow>> _modsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.mods,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.mods.vehicleId),
  );

  $$ModsTableProcessedTableManager get modsRefs {
    final manager = $$ModsTableTableManager(
      $_db,
      $_db.mods,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_modsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ServiceItemsTable, List<ServiceItemRow>>
  _serviceItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceItems,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.serviceItems.vehicleId),
  );

  $$ServiceItemsTableProcessedTableManager get serviceItemsRefs {
    final manager = $$ServiceItemsTableTableManager(
      $_db,
      $_db.serviceItems,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ServiceLogEntriesTable, List<ServiceLogRow>>
  _serviceLogEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.serviceLogEntries,
        aliasName: $_aliasNameGenerator(
          db.vehicles.id,
          db.serviceLogEntries.vehicleId,
        ),
      );

  $$ServiceLogEntriesTableProcessedTableManager get serviceLogEntriesRefs {
    final manager = $$ServiceLogEntriesTableTableManager(
      $_db,
      $_db.serviceLogEntries,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _serviceLogEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecallsTable, List<RecallRow>> _recallsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.recalls,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.recalls.vehicleId),
  );

  $$RecallsTableProcessedTableManager get recallsRefs {
    final manager = $$RecallsTableTableManager(
      $_db,
      $_db.recalls,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recallsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecallChecksTable, List<RecallCheckRow>>
  _recallChecksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.recallChecks,
    aliasName: $_aliasNameGenerator(db.vehicles.id, db.recallChecks.vehicleId),
  );

  $$RecallChecksTableProcessedTableManager get recallChecksRefs {
    final manager = $$RecallChecksTableTableManager(
      $_db,
      $_db.recallChecks,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_recallChecksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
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

  ColumnFilters<String> get vin => $composableBuilder(
    column: $table.vin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get make => $composableBuilder(
    column: $table.make,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trim => $composableBuilder(
    column: $table.trim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Powertrain, Powertrain, String>
  get powertrain => $composableBuilder(
    column: $table.powertrain,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get engine => $composableBuilder(
    column: $table.engine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get output => $composableBuilder(
    column: $table.output,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transmission => $composableBuilder(
    column: $table.transmission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oilSpec => $composableBuilder(
    column: $table.oilSpec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coolant => $composableBuilder(
    column: $table.coolant,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tires => $composableBuilder(
    column: $table.tires,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pressureFront => $composableBuilder(
    column: $table.pressureFront,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pressureRear => $composableBuilder(
    column: $table.pressureRear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get odometerMiles => $composableBuilder(
    column: $table.odometerMiles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<OdometerSource, OdometerSource, String>
  get odometerSource => $composableBuilder(
    column: $table.odometerSource,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get lastSync => $composableBuilder(
    column: $table.lastSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> odometerReadingsRefs(
    Expression<bool> Function($$OdometerReadingsTableFilterComposer f) f,
  ) {
    final $$OdometerReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.odometerReadings,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OdometerReadingsTableFilterComposer(
            $db: $db,
            $table: $db.odometerReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> modsRefs(
    Expression<bool> Function($$ModsTableFilterComposer f) f,
  ) {
    final $$ModsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mods,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModsTableFilterComposer(
            $db: $db,
            $table: $db.mods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceItemsRefs(
    Expression<bool> Function($$ServiceItemsTableFilterComposer f) f,
  ) {
    final $$ServiceItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceItems,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemsTableFilterComposer(
            $db: $db,
            $table: $db.serviceItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceLogEntriesRefs(
    Expression<bool> Function($$ServiceLogEntriesTableFilterComposer f) f,
  ) {
    final $$ServiceLogEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogEntries,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogEntriesTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recallsRefs(
    Expression<bool> Function($$RecallsTableFilterComposer f) f,
  ) {
    final $$RecallsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recalls,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecallsTableFilterComposer(
            $db: $db,
            $table: $db.recalls,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recallChecksRefs(
    Expression<bool> Function($$RecallChecksTableFilterComposer f) f,
  ) {
    final $$RecallChecksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recallChecks,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecallChecksTableFilterComposer(
            $db: $db,
            $table: $db.recallChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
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

  ColumnOrderings<String> get vin => $composableBuilder(
    column: $table.vin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get make => $composableBuilder(
    column: $table.make,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get model => $composableBuilder(
    column: $table.model,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trim => $composableBuilder(
    column: $table.trim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get powertrain => $composableBuilder(
    column: $table.powertrain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get engine => $composableBuilder(
    column: $table.engine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get output => $composableBuilder(
    column: $table.output,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transmission => $composableBuilder(
    column: $table.transmission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oilSpec => $composableBuilder(
    column: $table.oilSpec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coolant => $composableBuilder(
    column: $table.coolant,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tires => $composableBuilder(
    column: $table.tires,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pressureFront => $composableBuilder(
    column: $table.pressureFront,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pressureRear => $composableBuilder(
    column: $table.pressureRear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get odometerMiles => $composableBuilder(
    column: $table.odometerMiles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get odometerSource => $composableBuilder(
    column: $table.odometerSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSync => $composableBuilder(
    column: $table.lastSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get plate => $composableBuilder(
    column: $table.plate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get vin =>
      $composableBuilder(column: $table.vin, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get make =>
      $composableBuilder(column: $table.make, builder: (column) => column);

  GeneratedColumn<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<String> get trim =>
      $composableBuilder(column: $table.trim, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Powertrain, String> get powertrain =>
      $composableBuilder(
        column: $table.powertrain,
        builder: (column) => column,
      );

  GeneratedColumn<String> get engine =>
      $composableBuilder(column: $table.engine, builder: (column) => column);

  GeneratedColumn<String> get output =>
      $composableBuilder(column: $table.output, builder: (column) => column);

  GeneratedColumn<String> get transmission => $composableBuilder(
    column: $table.transmission,
    builder: (column) => column,
  );

  GeneratedColumn<String> get oilSpec =>
      $composableBuilder(column: $table.oilSpec, builder: (column) => column);

  GeneratedColumn<String> get coolant =>
      $composableBuilder(column: $table.coolant, builder: (column) => column);

  GeneratedColumn<String> get tires =>
      $composableBuilder(column: $table.tires, builder: (column) => column);

  GeneratedColumn<int> get pressureFront => $composableBuilder(
    column: $table.pressureFront,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pressureRear => $composableBuilder(
    column: $table.pressureRear,
    builder: (column) => column,
  );

  GeneratedColumn<int> get odometerMiles => $composableBuilder(
    column: $table.odometerMiles,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<OdometerSource, String> get odometerSource =>
      $composableBuilder(
        column: $table.odometerSource,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get lastSync =>
      $composableBuilder(column: $table.lastSync, builder: (column) => column);

  GeneratedColumn<String> get plate =>
      $composableBuilder(column: $table.plate, builder: (column) => column);

  Expression<T> odometerReadingsRefs<T extends Object>(
    Expression<T> Function($$OdometerReadingsTableAnnotationComposer a) f,
  ) {
    final $$OdometerReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.odometerReadings,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OdometerReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.odometerReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> modsRefs<T extends Object>(
    Expression<T> Function($$ModsTableAnnotationComposer a) f,
  ) {
    final $$ModsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mods,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModsTableAnnotationComposer(
            $db: $db,
            $table: $db.mods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceItemsRefs<T extends Object>(
    Expression<T> Function($$ServiceItemsTableAnnotationComposer a) f,
  ) {
    final $$ServiceItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceItems,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceLogEntriesRefs<T extends Object>(
    Expression<T> Function($$ServiceLogEntriesTableAnnotationComposer a) f,
  ) {
    final $$ServiceLogEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.serviceLogEntries,
          getReferencedColumn: (t) => t.vehicleId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ServiceLogEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.serviceLogEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recallsRefs<T extends Object>(
    Expression<T> Function($$RecallsTableAnnotationComposer a) f,
  ) {
    final $$RecallsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recalls,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecallsTableAnnotationComposer(
            $db: $db,
            $table: $db.recalls,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recallChecksRefs<T extends Object>(
    Expression<T> Function($$RecallChecksTableAnnotationComposer a) f,
  ) {
    final $$RecallChecksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recallChecks,
      getReferencedColumn: (t) => t.vehicleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecallChecksTableAnnotationComposer(
            $db: $db,
            $table: $db.recallChecks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          VehicleRow,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (VehicleRow, $$VehiclesTableReferences),
          VehicleRow,
          PrefetchHooks Function({
            bool odometerReadingsRefs,
            bool modsRefs,
            bool serviceItemsRefs,
            bool serviceLogEntriesRefs,
            bool recallsRefs,
            bool recallChecksRefs,
          })
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vin = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<String> make = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<String?> trim = const Value.absent(),
                Value<Powertrain> powertrain = const Value.absent(),
                Value<String?> engine = const Value.absent(),
                Value<String?> output = const Value.absent(),
                Value<String?> transmission = const Value.absent(),
                Value<String?> oilSpec = const Value.absent(),
                Value<String?> coolant = const Value.absent(),
                Value<String?> tires = const Value.absent(),
                Value<int?> pressureFront = const Value.absent(),
                Value<int?> pressureRear = const Value.absent(),
                Value<int> odometerMiles = const Value.absent(),
                Value<OdometerSource> odometerSource = const Value.absent(),
                Value<DateTime?> lastSync = const Value.absent(),
                Value<String?> plate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                vin: vin,
                year: year,
                make: make,
                model: model,
                trim: trim,
                powertrain: powertrain,
                engine: engine,
                output: output,
                transmission: transmission,
                oilSpec: oilSpec,
                coolant: coolant,
                tires: tires,
                pressureFront: pressureFront,
                pressureRear: pressureRear,
                odometerMiles: odometerMiles,
                odometerSource: odometerSource,
                lastSync: lastSync,
                plate: plate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vin,
                required int year,
                required String make,
                required String model,
                Value<String?> trim = const Value.absent(),
                required Powertrain powertrain,
                Value<String?> engine = const Value.absent(),
                Value<String?> output = const Value.absent(),
                Value<String?> transmission = const Value.absent(),
                Value<String?> oilSpec = const Value.absent(),
                Value<String?> coolant = const Value.absent(),
                Value<String?> tires = const Value.absent(),
                Value<int?> pressureFront = const Value.absent(),
                Value<int?> pressureRear = const Value.absent(),
                required int odometerMiles,
                required OdometerSource odometerSource,
                Value<DateTime?> lastSync = const Value.absent(),
                Value<String?> plate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                vin: vin,
                year: year,
                make: make,
                model: model,
                trim: trim,
                powertrain: powertrain,
                engine: engine,
                output: output,
                transmission: transmission,
                oilSpec: oilSpec,
                coolant: coolant,
                tires: tires,
                pressureFront: pressureFront,
                pressureRear: pressureRear,
                odometerMiles: odometerMiles,
                odometerSource: odometerSource,
                lastSync: lastSync,
                plate: plate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VehiclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                odometerReadingsRefs = false,
                modsRefs = false,
                serviceItemsRefs = false,
                serviceLogEntriesRefs = false,
                recallsRefs = false,
                recallChecksRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (odometerReadingsRefs) db.odometerReadings,
                    if (modsRefs) db.mods,
                    if (serviceItemsRefs) db.serviceItems,
                    if (serviceLogEntriesRefs) db.serviceLogEntries,
                    if (recallsRefs) db.recalls,
                    if (recallChecksRefs) db.recallChecks,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (odometerReadingsRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          OdometerReadingRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._odometerReadingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).odometerReadingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (modsRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          ModRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._modsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(db, table, p0).modsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (serviceItemsRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          ServiceItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._serviceItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (serviceLogEntriesRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          ServiceLogRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._serviceLogEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceLogEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recallsRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          RecallRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._recallsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).recallsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (recallChecksRefs)
                        await $_getPrefetchedData<
                          VehicleRow,
                          $VehiclesTable,
                          RecallCheckRow
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences
                              ._recallChecksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$VehiclesTableReferences(
                                db,
                                table,
                                p0,
                              ).recallChecksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.vehicleId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      VehicleRow,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (VehicleRow, $$VehiclesTableReferences),
      VehicleRow,
      PrefetchHooks Function({
        bool odometerReadingsRefs,
        bool modsRefs,
        bool serviceItemsRefs,
        bool serviceLogEntriesRefs,
        bool recallsRefs,
        bool recallChecksRefs,
      })
    >;
typedef $$OdometerReadingsTableCreateCompanionBuilder =
    OdometerReadingsCompanion Function({
      Value<int> rowId,
      required String vehicleId,
      required DateTime date,
      required int miles,
    });
typedef $$OdometerReadingsTableUpdateCompanionBuilder =
    OdometerReadingsCompanion Function({
      Value<int> rowId,
      Value<String> vehicleId,
      Value<DateTime> date,
      Value<int> miles,
    });

final class $$OdometerReadingsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $OdometerReadingsTable,
          OdometerReadingRow
        > {
  $$OdometerReadingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.odometerReadings.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OdometerReadingsTableFilterComposer
    extends Composer<_$AppDatabase, $OdometerReadingsTable> {
  $$OdometerReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get miles => $composableBuilder(
    column: $table.miles,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OdometerReadingsTableOrderingComposer
    extends Composer<_$AppDatabase, $OdometerReadingsTable> {
  $$OdometerReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get rowId => $composableBuilder(
    column: $table.rowId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get miles => $composableBuilder(
    column: $table.miles,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OdometerReadingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OdometerReadingsTable> {
  $$OdometerReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get rowId =>
      $composableBuilder(column: $table.rowId, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get miles =>
      $composableBuilder(column: $table.miles, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OdometerReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OdometerReadingsTable,
          OdometerReadingRow,
          $$OdometerReadingsTableFilterComposer,
          $$OdometerReadingsTableOrderingComposer,
          $$OdometerReadingsTableAnnotationComposer,
          $$OdometerReadingsTableCreateCompanionBuilder,
          $$OdometerReadingsTableUpdateCompanionBuilder,
          (OdometerReadingRow, $$OdometerReadingsTableReferences),
          OdometerReadingRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$OdometerReadingsTableTableManager(
    _$AppDatabase db,
    $OdometerReadingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OdometerReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OdometerReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OdometerReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> rowId = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> miles = const Value.absent(),
              }) => OdometerReadingsCompanion(
                rowId: rowId,
                vehicleId: vehicleId,
                date: date,
                miles: miles,
              ),
          createCompanionCallback:
              ({
                Value<int> rowId = const Value.absent(),
                required String vehicleId,
                required DateTime date,
                required int miles,
              }) => OdometerReadingsCompanion.insert(
                rowId: rowId,
                vehicleId: vehicleId,
                date: date,
                miles: miles,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$OdometerReadingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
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
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable:
                                    $$OdometerReadingsTableReferences
                                        ._vehicleIdTable(db),
                                referencedColumn:
                                    $$OdometerReadingsTableReferences
                                        ._vehicleIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$OdometerReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OdometerReadingsTable,
      OdometerReadingRow,
      $$OdometerReadingsTableFilterComposer,
      $$OdometerReadingsTableOrderingComposer,
      $$OdometerReadingsTableAnnotationComposer,
      $$OdometerReadingsTableCreateCompanionBuilder,
      $$OdometerReadingsTableUpdateCompanionBuilder,
      (OdometerReadingRow, $$OdometerReadingsTableReferences),
      OdometerReadingRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$ModsTableCreateCompanionBuilder =
    ModsCompanion Function({
      required String id,
      required String vehicleId,
      required String name,
      required DateTime installedOn,
      Value<int?> installedAtMileage,
      Value<int> rowid,
    });
typedef $$ModsTableUpdateCompanionBuilder =
    ModsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> name,
      Value<DateTime> installedOn,
      Value<int?> installedAtMileage,
      Value<int> rowid,
    });

final class $$ModsTableReferences
    extends BaseReferences<_$AppDatabase, $ModsTable, ModRow> {
  $$ModsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) => db.vehicles
      .createAlias($_aliasNameGenerator(db.mods.vehicleId, db.vehicles.id));

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ModTemplatesTable, List<ModTemplateRow>>
  _modTemplatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.modTemplates,
    aliasName: $_aliasNameGenerator(db.mods.id, db.modTemplates.modId),
  );

  $$ModTemplatesTableProcessedTableManager get modTemplatesRefs {
    final manager = $$ModTemplatesTableTableManager(
      $_db,
      $_db.modTemplates,
    ).filter((f) => f.modId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_modTemplatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ModsTableFilterComposer extends Composer<_$AppDatabase, $ModsTable> {
  $$ModsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get installedOn => $composableBuilder(
    column: $table.installedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installedAtMileage => $composableBuilder(
    column: $table.installedAtMileage,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> modTemplatesRefs(
    Expression<bool> Function($$ModTemplatesTableFilterComposer f) f,
  ) {
    final $$ModTemplatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.modTemplates,
      getReferencedColumn: (t) => t.modId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModTemplatesTableFilterComposer(
            $db: $db,
            $table: $db.modTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModsTableOrderingComposer extends Composer<_$AppDatabase, $ModsTable> {
  $$ModsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get installedOn => $composableBuilder(
    column: $table.installedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installedAtMileage => $composableBuilder(
    column: $table.installedAtMileage,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModsTable> {
  $$ModsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get installedOn => $composableBuilder(
    column: $table.installedOn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get installedAtMileage => $composableBuilder(
    column: $table.installedAtMileage,
    builder: (column) => column,
  );

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> modTemplatesRefs<T extends Object>(
    Expression<T> Function($$ModTemplatesTableAnnotationComposer a) f,
  ) {
    final $$ModTemplatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.modTemplates,
      getReferencedColumn: (t) => t.modId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModTemplatesTableAnnotationComposer(
            $db: $db,
            $table: $db.modTemplates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ModsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModsTable,
          ModRow,
          $$ModsTableFilterComposer,
          $$ModsTableOrderingComposer,
          $$ModsTableAnnotationComposer,
          $$ModsTableCreateCompanionBuilder,
          $$ModsTableUpdateCompanionBuilder,
          (ModRow, $$ModsTableReferences),
          ModRow,
          PrefetchHooks Function({bool vehicleId, bool modTemplatesRefs})
        > {
  $$ModsTableTableManager(_$AppDatabase db, $ModsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> installedOn = const Value.absent(),
                Value<int?> installedAtMileage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModsCompanion(
                id: id,
                vehicleId: vehicleId,
                name: name,
                installedOn: installedOn,
                installedAtMileage: installedAtMileage,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String name,
                required DateTime installedOn,
                Value<int?> installedAtMileage = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                name: name,
                installedOn: installedOn,
                installedAtMileage: installedAtMileage,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ModsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({vehicleId = false, modTemplatesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (modTemplatesRefs) db.modTemplates,
                  ],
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
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable: $$ModsTableReferences
                                        ._vehicleIdTable(db),
                                    referencedColumn: $$ModsTableReferences
                                        ._vehicleIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (modTemplatesRefs)
                        await $_getPrefetchedData<
                          ModRow,
                          $ModsTable,
                          ModTemplateRow
                        >(
                          currentTable: table,
                          referencedTable: $$ModsTableReferences
                              ._modTemplatesRefsTable(db),
                          managerFromTypedResult: (p0) => $$ModsTableReferences(
                            db,
                            table,
                            p0,
                          ).modTemplatesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.modId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ModsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModsTable,
      ModRow,
      $$ModsTableFilterComposer,
      $$ModsTableOrderingComposer,
      $$ModsTableAnnotationComposer,
      $$ModsTableCreateCompanionBuilder,
      $$ModsTableUpdateCompanionBuilder,
      (ModRow, $$ModsTableReferences),
      ModRow,
      PrefetchHooks Function({bool vehicleId, bool modTemplatesRefs})
    >;
typedef $$ModTemplatesTableCreateCompanionBuilder =
    ModTemplatesCompanion Function({
      required String modId,
      required String key,
      required String name,
      Value<String?> spec,
      required ServiceCategory category,
      Value<int?> distanceIntervalMiles,
      Value<int?> timeIntervalDays,
      Value<int> rowid,
    });
typedef $$ModTemplatesTableUpdateCompanionBuilder =
    ModTemplatesCompanion Function({
      Value<String> modId,
      Value<String> key,
      Value<String> name,
      Value<String?> spec,
      Value<ServiceCategory> category,
      Value<int?> distanceIntervalMiles,
      Value<int?> timeIntervalDays,
      Value<int> rowid,
    });

final class $$ModTemplatesTableReferences
    extends BaseReferences<_$AppDatabase, $ModTemplatesTable, ModTemplateRow> {
  $$ModTemplatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ModsTable _modIdTable(_$AppDatabase db) => db.mods.createAlias(
    $_aliasNameGenerator(db.modTemplates.modId, db.mods.id),
  );

  $$ModsTableProcessedTableManager get modId {
    final $_column = $_itemColumn<String>('mod_id')!;

    final manager = $$ModsTableTableManager(
      $_db,
      $_db.mods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_modIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ModTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $ModTemplatesTable> {
  $$ModTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spec => $composableBuilder(
    column: $table.spec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ServiceCategory, ServiceCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get distanceIntervalMiles => $composableBuilder(
    column: $table.distanceIntervalMiles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeIntervalDays => $composableBuilder(
    column: $table.timeIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  $$ModsTableFilterComposer get modId {
    final $$ModsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modId,
      referencedTable: $db.mods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModsTableFilterComposer(
            $db: $db,
            $table: $db.mods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ModTemplatesTable> {
  $$ModTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spec => $composableBuilder(
    column: $table.spec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceIntervalMiles => $composableBuilder(
    column: $table.distanceIntervalMiles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeIntervalDays => $composableBuilder(
    column: $table.timeIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  $$ModsTableOrderingComposer get modId {
    final $$ModsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modId,
      referencedTable: $db.mods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModsTableOrderingComposer(
            $db: $db,
            $table: $db.mods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ModTemplatesTable> {
  $$ModTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get spec =>
      $composableBuilder(column: $table.spec, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ServiceCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get distanceIntervalMiles => $composableBuilder(
    column: $table.distanceIntervalMiles,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timeIntervalDays => $composableBuilder(
    column: $table.timeIntervalDays,
    builder: (column) => column,
  );

  $$ModsTableAnnotationComposer get modId {
    final $$ModsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.modId,
      referencedTable: $db.mods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ModsTableAnnotationComposer(
            $db: $db,
            $table: $db.mods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ModTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ModTemplatesTable,
          ModTemplateRow,
          $$ModTemplatesTableFilterComposer,
          $$ModTemplatesTableOrderingComposer,
          $$ModTemplatesTableAnnotationComposer,
          $$ModTemplatesTableCreateCompanionBuilder,
          $$ModTemplatesTableUpdateCompanionBuilder,
          (ModTemplateRow, $$ModTemplatesTableReferences),
          ModTemplateRow,
          PrefetchHooks Function({bool modId})
        > {
  $$ModTemplatesTableTableManager(_$AppDatabase db, $ModTemplatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ModTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ModTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ModTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> modId = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> spec = const Value.absent(),
                Value<ServiceCategory> category = const Value.absent(),
                Value<int?> distanceIntervalMiles = const Value.absent(),
                Value<int?> timeIntervalDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModTemplatesCompanion(
                modId: modId,
                key: key,
                name: name,
                spec: spec,
                category: category,
                distanceIntervalMiles: distanceIntervalMiles,
                timeIntervalDays: timeIntervalDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String modId,
                required String key,
                required String name,
                Value<String?> spec = const Value.absent(),
                required ServiceCategory category,
                Value<int?> distanceIntervalMiles = const Value.absent(),
                Value<int?> timeIntervalDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ModTemplatesCompanion.insert(
                modId: modId,
                key: key,
                name: name,
                spec: spec,
                category: category,
                distanceIntervalMiles: distanceIntervalMiles,
                timeIntervalDays: timeIntervalDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ModTemplatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({modId = false}) {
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
                    if (modId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.modId,
                                referencedTable: $$ModTemplatesTableReferences
                                    ._modIdTable(db),
                                referencedColumn: $$ModTemplatesTableReferences
                                    ._modIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$ModTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ModTemplatesTable,
      ModTemplateRow,
      $$ModTemplatesTableFilterComposer,
      $$ModTemplatesTableOrderingComposer,
      $$ModTemplatesTableAnnotationComposer,
      $$ModTemplatesTableCreateCompanionBuilder,
      $$ModTemplatesTableUpdateCompanionBuilder,
      (ModTemplateRow, $$ModTemplatesTableReferences),
      ModTemplateRow,
      PrefetchHooks Function({bool modId})
    >;
typedef $$ServiceItemsTableCreateCompanionBuilder =
    ServiceItemsCompanion Function({
      required String id,
      required String vehicleId,
      required String name,
      Value<String?> spec,
      required ServiceCategory category,
      Value<int?> distanceIntervalMiles,
      Value<int?> timeIntervalDays,
      required int lastDoneMileage,
      required DateTime lastDoneDate,
      Value<String?> guideId,
      Value<String?> sourceModId,
      Value<int> rowid,
    });
typedef $$ServiceItemsTableUpdateCompanionBuilder =
    ServiceItemsCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<String> name,
      Value<String?> spec,
      Value<ServiceCategory> category,
      Value<int?> distanceIntervalMiles,
      Value<int?> timeIntervalDays,
      Value<int> lastDoneMileage,
      Value<DateTime> lastDoneDate,
      Value<String?> guideId,
      Value<String?> sourceModId,
      Value<int> rowid,
    });

final class $$ServiceItemsTableReferences
    extends BaseReferences<_$AppDatabase, $ServiceItemsTable, ServiceItemRow> {
  $$ServiceItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.serviceItems.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ServiceItemPartsTable, List<ServiceItemPartRow>>
  _serviceItemPartsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceItemParts,
    aliasName: $_aliasNameGenerator(
      db.serviceItems.id,
      db.serviceItemParts.itemId,
    ),
  );

  $$ServiceItemPartsTableProcessedTableManager get serviceItemPartsRefs {
    final manager = $$ServiceItemPartsTableTableManager(
      $_db,
      $_db.serviceItemParts,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _serviceItemPartsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServiceItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceItemsTable> {
  $$ServiceItemsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get spec => $composableBuilder(
    column: $table.spec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ServiceCategory, ServiceCategory, String>
  get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get distanceIntervalMiles => $composableBuilder(
    column: $table.distanceIntervalMiles,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timeIntervalDays => $composableBuilder(
    column: $table.timeIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastDoneMileage => $composableBuilder(
    column: $table.lastDoneMileage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDoneDate => $composableBuilder(
    column: $table.lastDoneDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get guideId => $composableBuilder(
    column: $table.guideId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceModId => $composableBuilder(
    column: $table.sourceModId,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> serviceItemPartsRefs(
    Expression<bool> Function($$ServiceItemPartsTableFilterComposer f) f,
  ) {
    final $$ServiceItemPartsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceItemParts,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemPartsTableFilterComposer(
            $db: $db,
            $table: $db.serviceItemParts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceItemsTable> {
  $$ServiceItemsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get spec => $composableBuilder(
    column: $table.spec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceIntervalMiles => $composableBuilder(
    column: $table.distanceIntervalMiles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timeIntervalDays => $composableBuilder(
    column: $table.timeIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastDoneMileage => $composableBuilder(
    column: $table.lastDoneMileage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDoneDate => $composableBuilder(
    column: $table.lastDoneDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get guideId => $composableBuilder(
    column: $table.guideId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceModId => $composableBuilder(
    column: $table.sourceModId,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceItemsTable> {
  $$ServiceItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get spec =>
      $composableBuilder(column: $table.spec, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ServiceCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get distanceIntervalMiles => $composableBuilder(
    column: $table.distanceIntervalMiles,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timeIntervalDays => $composableBuilder(
    column: $table.timeIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastDoneMileage => $composableBuilder(
    column: $table.lastDoneMileage,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastDoneDate => $composableBuilder(
    column: $table.lastDoneDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get guideId =>
      $composableBuilder(column: $table.guideId, builder: (column) => column);

  GeneratedColumn<String> get sourceModId => $composableBuilder(
    column: $table.sourceModId,
    builder: (column) => column,
  );

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> serviceItemPartsRefs<T extends Object>(
    Expression<T> Function($$ServiceItemPartsTableAnnotationComposer a) f,
  ) {
    final $$ServiceItemPartsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceItemParts,
      getReferencedColumn: (t) => t.itemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemPartsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceItemParts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceItemsTable,
          ServiceItemRow,
          $$ServiceItemsTableFilterComposer,
          $$ServiceItemsTableOrderingComposer,
          $$ServiceItemsTableAnnotationComposer,
          $$ServiceItemsTableCreateCompanionBuilder,
          $$ServiceItemsTableUpdateCompanionBuilder,
          (ServiceItemRow, $$ServiceItemsTableReferences),
          ServiceItemRow,
          PrefetchHooks Function({bool vehicleId, bool serviceItemPartsRefs})
        > {
  $$ServiceItemsTableTableManager(_$AppDatabase db, $ServiceItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> spec = const Value.absent(),
                Value<ServiceCategory> category = const Value.absent(),
                Value<int?> distanceIntervalMiles = const Value.absent(),
                Value<int?> timeIntervalDays = const Value.absent(),
                Value<int> lastDoneMileage = const Value.absent(),
                Value<DateTime> lastDoneDate = const Value.absent(),
                Value<String?> guideId = const Value.absent(),
                Value<String?> sourceModId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceItemsCompanion(
                id: id,
                vehicleId: vehicleId,
                name: name,
                spec: spec,
                category: category,
                distanceIntervalMiles: distanceIntervalMiles,
                timeIntervalDays: timeIntervalDays,
                lastDoneMileage: lastDoneMileage,
                lastDoneDate: lastDoneDate,
                guideId: guideId,
                sourceModId: sourceModId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required String name,
                Value<String?> spec = const Value.absent(),
                required ServiceCategory category,
                Value<int?> distanceIntervalMiles = const Value.absent(),
                Value<int?> timeIntervalDays = const Value.absent(),
                required int lastDoneMileage,
                required DateTime lastDoneDate,
                Value<String?> guideId = const Value.absent(),
                Value<String?> sourceModId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceItemsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                name: name,
                spec: spec,
                category: category,
                distanceIntervalMiles: distanceIntervalMiles,
                timeIntervalDays: timeIntervalDays,
                lastDoneMileage: lastDoneMileage,
                lastDoneDate: lastDoneDate,
                guideId: guideId,
                sourceModId: sourceModId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ServiceItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({vehicleId = false, serviceItemPartsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (serviceItemPartsRefs) db.serviceItemParts,
                  ],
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
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$ServiceItemsTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$ServiceItemsTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (serviceItemPartsRefs)
                        await $_getPrefetchedData<
                          ServiceItemRow,
                          $ServiceItemsTable,
                          ServiceItemPartRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiceItemsTableReferences
                              ._serviceItemPartsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiceItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceItemPartsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.itemId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ServiceItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceItemsTable,
      ServiceItemRow,
      $$ServiceItemsTableFilterComposer,
      $$ServiceItemsTableOrderingComposer,
      $$ServiceItemsTableAnnotationComposer,
      $$ServiceItemsTableCreateCompanionBuilder,
      $$ServiceItemsTableUpdateCompanionBuilder,
      (ServiceItemRow, $$ServiceItemsTableReferences),
      ServiceItemRow,
      PrefetchHooks Function({bool vehicleId, bool serviceItemPartsRefs})
    >;
typedef $$ServiceItemPartsTableCreateCompanionBuilder =
    ServiceItemPartsCompanion Function({
      required String itemId,
      required String partId,
      Value<int> quantity,
      Value<int> rowid,
    });
typedef $$ServiceItemPartsTableUpdateCompanionBuilder =
    ServiceItemPartsCompanion Function({
      Value<String> itemId,
      Value<String> partId,
      Value<int> quantity,
      Value<int> rowid,
    });

final class $$ServiceItemPartsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ServiceItemPartsTable,
          ServiceItemPartRow
        > {
  $$ServiceItemPartsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiceItemsTable _itemIdTable(_$AppDatabase db) =>
      db.serviceItems.createAlias(
        $_aliasNameGenerator(db.serviceItemParts.itemId, db.serviceItems.id),
      );

  $$ServiceItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<String>('item_id')!;

    final manager = $$ServiceItemsTableTableManager(
      $_db,
      $_db.serviceItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ServiceItemPartsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceItemPartsTable> {
  $$ServiceItemPartsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get partId => $composableBuilder(
    column: $table.partId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiceItemsTableFilterComposer get itemId {
    final $$ServiceItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.serviceItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemsTableFilterComposer(
            $db: $db,
            $table: $db.serviceItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceItemPartsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceItemPartsTable> {
  $$ServiceItemPartsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get partId => $composableBuilder(
    column: $table.partId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiceItemsTableOrderingComposer get itemId {
    final $$ServiceItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.serviceItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemsTableOrderingComposer(
            $db: $db,
            $table: $db.serviceItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceItemPartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceItemPartsTable> {
  $$ServiceItemPartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get partId =>
      $composableBuilder(column: $table.partId, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  $$ServiceItemsTableAnnotationComposer get itemId {
    final $$ServiceItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.serviceItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceItemPartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceItemPartsTable,
          ServiceItemPartRow,
          $$ServiceItemPartsTableFilterComposer,
          $$ServiceItemPartsTableOrderingComposer,
          $$ServiceItemPartsTableAnnotationComposer,
          $$ServiceItemPartsTableCreateCompanionBuilder,
          $$ServiceItemPartsTableUpdateCompanionBuilder,
          (ServiceItemPartRow, $$ServiceItemPartsTableReferences),
          ServiceItemPartRow,
          PrefetchHooks Function({bool itemId})
        > {
  $$ServiceItemPartsTableTableManager(
    _$AppDatabase db,
    $ServiceItemPartsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceItemPartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceItemPartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceItemPartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> itemId = const Value.absent(),
                Value<String> partId = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceItemPartsCompanion(
                itemId: itemId,
                partId: partId,
                quantity: quantity,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String itemId,
                required String partId,
                Value<int> quantity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceItemPartsCompanion.insert(
                itemId: itemId,
                partId: partId,
                quantity: quantity,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ServiceItemPartsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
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
                    if (itemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.itemId,
                                referencedTable:
                                    $$ServiceItemPartsTableReferences
                                        ._itemIdTable(db),
                                referencedColumn:
                                    $$ServiceItemPartsTableReferences
                                        ._itemIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ServiceItemPartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceItemPartsTable,
      ServiceItemPartRow,
      $$ServiceItemPartsTableFilterComposer,
      $$ServiceItemPartsTableOrderingComposer,
      $$ServiceItemPartsTableAnnotationComposer,
      $$ServiceItemPartsTableCreateCompanionBuilder,
      $$ServiceItemPartsTableUpdateCompanionBuilder,
      (ServiceItemPartRow, $$ServiceItemPartsTableReferences),
      ServiceItemPartRow,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$ServiceLogEntriesTableCreateCompanionBuilder =
    ServiceLogEntriesCompanion Function({
      required String id,
      required String vehicleId,
      required DateTime date,
      required int mileage,
      Value<int?> costCents,
      Value<String?> shop,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$ServiceLogEntriesTableUpdateCompanionBuilder =
    ServiceLogEntriesCompanion Function({
      Value<String> id,
      Value<String> vehicleId,
      Value<DateTime> date,
      Value<int> mileage,
      Value<int?> costCents,
      Value<String?> shop,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$ServiceLogEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $ServiceLogEntriesTable, ServiceLogRow> {
  $$ServiceLogEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.serviceLogEntries.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ServiceLogItemsTable, List<ServiceLogItemRow>>
  _serviceLogItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.serviceLogItems,
    aliasName: $_aliasNameGenerator(
      db.serviceLogEntries.id,
      db.serviceLogItems.entryId,
    ),
  );

  $$ServiceLogItemsTableProcessedTableManager get serviceLogItemsRefs {
    final manager = $$ServiceLogItemsTableTableManager(
      $_db,
      $_db.serviceLogItems,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _serviceLogItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ServiceLogReceiptsTable,
    List<ServiceLogReceiptRow>
  >
  _serviceLogReceiptsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.serviceLogReceipts,
        aliasName: $_aliasNameGenerator(
          db.serviceLogEntries.id,
          db.serviceLogReceipts.entryId,
        ),
      );

  $$ServiceLogReceiptsTableProcessedTableManager get serviceLogReceiptsRefs {
    final manager = $$ServiceLogReceiptsTableTableManager(
      $_db,
      $_db.serviceLogReceipts,
    ).filter((f) => f.entryId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _serviceLogReceiptsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ServiceLogEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceLogEntriesTable> {
  $$ServiceLogEntriesTableFilterComposer({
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

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mileage => $composableBuilder(
    column: $table.mileage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get costCents => $composableBuilder(
    column: $table.costCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shop => $composableBuilder(
    column: $table.shop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> serviceLogItemsRefs(
    Expression<bool> Function($$ServiceLogItemsTableFilterComposer f) f,
  ) {
    final $$ServiceLogItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogItems,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogItemsTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceLogReceiptsRefs(
    Expression<bool> Function($$ServiceLogReceiptsTableFilterComposer f) f,
  ) {
    final $$ServiceLogReceiptsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogReceipts,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogReceiptsTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogReceipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ServiceLogEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceLogEntriesTable> {
  $$ServiceLogEntriesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mileage => $composableBuilder(
    column: $table.mileage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get costCents => $composableBuilder(
    column: $table.costCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shop => $composableBuilder(
    column: $table.shop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceLogEntriesTable> {
  $$ServiceLogEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get mileage =>
      $composableBuilder(column: $table.mileage, builder: (column) => column);

  GeneratedColumn<int> get costCents =>
      $composableBuilder(column: $table.costCents, builder: (column) => column);

  GeneratedColumn<String> get shop =>
      $composableBuilder(column: $table.shop, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> serviceLogItemsRefs<T extends Object>(
    Expression<T> Function($$ServiceLogItemsTableAnnotationComposer a) f,
  ) {
    final $$ServiceLogItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceLogItems,
      getReferencedColumn: (t) => t.entryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceLogItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceLogReceiptsRefs<T extends Object>(
    Expression<T> Function($$ServiceLogReceiptsTableAnnotationComposer a) f,
  ) {
    final $$ServiceLogReceiptsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.serviceLogReceipts,
          getReferencedColumn: (t) => t.entryId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ServiceLogReceiptsTableAnnotationComposer(
                $db: $db,
                $table: $db.serviceLogReceipts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ServiceLogEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceLogEntriesTable,
          ServiceLogRow,
          $$ServiceLogEntriesTableFilterComposer,
          $$ServiceLogEntriesTableOrderingComposer,
          $$ServiceLogEntriesTableAnnotationComposer,
          $$ServiceLogEntriesTableCreateCompanionBuilder,
          $$ServiceLogEntriesTableUpdateCompanionBuilder,
          (ServiceLogRow, $$ServiceLogEntriesTableReferences),
          ServiceLogRow,
          PrefetchHooks Function({
            bool vehicleId,
            bool serviceLogItemsRefs,
            bool serviceLogReceiptsRefs,
          })
        > {
  $$ServiceLogEntriesTableTableManager(
    _$AppDatabase db,
    $ServiceLogEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceLogEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceLogEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceLogEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> mileage = const Value.absent(),
                Value<int?> costCents = const Value.absent(),
                Value<String?> shop = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceLogEntriesCompanion(
                id: id,
                vehicleId: vehicleId,
                date: date,
                mileage: mileage,
                costCents: costCents,
                shop: shop,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String vehicleId,
                required DateTime date,
                required int mileage,
                Value<int?> costCents = const Value.absent(),
                Value<String?> shop = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceLogEntriesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                date: date,
                mileage: mileage,
                costCents: costCents,
                shop: shop,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ServiceLogEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                vehicleId = false,
                serviceLogItemsRefs = false,
                serviceLogReceiptsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (serviceLogItemsRefs) db.serviceLogItems,
                    if (serviceLogReceiptsRefs) db.serviceLogReceipts,
                  ],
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
                        if (vehicleId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.vehicleId,
                                    referencedTable:
                                        $$ServiceLogEntriesTableReferences
                                            ._vehicleIdTable(db),
                                    referencedColumn:
                                        $$ServiceLogEntriesTableReferences
                                            ._vehicleIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (serviceLogItemsRefs)
                        await $_getPrefetchedData<
                          ServiceLogRow,
                          $ServiceLogEntriesTable,
                          ServiceLogItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiceLogEntriesTableReferences
                              ._serviceLogItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiceLogEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceLogItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (serviceLogReceiptsRefs)
                        await $_getPrefetchedData<
                          ServiceLogRow,
                          $ServiceLogEntriesTable,
                          ServiceLogReceiptRow
                        >(
                          currentTable: table,
                          referencedTable: $$ServiceLogEntriesTableReferences
                              ._serviceLogReceiptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ServiceLogEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).serviceLogReceiptsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.entryId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ServiceLogEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceLogEntriesTable,
      ServiceLogRow,
      $$ServiceLogEntriesTableFilterComposer,
      $$ServiceLogEntriesTableOrderingComposer,
      $$ServiceLogEntriesTableAnnotationComposer,
      $$ServiceLogEntriesTableCreateCompanionBuilder,
      $$ServiceLogEntriesTableUpdateCompanionBuilder,
      (ServiceLogRow, $$ServiceLogEntriesTableReferences),
      ServiceLogRow,
      PrefetchHooks Function({
        bool vehicleId,
        bool serviceLogItemsRefs,
        bool serviceLogReceiptsRefs,
      })
    >;
typedef $$ServiceLogItemsTableCreateCompanionBuilder =
    ServiceLogItemsCompanion Function({
      required String entryId,
      required String itemId,
      Value<int> rowid,
    });
typedef $$ServiceLogItemsTableUpdateCompanionBuilder =
    ServiceLogItemsCompanion Function({
      Value<String> entryId,
      Value<String> itemId,
      Value<int> rowid,
    });

final class $$ServiceLogItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ServiceLogItemsTable,
          ServiceLogItemRow
        > {
  $$ServiceLogItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiceLogEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.serviceLogEntries.createAlias(
        $_aliasNameGenerator(
          db.serviceLogItems.entryId,
          db.serviceLogEntries.id,
        ),
      );

  $$ServiceLogEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$ServiceLogEntriesTableTableManager(
      $_db,
      $_db.serviceLogEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ServiceLogItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceLogItemsTable> {
  $$ServiceLogItemsTableFilterComposer({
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

  $$ServiceLogEntriesTableFilterComposer get entryId {
    final $$ServiceLogEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.serviceLogEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogEntriesTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceLogItemsTable> {
  $$ServiceLogItemsTableOrderingComposer({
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

  $$ServiceLogEntriesTableOrderingComposer get entryId {
    final $$ServiceLogEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.serviceLogEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.serviceLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceLogItemsTable> {
  $$ServiceLogItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  $$ServiceLogEntriesTableAnnotationComposer get entryId {
    final $$ServiceLogEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.entryId,
          referencedTable: $db.serviceLogEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ServiceLogEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.serviceLogEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ServiceLogItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceLogItemsTable,
          ServiceLogItemRow,
          $$ServiceLogItemsTableFilterComposer,
          $$ServiceLogItemsTableOrderingComposer,
          $$ServiceLogItemsTableAnnotationComposer,
          $$ServiceLogItemsTableCreateCompanionBuilder,
          $$ServiceLogItemsTableUpdateCompanionBuilder,
          (ServiceLogItemRow, $$ServiceLogItemsTableReferences),
          ServiceLogItemRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$ServiceLogItemsTableTableManager(
    _$AppDatabase db,
    $ServiceLogItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceLogItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceLogItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceLogItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> itemId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceLogItemsCompanion(
                entryId: entryId,
                itemId: itemId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String itemId,
                Value<int> rowid = const Value.absent(),
              }) => ServiceLogItemsCompanion.insert(
                entryId: entryId,
                itemId: itemId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ServiceLogItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable:
                                    $$ServiceLogItemsTableReferences
                                        ._entryIdTable(db),
                                referencedColumn:
                                    $$ServiceLogItemsTableReferences
                                        ._entryIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ServiceLogItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceLogItemsTable,
      ServiceLogItemRow,
      $$ServiceLogItemsTableFilterComposer,
      $$ServiceLogItemsTableOrderingComposer,
      $$ServiceLogItemsTableAnnotationComposer,
      $$ServiceLogItemsTableCreateCompanionBuilder,
      $$ServiceLogItemsTableUpdateCompanionBuilder,
      (ServiceLogItemRow, $$ServiceLogItemsTableReferences),
      ServiceLogItemRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$ServiceLogReceiptsTableCreateCompanionBuilder =
    ServiceLogReceiptsCompanion Function({
      required String entryId,
      required String path,
      Value<int> rowid,
    });
typedef $$ServiceLogReceiptsTableUpdateCompanionBuilder =
    ServiceLogReceiptsCompanion Function({
      Value<String> entryId,
      Value<String> path,
      Value<int> rowid,
    });

final class $$ServiceLogReceiptsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ServiceLogReceiptsTable,
          ServiceLogReceiptRow
        > {
  $$ServiceLogReceiptsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ServiceLogEntriesTable _entryIdTable(_$AppDatabase db) =>
      db.serviceLogEntries.createAlias(
        $_aliasNameGenerator(
          db.serviceLogReceipts.entryId,
          db.serviceLogEntries.id,
        ),
      );

  $$ServiceLogEntriesTableProcessedTableManager get entryId {
    final $_column = $_itemColumn<String>('entry_id')!;

    final manager = $$ServiceLogEntriesTableTableManager(
      $_db,
      $_db.serviceLogEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_entryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ServiceLogReceiptsTableFilterComposer
    extends Composer<_$AppDatabase, $ServiceLogReceiptsTable> {
  $$ServiceLogReceiptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  $$ServiceLogEntriesTableFilterComposer get entryId {
    final $$ServiceLogEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.serviceLogEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogEntriesTableFilterComposer(
            $db: $db,
            $table: $db.serviceLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogReceiptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ServiceLogReceiptsTable> {
  $$ServiceLogReceiptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  $$ServiceLogEntriesTableOrderingComposer get entryId {
    final $$ServiceLogEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.entryId,
      referencedTable: $db.serviceLogEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ServiceLogEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.serviceLogEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceLogReceiptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServiceLogReceiptsTable> {
  $$ServiceLogReceiptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  $$ServiceLogEntriesTableAnnotationComposer get entryId {
    final $$ServiceLogEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.entryId,
          referencedTable: $db.serviceLogEntries,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ServiceLogEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.serviceLogEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ServiceLogReceiptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceLogReceiptsTable,
          ServiceLogReceiptRow,
          $$ServiceLogReceiptsTableFilterComposer,
          $$ServiceLogReceiptsTableOrderingComposer,
          $$ServiceLogReceiptsTableAnnotationComposer,
          $$ServiceLogReceiptsTableCreateCompanionBuilder,
          $$ServiceLogReceiptsTableUpdateCompanionBuilder,
          (ServiceLogReceiptRow, $$ServiceLogReceiptsTableReferences),
          ServiceLogReceiptRow,
          PrefetchHooks Function({bool entryId})
        > {
  $$ServiceLogReceiptsTableTableManager(
    _$AppDatabase db,
    $ServiceLogReceiptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ServiceLogReceiptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ServiceLogReceiptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ServiceLogReceiptsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> entryId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ServiceLogReceiptsCompanion(
                entryId: entryId,
                path: path,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String entryId,
                required String path,
                Value<int> rowid = const Value.absent(),
              }) => ServiceLogReceiptsCompanion.insert(
                entryId: entryId,
                path: path,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ServiceLogReceiptsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({entryId = false}) {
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
                    if (entryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.entryId,
                                referencedTable:
                                    $$ServiceLogReceiptsTableReferences
                                        ._entryIdTable(db),
                                referencedColumn:
                                    $$ServiceLogReceiptsTableReferences
                                        ._entryIdTable(db)
                                        .id,
                              )
                              as T;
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

typedef $$ServiceLogReceiptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceLogReceiptsTable,
      ServiceLogReceiptRow,
      $$ServiceLogReceiptsTableFilterComposer,
      $$ServiceLogReceiptsTableOrderingComposer,
      $$ServiceLogReceiptsTableAnnotationComposer,
      $$ServiceLogReceiptsTableCreateCompanionBuilder,
      $$ServiceLogReceiptsTableUpdateCompanionBuilder,
      (ServiceLogReceiptRow, $$ServiceLogReceiptsTableReferences),
      ServiceLogReceiptRow,
      PrefetchHooks Function({bool entryId})
    >;
typedef $$PartsTableCreateCompanionBuilder =
    PartsCompanion Function({
      required String id,
      required String name,
      Value<String?> partNumber,
      required int quantity,
      Value<String> unit,
      Value<int> rowid,
    });
typedef $$PartsTableUpdateCompanionBuilder =
    PartsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String?> partNumber,
      Value<int> quantity,
      Value<String> unit,
      Value<int> rowid,
    });

final class $$PartsTableReferences
    extends BaseReferences<_$AppDatabase, $PartsTable, PartRow> {
  $$PartsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PartVehiclesTable, List<PartVehicleRow>>
  _partVehiclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.partVehicles,
    aliasName: $_aliasNameGenerator(db.parts.id, db.partVehicles.partId),
  );

  $$PartVehiclesTableProcessedTableManager get partVehiclesRefs {
    final manager = $$PartVehiclesTableTableManager(
      $_db,
      $_db.partVehicles,
    ).filter((f) => f.partId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_partVehiclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PartsTableFilterComposer extends Composer<_$AppDatabase, $PartsTable> {
  $$PartsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> partVehiclesRefs(
    Expression<bool> Function($$PartVehiclesTableFilterComposer f) f,
  ) {
    final $$PartVehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.partVehicles,
      getReferencedColumn: (t) => t.partId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartVehiclesTableFilterComposer(
            $db: $db,
            $table: $db.partVehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PartsTableOrderingComposer
    extends Composer<_$AppDatabase, $PartsTable> {
  $$PartsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartsTable> {
  $$PartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get partNumber => $composableBuilder(
    column: $table.partNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  Expression<T> partVehiclesRefs<T extends Object>(
    Expression<T> Function($$PartVehiclesTableAnnotationComposer a) f,
  ) {
    final $$PartVehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.partVehicles,
      getReferencedColumn: (t) => t.partId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartVehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.partVehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartsTable,
          PartRow,
          $$PartsTableFilterComposer,
          $$PartsTableOrderingComposer,
          $$PartsTableAnnotationComposer,
          $$PartsTableCreateCompanionBuilder,
          $$PartsTableUpdateCompanionBuilder,
          (PartRow, $$PartsTableReferences),
          PartRow,
          PrefetchHooks Function({bool partVehiclesRefs})
        > {
  $$PartsTableTableManager(_$AppDatabase db, $PartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> partNumber = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartsCompanion(
                id: id,
                name: name,
                partNumber: partNumber,
                quantity: quantity,
                unit: unit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> partNumber = const Value.absent(),
                required int quantity,
                Value<String> unit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartsCompanion.insert(
                id: id,
                name: name,
                partNumber: partNumber,
                quantity: quantity,
                unit: unit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$PartsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({partVehiclesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (partVehiclesRefs) db.partVehicles],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (partVehiclesRefs)
                    await $_getPrefetchedData<
                      PartRow,
                      $PartsTable,
                      PartVehicleRow
                    >(
                      currentTable: table,
                      referencedTable: $$PartsTableReferences
                          ._partVehiclesRefsTable(db),
                      managerFromTypedResult: (p0) => $$PartsTableReferences(
                        db,
                        table,
                        p0,
                      ).partVehiclesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.partId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartsTable,
      PartRow,
      $$PartsTableFilterComposer,
      $$PartsTableOrderingComposer,
      $$PartsTableAnnotationComposer,
      $$PartsTableCreateCompanionBuilder,
      $$PartsTableUpdateCompanionBuilder,
      (PartRow, $$PartsTableReferences),
      PartRow,
      PrefetchHooks Function({bool partVehiclesRefs})
    >;
typedef $$PartVehiclesTableCreateCompanionBuilder =
    PartVehiclesCompanion Function({
      required String partId,
      required String vehicleId,
      Value<int> rowid,
    });
typedef $$PartVehiclesTableUpdateCompanionBuilder =
    PartVehiclesCompanion Function({
      Value<String> partId,
      Value<String> vehicleId,
      Value<int> rowid,
    });

final class $$PartVehiclesTableReferences
    extends BaseReferences<_$AppDatabase, $PartVehiclesTable, PartVehicleRow> {
  $$PartVehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PartsTable _partIdTable(_$AppDatabase db) => db.parts.createAlias(
    $_aliasNameGenerator(db.partVehicles.partId, db.parts.id),
  );

  $$PartsTableProcessedTableManager get partId {
    final $_column = $_itemColumn<String>('part_id')!;

    final manager = $$PartsTableTableManager(
      $_db,
      $_db.parts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_partIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PartVehiclesTableFilterComposer
    extends Composer<_$AppDatabase, $PartVehiclesTable> {
  $$PartVehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnFilters(column),
  );

  $$PartsTableFilterComposer get partId {
    final $$PartsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partId,
      referencedTable: $db.parts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartsTableFilterComposer(
            $db: $db,
            $table: $db.parts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartVehiclesTableOrderingComposer
    extends Composer<_$AppDatabase, $PartVehiclesTable> {
  $$PartVehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get vehicleId => $composableBuilder(
    column: $table.vehicleId,
    builder: (column) => ColumnOrderings(column),
  );

  $$PartsTableOrderingComposer get partId {
    final $$PartsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partId,
      referencedTable: $db.parts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartsTableOrderingComposer(
            $db: $db,
            $table: $db.parts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartVehiclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartVehiclesTable> {
  $$PartVehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get vehicleId =>
      $composableBuilder(column: $table.vehicleId, builder: (column) => column);

  $$PartsTableAnnotationComposer get partId {
    final $$PartsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.partId,
      referencedTable: $db.parts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PartsTableAnnotationComposer(
            $db: $db,
            $table: $db.parts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PartVehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartVehiclesTable,
          PartVehicleRow,
          $$PartVehiclesTableFilterComposer,
          $$PartVehiclesTableOrderingComposer,
          $$PartVehiclesTableAnnotationComposer,
          $$PartVehiclesTableCreateCompanionBuilder,
          $$PartVehiclesTableUpdateCompanionBuilder,
          (PartVehicleRow, $$PartVehiclesTableReferences),
          PartVehicleRow,
          PrefetchHooks Function({bool partId})
        > {
  $$PartVehiclesTableTableManager(_$AppDatabase db, $PartVehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartVehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartVehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartVehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> partId = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartVehiclesCompanion(
                partId: partId,
                vehicleId: vehicleId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String partId,
                required String vehicleId,
                Value<int> rowid = const Value.absent(),
              }) => PartVehiclesCompanion.insert(
                partId: partId,
                vehicleId: vehicleId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PartVehiclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({partId = false}) {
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
                    if (partId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.partId,
                                referencedTable: $$PartVehiclesTableReferences
                                    ._partIdTable(db),
                                referencedColumn: $$PartVehiclesTableReferences
                                    ._partIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$PartVehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartVehiclesTable,
      PartVehicleRow,
      $$PartVehiclesTableFilterComposer,
      $$PartVehiclesTableOrderingComposer,
      $$PartVehiclesTableAnnotationComposer,
      $$PartVehiclesTableCreateCompanionBuilder,
      $$PartVehiclesTableUpdateCompanionBuilder,
      (PartVehicleRow, $$PartVehiclesTableReferences),
      PartVehicleRow,
      PrefetchHooks Function({bool partId})
    >;
typedef $$PartOrdersTableCreateCompanionBuilder =
    PartOrdersCompanion Function({
      required String id,
      Value<String?> partId,
      required String partName,
      required int quantity,
      Value<String> unit,
      Value<String?> vendor,
      Value<int?> priceCents,
      required DateTime orderedOn,
      Value<DateTime?> expectedOn,
      Value<DateTime?> receivedOn,
      required String status,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$PartOrdersTableUpdateCompanionBuilder =
    PartOrdersCompanion Function({
      Value<String> id,
      Value<String?> partId,
      Value<String> partName,
      Value<int> quantity,
      Value<String> unit,
      Value<String?> vendor,
      Value<int?> priceCents,
      Value<DateTime> orderedOn,
      Value<DateTime?> expectedOn,
      Value<DateTime?> receivedOn,
      Value<String> status,
      Value<String?> notes,
      Value<int> rowid,
    });

class $$PartOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $PartOrdersTable> {
  $$PartOrdersTableFilterComposer({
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

  ColumnFilters<String> get partId => $composableBuilder(
    column: $table.partId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vendor => $composableBuilder(
    column: $table.vendor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceCents => $composableBuilder(
    column: $table.priceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get orderedOn => $composableBuilder(
    column: $table.orderedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expectedOn => $composableBuilder(
    column: $table.expectedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get receivedOn => $composableBuilder(
    column: $table.receivedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PartOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $PartOrdersTable> {
  $$PartOrdersTableOrderingComposer({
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

  ColumnOrderings<String> get partId => $composableBuilder(
    column: $table.partId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partName => $composableBuilder(
    column: $table.partName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vendor => $composableBuilder(
    column: $table.vendor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceCents => $composableBuilder(
    column: $table.priceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get orderedOn => $composableBuilder(
    column: $table.orderedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expectedOn => $composableBuilder(
    column: $table.expectedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get receivedOn => $composableBuilder(
    column: $table.receivedOn,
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
}

class $$PartOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartOrdersTable> {
  $$PartOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get partId =>
      $composableBuilder(column: $table.partId, builder: (column) => column);

  GeneratedColumn<String> get partName =>
      $composableBuilder(column: $table.partName, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get vendor =>
      $composableBuilder(column: $table.vendor, builder: (column) => column);

  GeneratedColumn<int> get priceCents => $composableBuilder(
    column: $table.priceCents,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get orderedOn =>
      $composableBuilder(column: $table.orderedOn, builder: (column) => column);

  GeneratedColumn<DateTime> get expectedOn => $composableBuilder(
    column: $table.expectedOn,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get receivedOn => $composableBuilder(
    column: $table.receivedOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$PartOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartOrdersTable,
          PartOrderRow,
          $$PartOrdersTableFilterComposer,
          $$PartOrdersTableOrderingComposer,
          $$PartOrdersTableAnnotationComposer,
          $$PartOrdersTableCreateCompanionBuilder,
          $$PartOrdersTableUpdateCompanionBuilder,
          (
            PartOrderRow,
            BaseReferences<_$AppDatabase, $PartOrdersTable, PartOrderRow>,
          ),
          PartOrderRow,
          PrefetchHooks Function()
        > {
  $$PartOrdersTableTableManager(_$AppDatabase db, $PartOrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> partId = const Value.absent(),
                Value<String> partName = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String?> vendor = const Value.absent(),
                Value<int?> priceCents = const Value.absent(),
                Value<DateTime> orderedOn = const Value.absent(),
                Value<DateTime?> expectedOn = const Value.absent(),
                Value<DateTime?> receivedOn = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartOrdersCompanion(
                id: id,
                partId: partId,
                partName: partName,
                quantity: quantity,
                unit: unit,
                vendor: vendor,
                priceCents: priceCents,
                orderedOn: orderedOn,
                expectedOn: expectedOn,
                receivedOn: receivedOn,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> partId = const Value.absent(),
                required String partName,
                required int quantity,
                Value<String> unit = const Value.absent(),
                Value<String?> vendor = const Value.absent(),
                Value<int?> priceCents = const Value.absent(),
                required DateTime orderedOn,
                Value<DateTime?> expectedOn = const Value.absent(),
                Value<DateTime?> receivedOn = const Value.absent(),
                required String status,
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PartOrdersCompanion.insert(
                id: id,
                partId: partId,
                partName: partName,
                quantity: quantity,
                unit: unit,
                vendor: vendor,
                priceCents: priceCents,
                orderedOn: orderedOn,
                expectedOn: expectedOn,
                receivedOn: receivedOn,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PartOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartOrdersTable,
      PartOrderRow,
      $$PartOrdersTableFilterComposer,
      $$PartOrdersTableOrderingComposer,
      $$PartOrdersTableAnnotationComposer,
      $$PartOrdersTableCreateCompanionBuilder,
      $$PartOrdersTableUpdateCompanionBuilder,
      (
        PartOrderRow,
        BaseReferences<_$AppDatabase, $PartOrdersTable, PartOrderRow>,
      ),
      PartOrderRow,
      PrefetchHooks Function()
    >;
typedef $$RecallsTableCreateCompanionBuilder =
    RecallsCompanion Function({
      required String campaignId,
      required String vehicleId,
      required String summary,
      required RecallStatus status,
      Value<DateTime?> reportedOn,
      Value<String?> component,
      Value<String?> consequence,
      Value<String?> remedy,
      Value<bool> parkIt,
      Value<bool> parkOutside,
      Value<int> rowid,
    });
typedef $$RecallsTableUpdateCompanionBuilder =
    RecallsCompanion Function({
      Value<String> campaignId,
      Value<String> vehicleId,
      Value<String> summary,
      Value<RecallStatus> status,
      Value<DateTime?> reportedOn,
      Value<String?> component,
      Value<String?> consequence,
      Value<String?> remedy,
      Value<bool> parkIt,
      Value<bool> parkOutside,
      Value<int> rowid,
    });

final class $$RecallsTableReferences
    extends BaseReferences<_$AppDatabase, $RecallsTable, RecallRow> {
  $$RecallsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) => db.vehicles
      .createAlias($_aliasNameGenerator(db.recalls.vehicleId, db.vehicles.id));

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecallsTableFilterComposer
    extends Composer<_$AppDatabase, $RecallsTable> {
  $$RecallsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<RecallStatus, RecallStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get reportedOn => $composableBuilder(
    column: $table.reportedOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get component => $composableBuilder(
    column: $table.component,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consequence => $composableBuilder(
    column: $table.consequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remedy => $composableBuilder(
    column: $table.remedy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get parkIt => $composableBuilder(
    column: $table.parkIt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get parkOutside => $composableBuilder(
    column: $table.parkOutside,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecallsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecallsTable> {
  $$RecallsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reportedOn => $composableBuilder(
    column: $table.reportedOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get component => $composableBuilder(
    column: $table.component,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consequence => $composableBuilder(
    column: $table.consequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remedy => $composableBuilder(
    column: $table.remedy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get parkIt => $composableBuilder(
    column: $table.parkIt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get parkOutside => $composableBuilder(
    column: $table.parkOutside,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecallsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecallsTable> {
  $$RecallsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get campaignId => $composableBuilder(
    column: $table.campaignId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumnWithTypeConverter<RecallStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get reportedOn => $composableBuilder(
    column: $table.reportedOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get component =>
      $composableBuilder(column: $table.component, builder: (column) => column);

  GeneratedColumn<String> get consequence => $composableBuilder(
    column: $table.consequence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get remedy =>
      $composableBuilder(column: $table.remedy, builder: (column) => column);

  GeneratedColumn<bool> get parkIt =>
      $composableBuilder(column: $table.parkIt, builder: (column) => column);

  GeneratedColumn<bool> get parkOutside => $composableBuilder(
    column: $table.parkOutside,
    builder: (column) => column,
  );

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecallsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecallsTable,
          RecallRow,
          $$RecallsTableFilterComposer,
          $$RecallsTableOrderingComposer,
          $$RecallsTableAnnotationComposer,
          $$RecallsTableCreateCompanionBuilder,
          $$RecallsTableUpdateCompanionBuilder,
          (RecallRow, $$RecallsTableReferences),
          RecallRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$RecallsTableTableManager(_$AppDatabase db, $RecallsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecallsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecallsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecallsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> campaignId = const Value.absent(),
                Value<String> vehicleId = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<RecallStatus> status = const Value.absent(),
                Value<DateTime?> reportedOn = const Value.absent(),
                Value<String?> component = const Value.absent(),
                Value<String?> consequence = const Value.absent(),
                Value<String?> remedy = const Value.absent(),
                Value<bool> parkIt = const Value.absent(),
                Value<bool> parkOutside = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecallsCompanion(
                campaignId: campaignId,
                vehicleId: vehicleId,
                summary: summary,
                status: status,
                reportedOn: reportedOn,
                component: component,
                consequence: consequence,
                remedy: remedy,
                parkIt: parkIt,
                parkOutside: parkOutside,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String campaignId,
                required String vehicleId,
                required String summary,
                required RecallStatus status,
                Value<DateTime?> reportedOn = const Value.absent(),
                Value<String?> component = const Value.absent(),
                Value<String?> consequence = const Value.absent(),
                Value<String?> remedy = const Value.absent(),
                Value<bool> parkIt = const Value.absent(),
                Value<bool> parkOutside = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecallsCompanion.insert(
                campaignId: campaignId,
                vehicleId: vehicleId,
                summary: summary,
                status: status,
                reportedOn: reportedOn,
                component: component,
                consequence: consequence,
                remedy: remedy,
                parkIt: parkIt,
                parkOutside: parkOutside,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecallsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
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
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$RecallsTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$RecallsTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$RecallsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecallsTable,
      RecallRow,
      $$RecallsTableFilterComposer,
      $$RecallsTableOrderingComposer,
      $$RecallsTableAnnotationComposer,
      $$RecallsTableCreateCompanionBuilder,
      $$RecallsTableUpdateCompanionBuilder,
      (RecallRow, $$RecallsTableReferences),
      RecallRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$RecallChecksTableCreateCompanionBuilder =
    RecallChecksCompanion Function({
      required String vehicleId,
      required DateTime checkedAt,
      Value<int> rowid,
    });
typedef $$RecallChecksTableUpdateCompanionBuilder =
    RecallChecksCompanion Function({
      Value<String> vehicleId,
      Value<DateTime> checkedAt,
      Value<int> rowid,
    });

final class $$RecallChecksTableReferences
    extends BaseReferences<_$AppDatabase, $RecallChecksTable, RecallCheckRow> {
  $$RecallChecksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias(
        $_aliasNameGenerator(db.recallChecks.vehicleId, db.vehicles.id),
      );

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<String>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager(
      $_db,
      $_db.vehicles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecallChecksTableFilterComposer
    extends Composer<_$AppDatabase, $RecallChecksTable> {
  $$RecallChecksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecallChecksTableOrderingComposer
    extends Composer<_$AppDatabase, $RecallChecksTable> {
  $$RecallChecksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecallChecksTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecallChecksTable> {
  $$RecallChecksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get checkedAt =>
      $composableBuilder(column: $table.checkedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecallChecksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecallChecksTable,
          RecallCheckRow,
          $$RecallChecksTableFilterComposer,
          $$RecallChecksTableOrderingComposer,
          $$RecallChecksTableAnnotationComposer,
          $$RecallChecksTableCreateCompanionBuilder,
          $$RecallChecksTableUpdateCompanionBuilder,
          (RecallCheckRow, $$RecallChecksTableReferences),
          RecallCheckRow,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$RecallChecksTableTableManager(_$AppDatabase db, $RecallChecksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecallChecksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecallChecksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecallChecksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> vehicleId = const Value.absent(),
                Value<DateTime> checkedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecallChecksCompanion(
                vehicleId: vehicleId,
                checkedAt: checkedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String vehicleId,
                required DateTime checkedAt,
                Value<int> rowid = const Value.absent(),
              }) => RecallChecksCompanion.insert(
                vehicleId: vehicleId,
                checkedAt: checkedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RecallChecksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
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
                    if (vehicleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vehicleId,
                                referencedTable: $$RecallChecksTableReferences
                                    ._vehicleIdTable(db),
                                referencedColumn: $$RecallChecksTableReferences
                                    ._vehicleIdTable(db)
                                    .id,
                              )
                              as T;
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

typedef $$RecallChecksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecallChecksTable,
      RecallCheckRow,
      $$RecallChecksTableFilterComposer,
      $$RecallChecksTableOrderingComposer,
      $$RecallChecksTableAnnotationComposer,
      $$RecallChecksTableCreateCompanionBuilder,
      $$RecallChecksTableUpdateCompanionBuilder,
      (RecallCheckRow, $$RecallChecksTableReferences),
      RecallCheckRow,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$GuidesTableCreateCompanionBuilder =
    GuidesCompanion Function({
      required String id,
      required String title,
      Value<String?> kicker,
      required GuideDifficulty difficulty,
      required int durationMinutes,
      required String body,
      Value<int> rowid,
    });
typedef $$GuidesTableUpdateCompanionBuilder =
    GuidesCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String?> kicker,
      Value<GuideDifficulty> difficulty,
      Value<int> durationMinutes,
      Value<String> body,
      Value<int> rowid,
    });

class $$GuidesTableFilterComposer
    extends Composer<_$AppDatabase, $GuidesTable> {
  $$GuidesTableFilterComposer({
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

  ColumnFilters<String> get kicker => $composableBuilder(
    column: $table.kicker,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<GuideDifficulty, GuideDifficulty, String>
  get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GuidesTableOrderingComposer
    extends Composer<_$AppDatabase, $GuidesTable> {
  $$GuidesTableOrderingComposer({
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

  ColumnOrderings<String> get kicker => $composableBuilder(
    column: $table.kicker,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GuidesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GuidesTable> {
  $$GuidesTableAnnotationComposer({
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

  GeneratedColumn<String> get kicker =>
      $composableBuilder(column: $table.kicker, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GuideDifficulty, String> get difficulty =>
      $composableBuilder(
        column: $table.difficulty,
        builder: (column) => column,
      );

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);
}

class $$GuidesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GuidesTable,
          GuideRow,
          $$GuidesTableFilterComposer,
          $$GuidesTableOrderingComposer,
          $$GuidesTableAnnotationComposer,
          $$GuidesTableCreateCompanionBuilder,
          $$GuidesTableUpdateCompanionBuilder,
          (GuideRow, BaseReferences<_$AppDatabase, $GuidesTable, GuideRow>),
          GuideRow,
          PrefetchHooks Function()
        > {
  $$GuidesTableTableManager(_$AppDatabase db, $GuidesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GuidesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GuidesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GuidesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> kicker = const Value.absent(),
                Value<GuideDifficulty> difficulty = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GuidesCompanion(
                id: id,
                title: title,
                kicker: kicker,
                difficulty: difficulty,
                durationMinutes: durationMinutes,
                body: body,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String?> kicker = const Value.absent(),
                required GuideDifficulty difficulty,
                required int durationMinutes,
                required String body,
                Value<int> rowid = const Value.absent(),
              }) => GuidesCompanion.insert(
                id: id,
                title: title,
                kicker: kicker,
                difficulty: difficulty,
                durationMinutes: durationMinutes,
                body: body,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GuidesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GuidesTable,
      GuideRow,
      $$GuidesTableFilterComposer,
      $$GuidesTableOrderingComposer,
      $$GuidesTableAnnotationComposer,
      $$GuidesTableCreateCompanionBuilder,
      $$GuidesTableUpdateCompanionBuilder,
      (GuideRow, BaseReferences<_$AppDatabase, $GuidesTable, GuideRow>),
      GuideRow,
      PrefetchHooks Function()
    >;
typedef $$SavedGuidesTableCreateCompanionBuilder =
    SavedGuidesCompanion Function({
      required String guideId,
      required DateTime savedAt,
      Value<int> rowid,
    });
typedef $$SavedGuidesTableUpdateCompanionBuilder =
    SavedGuidesCompanion Function({
      Value<String> guideId,
      Value<DateTime> savedAt,
      Value<int> rowid,
    });

class $$SavedGuidesTableFilterComposer
    extends Composer<_$AppDatabase, $SavedGuidesTable> {
  $$SavedGuidesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get guideId => $composableBuilder(
    column: $table.guideId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedGuidesTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedGuidesTable> {
  $$SavedGuidesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get guideId => $composableBuilder(
    column: $table.guideId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedGuidesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedGuidesTable> {
  $$SavedGuidesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get guideId =>
      $composableBuilder(column: $table.guideId, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$SavedGuidesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SavedGuidesTable,
          SavedGuideRow,
          $$SavedGuidesTableFilterComposer,
          $$SavedGuidesTableOrderingComposer,
          $$SavedGuidesTableAnnotationComposer,
          $$SavedGuidesTableCreateCompanionBuilder,
          $$SavedGuidesTableUpdateCompanionBuilder,
          (
            SavedGuideRow,
            BaseReferences<_$AppDatabase, $SavedGuidesTable, SavedGuideRow>,
          ),
          SavedGuideRow,
          PrefetchHooks Function()
        > {
  $$SavedGuidesTableTableManager(_$AppDatabase db, $SavedGuidesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedGuidesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedGuidesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedGuidesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> guideId = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SavedGuidesCompanion(
                guideId: guideId,
                savedAt: savedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String guideId,
                required DateTime savedAt,
                Value<int> rowid = const Value.absent(),
              }) => SavedGuidesCompanion.insert(
                guideId: guideId,
                savedAt: savedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedGuidesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SavedGuidesTable,
      SavedGuideRow,
      $$SavedGuidesTableFilterComposer,
      $$SavedGuidesTableOrderingComposer,
      $$SavedGuidesTableAnnotationComposer,
      $$SavedGuidesTableCreateCompanionBuilder,
      $$SavedGuidesTableUpdateCompanionBuilder,
      (
        SavedGuideRow,
        BaseReferences<_$AppDatabase, $SavedGuidesTable, SavedGuideRow>,
      ),
      SavedGuideRow,
      PrefetchHooks Function()
    >;
typedef $$ReminderLogTableCreateCompanionBuilder =
    ReminderLogCompanion Function({
      required String key,
      required DateTime fireAt,
      Value<int> rowid,
    });
typedef $$ReminderLogTableUpdateCompanionBuilder =
    ReminderLogCompanion Function({
      Value<String> key,
      Value<DateTime> fireAt,
      Value<int> rowid,
    });

class $$ReminderLogTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderLogTable> {
  $$ReminderLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fireAt => $composableBuilder(
    column: $table.fireAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderLogTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderLogTable> {
  $$ReminderLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fireAt => $composableBuilder(
    column: $table.fireAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderLogTable> {
  $$ReminderLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<DateTime> get fireAt =>
      $composableBuilder(column: $table.fireAt, builder: (column) => column);
}

class $$ReminderLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderLogTable,
          ReminderLogRow,
          $$ReminderLogTableFilterComposer,
          $$ReminderLogTableOrderingComposer,
          $$ReminderLogTableAnnotationComposer,
          $$ReminderLogTableCreateCompanionBuilder,
          $$ReminderLogTableUpdateCompanionBuilder,
          (
            ReminderLogRow,
            BaseReferences<_$AppDatabase, $ReminderLogTable, ReminderLogRow>,
          ),
          ReminderLogRow,
          PrefetchHooks Function()
        > {
  $$ReminderLogTableTableManager(_$AppDatabase db, $ReminderLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<DateTime> fireAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) =>
                  ReminderLogCompanion(key: key, fireAt: fireAt, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required DateTime fireAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderLogCompanion.insert(
                key: key,
                fireAt: fireAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderLogTable,
      ReminderLogRow,
      $$ReminderLogTableFilterComposer,
      $$ReminderLogTableOrderingComposer,
      $$ReminderLogTableAnnotationComposer,
      $$ReminderLogTableCreateCompanionBuilder,
      $$ReminderLogTableUpdateCompanionBuilder,
      (
        ReminderLogRow,
        BaseReferences<_$AppDatabase, $ReminderLogTable, ReminderLogRow>,
      ),
      ReminderLogRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$VehiclesTableTableManager get vehicles =>
      $$VehiclesTableTableManager(_db, _db.vehicles);
  $$OdometerReadingsTableTableManager get odometerReadings =>
      $$OdometerReadingsTableTableManager(_db, _db.odometerReadings);
  $$ModsTableTableManager get mods => $$ModsTableTableManager(_db, _db.mods);
  $$ModTemplatesTableTableManager get modTemplates =>
      $$ModTemplatesTableTableManager(_db, _db.modTemplates);
  $$ServiceItemsTableTableManager get serviceItems =>
      $$ServiceItemsTableTableManager(_db, _db.serviceItems);
  $$ServiceItemPartsTableTableManager get serviceItemParts =>
      $$ServiceItemPartsTableTableManager(_db, _db.serviceItemParts);
  $$ServiceLogEntriesTableTableManager get serviceLogEntries =>
      $$ServiceLogEntriesTableTableManager(_db, _db.serviceLogEntries);
  $$ServiceLogItemsTableTableManager get serviceLogItems =>
      $$ServiceLogItemsTableTableManager(_db, _db.serviceLogItems);
  $$ServiceLogReceiptsTableTableManager get serviceLogReceipts =>
      $$ServiceLogReceiptsTableTableManager(_db, _db.serviceLogReceipts);
  $$PartsTableTableManager get parts =>
      $$PartsTableTableManager(_db, _db.parts);
  $$PartVehiclesTableTableManager get partVehicles =>
      $$PartVehiclesTableTableManager(_db, _db.partVehicles);
  $$PartOrdersTableTableManager get partOrders =>
      $$PartOrdersTableTableManager(_db, _db.partOrders);
  $$RecallsTableTableManager get recalls =>
      $$RecallsTableTableManager(_db, _db.recalls);
  $$RecallChecksTableTableManager get recallChecks =>
      $$RecallChecksTableTableManager(_db, _db.recallChecks);
  $$GuidesTableTableManager get guides =>
      $$GuidesTableTableManager(_db, _db.guides);
  $$SavedGuidesTableTableManager get savedGuides =>
      $$SavedGuidesTableTableManager(_db, _db.savedGuides);
  $$ReminderLogTableTableManager get reminderLog =>
      $$ReminderLogTableTableManager(_db, _db.reminderLog);
}
