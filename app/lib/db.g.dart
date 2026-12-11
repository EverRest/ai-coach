// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db.dart';

// ignore_for_file: type=lint
class $SettingsTable extends Settings with TableInfo<$SettingsTable, Setting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Setting> instance, {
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
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  Setting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Setting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class Setting extends DataClass implements Insertable<Setting> {
  final String key;
  final String value;
  const Setting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory Setting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Setting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  Setting copyWith({String? key, String? value}) =>
      Setting(key: key ?? this.key, value: value ?? this.value);
  Setting copyWithCompanion(SettingsCompanion data) {
    return Setting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Setting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Setting && other.key == this.key && other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<Setting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<Setting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<String> workoutId = GeneratedColumn<String>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workoutJsonMeta = const VerificationMeta(
    'workoutJson',
  );
  @override
  late final GeneratedColumn<String> workoutJson = GeneratedColumn<String>(
    'workout_json',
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
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMsMeta = const VerificationMeta(
    'activeMs',
  );
  @override
  late final GeneratedColumn<int> activeMs = GeneratedColumn<int>(
    'active_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<String> completed = GeneratedColumn<String>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skippedMeta = const VerificationMeta(
    'skipped',
  );
  @override
  late final GeneratedColumn<String> skipped = GeneratedColumn<String>(
    'skipped',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stopReasonMeta = const VerificationMeta(
    'stopReason',
  );
  @override
  late final GeneratedColumn<String> stopReason = GeneratedColumn<String>(
    'stop_reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effortMeta = const VerificationMeta('effort');
  @override
  late final GeneratedColumn<int> effort = GeneratedColumn<int>(
    'effort',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _ratingsMeta = const VerificationMeta(
    'ratings',
  );
  @override
  late final GeneratedColumn<String> ratings = GeneratedColumn<String>(
    'ratings',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workoutId,
    workoutJson,
    startedAt,
    endedAt,
    activeMs,
    completed,
    skipped,
    stopReason,
    effort,
    note,
    ratings,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('workout_json')) {
      context.handle(
        _workoutJsonMeta,
        workoutJson.isAcceptableOrUnknown(
          data['workout_json']!,
          _workoutJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutJsonMeta);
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
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('active_ms')) {
      context.handle(
        _activeMsMeta,
        activeMs.isAcceptableOrUnknown(data['active_ms']!, _activeMsMeta),
      );
    } else if (isInserting) {
      context.missing(_activeMsMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    } else if (isInserting) {
      context.missing(_completedMeta);
    }
    if (data.containsKey('skipped')) {
      context.handle(
        _skippedMeta,
        skipped.isAcceptableOrUnknown(data['skipped']!, _skippedMeta),
      );
    } else if (isInserting) {
      context.missing(_skippedMeta);
    }
    if (data.containsKey('stop_reason')) {
      context.handle(
        _stopReasonMeta,
        stopReason.isAcceptableOrUnknown(data['stop_reason']!, _stopReasonMeta),
      );
    } else if (isInserting) {
      context.missing(_stopReasonMeta);
    }
    if (data.containsKey('effort')) {
      context.handle(
        _effortMeta,
        effort.isAcceptableOrUnknown(data['effort']!, _effortMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('ratings')) {
      context.handle(
        _ratingsMeta,
        ratings.isAcceptableOrUnknown(data['ratings']!, _ratingsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_id'],
      )!,
      workoutJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_json'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      activeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_ms'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed'],
      )!,
      skipped: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skipped'],
      )!,
      stopReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stop_reason'],
      )!,
      effort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}effort'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      ratings: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ratings'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final String workoutId;

  /// A copy of the workout as it was run.
  final String workoutJson;
  final DateTime startedAt;
  final DateTime endedAt;
  final int activeMs;

  /// JSON lists of timeline indexes.
  final String completed;
  final String skipped;
  final String stopReason;
  final int? effort;
  final String? note;

  /// JSON object: criterion → 1 to 5.
  final String ratings;
  const Session({
    required this.id,
    required this.workoutId,
    required this.workoutJson,
    required this.startedAt,
    required this.endedAt,
    required this.activeMs,
    required this.completed,
    required this.skipped,
    required this.stopReason,
    this.effort,
    this.note,
    required this.ratings,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_id'] = Variable<String>(workoutId);
    map['workout_json'] = Variable<String>(workoutJson);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    map['active_ms'] = Variable<int>(activeMs);
    map['completed'] = Variable<String>(completed);
    map['skipped'] = Variable<String>(skipped);
    map['stop_reason'] = Variable<String>(stopReason);
    if (!nullToAbsent || effort != null) {
      map['effort'] = Variable<int>(effort);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['ratings'] = Variable<String>(ratings);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      workoutId: Value(workoutId),
      workoutJson: Value(workoutJson),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      activeMs: Value(activeMs),
      completed: Value(completed),
      skipped: Value(skipped),
      stopReason: Value(stopReason),
      effort: effort == null && nullToAbsent
          ? const Value.absent()
          : Value(effort),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      ratings: Value(ratings),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      workoutId: serializer.fromJson<String>(json['workoutId']),
      workoutJson: serializer.fromJson<String>(json['workoutJson']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      activeMs: serializer.fromJson<int>(json['activeMs']),
      completed: serializer.fromJson<String>(json['completed']),
      skipped: serializer.fromJson<String>(json['skipped']),
      stopReason: serializer.fromJson<String>(json['stopReason']),
      effort: serializer.fromJson<int?>(json['effort']),
      note: serializer.fromJson<String?>(json['note']),
      ratings: serializer.fromJson<String>(json['ratings']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutId': serializer.toJson<String>(workoutId),
      'workoutJson': serializer.toJson<String>(workoutJson),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'activeMs': serializer.toJson<int>(activeMs),
      'completed': serializer.toJson<String>(completed),
      'skipped': serializer.toJson<String>(skipped),
      'stopReason': serializer.toJson<String>(stopReason),
      'effort': serializer.toJson<int?>(effort),
      'note': serializer.toJson<String?>(note),
      'ratings': serializer.toJson<String>(ratings),
    };
  }

  Session copyWith({
    String? id,
    String? workoutId,
    String? workoutJson,
    DateTime? startedAt,
    DateTime? endedAt,
    int? activeMs,
    String? completed,
    String? skipped,
    String? stopReason,
    Value<int?> effort = const Value.absent(),
    Value<String?> note = const Value.absent(),
    String? ratings,
  }) => Session(
    id: id ?? this.id,
    workoutId: workoutId ?? this.workoutId,
    workoutJson: workoutJson ?? this.workoutJson,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    activeMs: activeMs ?? this.activeMs,
    completed: completed ?? this.completed,
    skipped: skipped ?? this.skipped,
    stopReason: stopReason ?? this.stopReason,
    effort: effort.present ? effort.value : this.effort,
    note: note.present ? note.value : this.note,
    ratings: ratings ?? this.ratings,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      workoutJson: data.workoutJson.present
          ? data.workoutJson.value
          : this.workoutJson,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      activeMs: data.activeMs.present ? data.activeMs.value : this.activeMs,
      completed: data.completed.present ? data.completed.value : this.completed,
      skipped: data.skipped.present ? data.skipped.value : this.skipped,
      stopReason: data.stopReason.present
          ? data.stopReason.value
          : this.stopReason,
      effort: data.effort.present ? data.effort.value : this.effort,
      note: data.note.present ? data.note.value : this.note,
      ratings: data.ratings.present ? data.ratings.value : this.ratings,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('workoutJson: $workoutJson, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('activeMs: $activeMs, ')
          ..write('completed: $completed, ')
          ..write('skipped: $skipped, ')
          ..write('stopReason: $stopReason, ')
          ..write('effort: $effort, ')
          ..write('note: $note, ')
          ..write('ratings: $ratings')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workoutId,
    workoutJson,
    startedAt,
    endedAt,
    activeMs,
    completed,
    skipped,
    stopReason,
    effort,
    note,
    ratings,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.workoutId == this.workoutId &&
          other.workoutJson == this.workoutJson &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.activeMs == this.activeMs &&
          other.completed == this.completed &&
          other.skipped == this.skipped &&
          other.stopReason == this.stopReason &&
          other.effort == this.effort &&
          other.note == this.note &&
          other.ratings == this.ratings);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<String> workoutId;
  final Value<String> workoutJson;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<int> activeMs;
  final Value<String> completed;
  final Value<String> skipped;
  final Value<String> stopReason;
  final Value<int?> effort;
  final Value<String?> note;
  final Value<String> ratings;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.workoutId = const Value.absent(),
    this.workoutJson = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.activeMs = const Value.absent(),
    this.completed = const Value.absent(),
    this.skipped = const Value.absent(),
    this.stopReason = const Value.absent(),
    this.effort = const Value.absent(),
    this.note = const Value.absent(),
    this.ratings = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required String workoutId,
    required String workoutJson,
    required DateTime startedAt,
    required DateTime endedAt,
    required int activeMs,
    required String completed,
    required String skipped,
    required String stopReason,
    this.effort = const Value.absent(),
    this.note = const Value.absent(),
    this.ratings = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workoutId = Value(workoutId),
       workoutJson = Value(workoutJson),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       activeMs = Value(activeMs),
       completed = Value(completed),
       skipped = Value(skipped),
       stopReason = Value(stopReason);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<String>? workoutId,
    Expression<String>? workoutJson,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? activeMs,
    Expression<String>? completed,
    Expression<String>? skipped,
    Expression<String>? stopReason,
    Expression<int>? effort,
    Expression<String>? note,
    Expression<String>? ratings,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutId != null) 'workout_id': workoutId,
      if (workoutJson != null) 'workout_json': workoutJson,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (activeMs != null) 'active_ms': activeMs,
      if (completed != null) 'completed': completed,
      if (skipped != null) 'skipped': skipped,
      if (stopReason != null) 'stop_reason': stopReason,
      if (effort != null) 'effort': effort,
      if (note != null) 'note': note,
      if (ratings != null) 'ratings': ratings,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? workoutId,
    Value<String>? workoutJson,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<int>? activeMs,
    Value<String>? completed,
    Value<String>? skipped,
    Value<String>? stopReason,
    Value<int?>? effort,
    Value<String?>? note,
    Value<String>? ratings,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      workoutId: workoutId ?? this.workoutId,
      workoutJson: workoutJson ?? this.workoutJson,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      activeMs: activeMs ?? this.activeMs,
      completed: completed ?? this.completed,
      skipped: skipped ?? this.skipped,
      stopReason: stopReason ?? this.stopReason,
      effort: effort ?? this.effort,
      note: note ?? this.note,
      ratings: ratings ?? this.ratings,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<String>(workoutId.value);
    }
    if (workoutJson.present) {
      map['workout_json'] = Variable<String>(workoutJson.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (activeMs.present) {
      map['active_ms'] = Variable<int>(activeMs.value);
    }
    if (completed.present) {
      map['completed'] = Variable<String>(completed.value);
    }
    if (skipped.present) {
      map['skipped'] = Variable<String>(skipped.value);
    }
    if (stopReason.present) {
      map['stop_reason'] = Variable<String>(stopReason.value);
    }
    if (effort.present) {
      map['effort'] = Variable<int>(effort.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (ratings.present) {
      map['ratings'] = Variable<String>(ratings.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('workoutJson: $workoutJson, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('activeMs: $activeMs, ')
          ..write('completed: $completed, ')
          ..write('skipped: $skipped, ')
          ..write('stopReason: $stopReason, ')
          ..write('effort: $effort, ')
          ..write('note: $note, ')
          ..write('ratings: $ratings, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SavedRunsTable extends SavedRuns
    with TableInfo<$SavedRunsTable, SavedRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _workoutJsonMeta = const VerificationMeta(
    'workoutJson',
  );
  @override
  late final GeneratedColumn<String> workoutJson = GeneratedColumn<String>(
    'workout_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemIndexMeta = const VerificationMeta(
    'itemIndex',
  );
  @override
  late final GeneratedColumn<int> itemIndex = GeneratedColumn<int>(
    'item_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activeMsMeta = const VerificationMeta(
    'activeMs',
  );
  @override
  late final GeneratedColumn<int> activeMs = GeneratedColumn<int>(
    'active_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<String> completed = GeneratedColumn<String>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skippedMeta = const VerificationMeta(
    'skipped',
  );
  @override
  late final GeneratedColumn<String> skipped = GeneratedColumn<String>(
    'skipped',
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
  List<GeneratedColumn> get $columns => [
    id,
    workoutJson,
    itemIndex,
    activeMs,
    completed,
    skipped,
    startedAt,
    savedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SavedRun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('workout_json')) {
      context.handle(
        _workoutJsonMeta,
        workoutJson.isAcceptableOrUnknown(
          data['workout_json']!,
          _workoutJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutJsonMeta);
    }
    if (data.containsKey('item_index')) {
      context.handle(
        _itemIndexMeta,
        itemIndex.isAcceptableOrUnknown(data['item_index']!, _itemIndexMeta),
      );
    } else if (isInserting) {
      context.missing(_itemIndexMeta);
    }
    if (data.containsKey('active_ms')) {
      context.handle(
        _activeMsMeta,
        activeMs.isAcceptableOrUnknown(data['active_ms']!, _activeMsMeta),
      );
    } else if (isInserting) {
      context.missing(_activeMsMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    } else if (isInserting) {
      context.missing(_completedMeta);
    }
    if (data.containsKey('skipped')) {
      context.handle(
        _skippedMeta,
        skipped.isAcceptableOrUnknown(data['skipped']!, _skippedMeta),
      );
    } else if (isInserting) {
      context.missing(_skippedMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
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
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedRun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      workoutJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_json'],
      )!,
      itemIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_index'],
      )!,
      activeMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_ms'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed'],
      )!,
      skipped: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skipped'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $SavedRunsTable createAlias(String alias) {
    return $SavedRunsTable(attachedDatabase, alias);
  }
}

class SavedRun extends DataClass implements Insertable<SavedRun> {
  final int id;
  final String workoutJson;
  final int itemIndex;
  final int activeMs;
  final String completed;
  final String skipped;
  final DateTime startedAt;
  final DateTime savedAt;
  const SavedRun({
    required this.id,
    required this.workoutJson,
    required this.itemIndex,
    required this.activeMs,
    required this.completed,
    required this.skipped,
    required this.startedAt,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['workout_json'] = Variable<String>(workoutJson);
    map['item_index'] = Variable<int>(itemIndex);
    map['active_ms'] = Variable<int>(activeMs);
    map['completed'] = Variable<String>(completed);
    map['skipped'] = Variable<String>(skipped);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  SavedRunsCompanion toCompanion(bool nullToAbsent) {
    return SavedRunsCompanion(
      id: Value(id),
      workoutJson: Value(workoutJson),
      itemIndex: Value(itemIndex),
      activeMs: Value(activeMs),
      completed: Value(completed),
      skipped: Value(skipped),
      startedAt: Value(startedAt),
      savedAt: Value(savedAt),
    );
  }

  factory SavedRun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedRun(
      id: serializer.fromJson<int>(json['id']),
      workoutJson: serializer.fromJson<String>(json['workoutJson']),
      itemIndex: serializer.fromJson<int>(json['itemIndex']),
      activeMs: serializer.fromJson<int>(json['activeMs']),
      completed: serializer.fromJson<String>(json['completed']),
      skipped: serializer.fromJson<String>(json['skipped']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workoutJson': serializer.toJson<String>(workoutJson),
      'itemIndex': serializer.toJson<int>(itemIndex),
      'activeMs': serializer.toJson<int>(activeMs),
      'completed': serializer.toJson<String>(completed),
      'skipped': serializer.toJson<String>(skipped),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  SavedRun copyWith({
    int? id,
    String? workoutJson,
    int? itemIndex,
    int? activeMs,
    String? completed,
    String? skipped,
    DateTime? startedAt,
    DateTime? savedAt,
  }) => SavedRun(
    id: id ?? this.id,
    workoutJson: workoutJson ?? this.workoutJson,
    itemIndex: itemIndex ?? this.itemIndex,
    activeMs: activeMs ?? this.activeMs,
    completed: completed ?? this.completed,
    skipped: skipped ?? this.skipped,
    startedAt: startedAt ?? this.startedAt,
    savedAt: savedAt ?? this.savedAt,
  );
  SavedRun copyWithCompanion(SavedRunsCompanion data) {
    return SavedRun(
      id: data.id.present ? data.id.value : this.id,
      workoutJson: data.workoutJson.present
          ? data.workoutJson.value
          : this.workoutJson,
      itemIndex: data.itemIndex.present ? data.itemIndex.value : this.itemIndex,
      activeMs: data.activeMs.present ? data.activeMs.value : this.activeMs,
      completed: data.completed.present ? data.completed.value : this.completed,
      skipped: data.skipped.present ? data.skipped.value : this.skipped,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedRun(')
          ..write('id: $id, ')
          ..write('workoutJson: $workoutJson, ')
          ..write('itemIndex: $itemIndex, ')
          ..write('activeMs: $activeMs, ')
          ..write('completed: $completed, ')
          ..write('skipped: $skipped, ')
          ..write('startedAt: $startedAt, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workoutJson,
    itemIndex,
    activeMs,
    completed,
    skipped,
    startedAt,
    savedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedRun &&
          other.id == this.id &&
          other.workoutJson == this.workoutJson &&
          other.itemIndex == this.itemIndex &&
          other.activeMs == this.activeMs &&
          other.completed == this.completed &&
          other.skipped == this.skipped &&
          other.startedAt == this.startedAt &&
          other.savedAt == this.savedAt);
}

class SavedRunsCompanion extends UpdateCompanion<SavedRun> {
  final Value<int> id;
  final Value<String> workoutJson;
  final Value<int> itemIndex;
  final Value<int> activeMs;
  final Value<String> completed;
  final Value<String> skipped;
  final Value<DateTime> startedAt;
  final Value<DateTime> savedAt;
  const SavedRunsCompanion({
    this.id = const Value.absent(),
    this.workoutJson = const Value.absent(),
    this.itemIndex = const Value.absent(),
    this.activeMs = const Value.absent(),
    this.completed = const Value.absent(),
    this.skipped = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  SavedRunsCompanion.insert({
    this.id = const Value.absent(),
    required String workoutJson,
    required int itemIndex,
    required int activeMs,
    required String completed,
    required String skipped,
    required DateTime startedAt,
    required DateTime savedAt,
  }) : workoutJson = Value(workoutJson),
       itemIndex = Value(itemIndex),
       activeMs = Value(activeMs),
       completed = Value(completed),
       skipped = Value(skipped),
       startedAt = Value(startedAt),
       savedAt = Value(savedAt);
  static Insertable<SavedRun> custom({
    Expression<int>? id,
    Expression<String>? workoutJson,
    Expression<int>? itemIndex,
    Expression<int>? activeMs,
    Expression<String>? completed,
    Expression<String>? skipped,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutJson != null) 'workout_json': workoutJson,
      if (itemIndex != null) 'item_index': itemIndex,
      if (activeMs != null) 'active_ms': activeMs,
      if (completed != null) 'completed': completed,
      if (skipped != null) 'skipped': skipped,
      if (startedAt != null) 'started_at': startedAt,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  SavedRunsCompanion copyWith({
    Value<int>? id,
    Value<String>? workoutJson,
    Value<int>? itemIndex,
    Value<int>? activeMs,
    Value<String>? completed,
    Value<String>? skipped,
    Value<DateTime>? startedAt,
    Value<DateTime>? savedAt,
  }) {
    return SavedRunsCompanion(
      id: id ?? this.id,
      workoutJson: workoutJson ?? this.workoutJson,
      itemIndex: itemIndex ?? this.itemIndex,
      activeMs: activeMs ?? this.activeMs,
      completed: completed ?? this.completed,
      skipped: skipped ?? this.skipped,
      startedAt: startedAt ?? this.startedAt,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workoutJson.present) {
      map['workout_json'] = Variable<String>(workoutJson.value);
    }
    if (itemIndex.present) {
      map['item_index'] = Variable<int>(itemIndex.value);
    }
    if (activeMs.present) {
      map['active_ms'] = Variable<int>(activeMs.value);
    }
    if (completed.present) {
      map['completed'] = Variable<String>(completed.value);
    }
    if (skipped.present) {
      map['skipped'] = Variable<String>(skipped.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedRunsCompanion(')
          ..write('id: $id, ')
          ..write('workoutJson: $workoutJson, ')
          ..write('itemIndex: $itemIndex, ')
          ..write('activeMs: $activeMs, ')
          ..write('completed: $completed, ')
          ..write('skipped: $skipped, ')
          ..write('startedAt: $startedAt, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }
}

class $MasteryTable extends Mastery with TableInfo<$MasteryTable, MasteryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MasteryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _tokenMeta = const VerificationMeta('token');
  @override
  late final GeneratedColumn<String> token = GeneratedColumn<String>(
    'token',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [token, status, changedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mastery';
  @override
  VerificationContext validateIntegrity(
    Insertable<MasteryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('token')) {
      context.handle(
        _tokenMeta,
        token.isAcceptableOrUnknown(data['token']!, _tokenMeta),
      );
    } else if (isInserting) {
      context.missing(_tokenMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {token};
  @override
  MasteryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MasteryData(
      token: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}token'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
    );
  }

  @override
  $MasteryTable createAlias(String alias) {
    return $MasteryTable(attachedDatabase, alias);
  }
}

class MasteryData extends DataClass implements Insertable<MasteryData> {
  final String token;

  /// `learning`, `stable` or `mastered`.
  final String status;
  final DateTime changedAt;
  const MasteryData({
    required this.token,
    required this.status,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['token'] = Variable<String>(token);
    map['status'] = Variable<String>(status);
    map['changed_at'] = Variable<DateTime>(changedAt);
    return map;
  }

  MasteryCompanion toCompanion(bool nullToAbsent) {
    return MasteryCompanion(
      token: Value(token),
      status: Value(status),
      changedAt: Value(changedAt),
    );
  }

  factory MasteryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MasteryData(
      token: serializer.fromJson<String>(json['token']),
      status: serializer.fromJson<String>(json['status']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'token': serializer.toJson<String>(token),
      'status': serializer.toJson<String>(status),
      'changedAt': serializer.toJson<DateTime>(changedAt),
    };
  }

  MasteryData copyWith({String? token, String? status, DateTime? changedAt}) =>
      MasteryData(
        token: token ?? this.token,
        status: status ?? this.status,
        changedAt: changedAt ?? this.changedAt,
      );
  MasteryData copyWithCompanion(MasteryCompanion data) {
    return MasteryData(
      token: data.token.present ? data.token.value : this.token,
      status: data.status.present ? data.status.value : this.status,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MasteryData(')
          ..write('token: $token, ')
          ..write('status: $status, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(token, status, changedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MasteryData &&
          other.token == this.token &&
          other.status == this.status &&
          other.changedAt == this.changedAt);
}

class MasteryCompanion extends UpdateCompanion<MasteryData> {
  final Value<String> token;
  final Value<String> status;
  final Value<DateTime> changedAt;
  final Value<int> rowid;
  const MasteryCompanion({
    this.token = const Value.absent(),
    this.status = const Value.absent(),
    this.changedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MasteryCompanion.insert({
    required String token,
    required String status,
    required DateTime changedAt,
    this.rowid = const Value.absent(),
  }) : token = Value(token),
       status = Value(status),
       changedAt = Value(changedAt);
  static Insertable<MasteryData> custom({
    Expression<String>? token,
    Expression<String>? status,
    Expression<DateTime>? changedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (token != null) 'token': token,
      if (status != null) 'status': status,
      if (changedAt != null) 'changed_at': changedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MasteryCompanion copyWith({
    Value<String>? token,
    Value<String>? status,
    Value<DateTime>? changedAt,
    Value<int>? rowid,
  }) {
    return MasteryCompanion(
      token: token ?? this.token,
      status: status ?? this.status,
      changedAt: changedAt ?? this.changedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (token.present) {
      map['token'] = Variable<String>(token.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MasteryCompanion(')
          ..write('token: $token, ')
          ..write('status: $status, ')
          ..write('changedAt: $changedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EnrollmentsTable extends Enrollments
    with TableInfo<$EnrollmentsTable, Enrollment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EnrollmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<String> programId = GeneratedColumn<String>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentMeta = const VerificationMeta(
    'current',
  );
  @override
  late final GeneratedColumn<bool> current = GeneratedColumn<bool>(
    'current',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("current" IN (0, 1))',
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
  static const VerificationMeta _weekMeta = const VerificationMeta('week');
  @override
  late final GeneratedColumn<int> week = GeneratedColumn<int>(
    'week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<String> done = GeneratedColumn<String>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _criteriaMeta = const VerificationMeta(
    'criteria',
  );
  @override
  late final GeneratedColumn<String> criteria = GeneratedColumn<String>(
    'criteria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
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
  @override
  List<GeneratedColumn> get $columns => [
    programId,
    current,
    startedAt,
    week,
    done,
    criteria,
    completedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'enrollments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Enrollment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('current')) {
      context.handle(
        _currentMeta,
        current.isAcceptableOrUnknown(data['current']!, _currentMeta),
      );
    } else if (isInserting) {
      context.missing(_currentMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('week')) {
      context.handle(
        _weekMeta,
        week.isAcceptableOrUnknown(data['week']!, _weekMeta),
      );
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    }
    if (data.containsKey('criteria')) {
      context.handle(
        _criteriaMeta,
        criteria.isAcceptableOrUnknown(data['criteria']!, _criteriaMeta),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {programId};
  @override
  Enrollment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Enrollment(
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program_id'],
      )!,
      current: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}current'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      week: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}week'],
      )!,
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}done'],
      )!,
      criteria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}criteria'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
    );
  }

  @override
  $EnrollmentsTable createAlias(String alias) {
    return $EnrollmentsTable(attachedDatabase, alias);
  }
}

class Enrollment extends DataClass implements Insertable<Enrollment> {
  final String programId;
  final bool current;
  final DateTime startedAt;

  /// 0-based.
  final int week;

  /// JSON list of done day indexes of this week.
  final String done;

  /// JSON object: week → checked criteria.
  final String criteria;
  final DateTime? completedAt;
  const Enrollment({
    required this.programId,
    required this.current,
    required this.startedAt,
    required this.week,
    required this.done,
    required this.criteria,
    this.completedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['program_id'] = Variable<String>(programId);
    map['current'] = Variable<bool>(current);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['week'] = Variable<int>(week);
    map['done'] = Variable<String>(done);
    map['criteria'] = Variable<String>(criteria);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    return map;
  }

  EnrollmentsCompanion toCompanion(bool nullToAbsent) {
    return EnrollmentsCompanion(
      programId: Value(programId),
      current: Value(current),
      startedAt: Value(startedAt),
      week: Value(week),
      done: Value(done),
      criteria: Value(criteria),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
    );
  }

  factory Enrollment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Enrollment(
      programId: serializer.fromJson<String>(json['programId']),
      current: serializer.fromJson<bool>(json['current']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      week: serializer.fromJson<int>(json['week']),
      done: serializer.fromJson<String>(json['done']),
      criteria: serializer.fromJson<String>(json['criteria']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'programId': serializer.toJson<String>(programId),
      'current': serializer.toJson<bool>(current),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'week': serializer.toJson<int>(week),
      'done': serializer.toJson<String>(done),
      'criteria': serializer.toJson<String>(criteria),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
    };
  }

  Enrollment copyWith({
    String? programId,
    bool? current,
    DateTime? startedAt,
    int? week,
    String? done,
    String? criteria,
    Value<DateTime?> completedAt = const Value.absent(),
  }) => Enrollment(
    programId: programId ?? this.programId,
    current: current ?? this.current,
    startedAt: startedAt ?? this.startedAt,
    week: week ?? this.week,
    done: done ?? this.done,
    criteria: criteria ?? this.criteria,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
  );
  Enrollment copyWithCompanion(EnrollmentsCompanion data) {
    return Enrollment(
      programId: data.programId.present ? data.programId.value : this.programId,
      current: data.current.present ? data.current.value : this.current,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      week: data.week.present ? data.week.value : this.week,
      done: data.done.present ? data.done.value : this.done,
      criteria: data.criteria.present ? data.criteria.value : this.criteria,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Enrollment(')
          ..write('programId: $programId, ')
          ..write('current: $current, ')
          ..write('startedAt: $startedAt, ')
          ..write('week: $week, ')
          ..write('done: $done, ')
          ..write('criteria: $criteria, ')
          ..write('completedAt: $completedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    programId,
    current,
    startedAt,
    week,
    done,
    criteria,
    completedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Enrollment &&
          other.programId == this.programId &&
          other.current == this.current &&
          other.startedAt == this.startedAt &&
          other.week == this.week &&
          other.done == this.done &&
          other.criteria == this.criteria &&
          other.completedAt == this.completedAt);
}

class EnrollmentsCompanion extends UpdateCompanion<Enrollment> {
  final Value<String> programId;
  final Value<bool> current;
  final Value<DateTime> startedAt;
  final Value<int> week;
  final Value<String> done;
  final Value<String> criteria;
  final Value<DateTime?> completedAt;
  final Value<int> rowid;
  const EnrollmentsCompanion({
    this.programId = const Value.absent(),
    this.current = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.week = const Value.absent(),
    this.done = const Value.absent(),
    this.criteria = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EnrollmentsCompanion.insert({
    required String programId,
    required bool current,
    required DateTime startedAt,
    this.week = const Value.absent(),
    this.done = const Value.absent(),
    this.criteria = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : programId = Value(programId),
       current = Value(current),
       startedAt = Value(startedAt);
  static Insertable<Enrollment> custom({
    Expression<String>? programId,
    Expression<bool>? current,
    Expression<DateTime>? startedAt,
    Expression<int>? week,
    Expression<String>? done,
    Expression<String>? criteria,
    Expression<DateTime>? completedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (programId != null) 'program_id': programId,
      if (current != null) 'current': current,
      if (startedAt != null) 'started_at': startedAt,
      if (week != null) 'week': week,
      if (done != null) 'done': done,
      if (criteria != null) 'criteria': criteria,
      if (completedAt != null) 'completed_at': completedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EnrollmentsCompanion copyWith({
    Value<String>? programId,
    Value<bool>? current,
    Value<DateTime>? startedAt,
    Value<int>? week,
    Value<String>? done,
    Value<String>? criteria,
    Value<DateTime?>? completedAt,
    Value<int>? rowid,
  }) {
    return EnrollmentsCompanion(
      programId: programId ?? this.programId,
      current: current ?? this.current,
      startedAt: startedAt ?? this.startedAt,
      week: week ?? this.week,
      done: done ?? this.done,
      criteria: criteria ?? this.criteria,
      completedAt: completedAt ?? this.completedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (programId.present) {
      map['program_id'] = Variable<String>(programId.value);
    }
    if (current.present) {
      map['current'] = Variable<bool>(current.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (week.present) {
      map['week'] = Variable<int>(week.value);
    }
    if (done.present) {
      map['done'] = Variable<String>(done.value);
    }
    if (criteria.present) {
      map['criteria'] = Variable<String>(criteria.value);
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
    return (StringBuffer('EnrollmentsCompanion(')
          ..write('programId: $programId, ')
          ..write('current: $current, ')
          ..write('startedAt: $startedAt, ')
          ..write('week: $week, ')
          ..write('done: $done, ')
          ..write('criteria: $criteria, ')
          ..write('completedAt: $completedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserWorkoutsTable extends UserWorkouts
    with TableInfo<$UserWorkoutsTable, UserWorkout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserWorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonMeta = const VerificationMeta('json');
  @override
  late final GeneratedColumn<String> json = GeneratedColumn<String>(
    'json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _copiedFromMeta = const VerificationMeta(
    'copiedFrom',
  );
  @override
  late final GeneratedColumn<String> copiedFrom = GeneratedColumn<String>(
    'copied_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _sourceRefMeta = const VerificationMeta(
    'sourceRef',
  );
  @override
  late final GeneratedColumn<String> sourceRef = GeneratedColumn<String>(
    'source_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    json,
    source,
    copiedFrom,
    updatedAt,
    sourceRef,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_workouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserWorkout> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('json')) {
      context.handle(
        _jsonMeta,
        json.isAcceptableOrUnknown(data['json']!, _jsonMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('copied_from')) {
      context.handle(
        _copiedFromMeta,
        copiedFrom.isAcceptableOrUnknown(data['copied_from']!, _copiedFromMeta),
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
    if (data.containsKey('source_ref')) {
      context.handle(
        _sourceRefMeta,
        sourceRef.isAcceptableOrUnknown(data['source_ref']!, _sourceRefMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserWorkout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserWorkout(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      json: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      copiedFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}copied_from'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      sourceRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_ref'],
      ),
    );
  }

  @override
  $UserWorkoutsTable createAlias(String alias) {
    return $UserWorkoutsTable(attachedDatabase, alias);
  }
}

class UserWorkout extends DataClass implements Insertable<UserWorkout> {
  final String id;
  final String json;

  /// `copy`, `created` or `import`.
  final String source;
  final String? copiedFrom;
  final DateTime updatedAt;

  /// For an import: the start of the text, or `photo:<file name>` (schema 7).
  final String? sourceRef;
  const UserWorkout({
    required this.id,
    required this.json,
    required this.source,
    this.copiedFrom,
    required this.updatedAt,
    this.sourceRef,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['json'] = Variable<String>(json);
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || copiedFrom != null) {
      map['copied_from'] = Variable<String>(copiedFrom);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || sourceRef != null) {
      map['source_ref'] = Variable<String>(sourceRef);
    }
    return map;
  }

  UserWorkoutsCompanion toCompanion(bool nullToAbsent) {
    return UserWorkoutsCompanion(
      id: Value(id),
      json: Value(json),
      source: Value(source),
      copiedFrom: copiedFrom == null && nullToAbsent
          ? const Value.absent()
          : Value(copiedFrom),
      updatedAt: Value(updatedAt),
      sourceRef: sourceRef == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceRef),
    );
  }

  factory UserWorkout.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserWorkout(
      id: serializer.fromJson<String>(json['id']),
      json: serializer.fromJson<String>(json['json']),
      source: serializer.fromJson<String>(json['source']),
      copiedFrom: serializer.fromJson<String?>(json['copiedFrom']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      sourceRef: serializer.fromJson<String?>(json['sourceRef']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'json': serializer.toJson<String>(json),
      'source': serializer.toJson<String>(source),
      'copiedFrom': serializer.toJson<String?>(copiedFrom),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'sourceRef': serializer.toJson<String?>(sourceRef),
    };
  }

  UserWorkout copyWith({
    String? id,
    String? json,
    String? source,
    Value<String?> copiedFrom = const Value.absent(),
    DateTime? updatedAt,
    Value<String?> sourceRef = const Value.absent(),
  }) => UserWorkout(
    id: id ?? this.id,
    json: json ?? this.json,
    source: source ?? this.source,
    copiedFrom: copiedFrom.present ? copiedFrom.value : this.copiedFrom,
    updatedAt: updatedAt ?? this.updatedAt,
    sourceRef: sourceRef.present ? sourceRef.value : this.sourceRef,
  );
  UserWorkout copyWithCompanion(UserWorkoutsCompanion data) {
    return UserWorkout(
      id: data.id.present ? data.id.value : this.id,
      json: data.json.present ? data.json.value : this.json,
      source: data.source.present ? data.source.value : this.source,
      copiedFrom: data.copiedFrom.present
          ? data.copiedFrom.value
          : this.copiedFrom,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      sourceRef: data.sourceRef.present ? data.sourceRef.value : this.sourceRef,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserWorkout(')
          ..write('id: $id, ')
          ..write('json: $json, ')
          ..write('source: $source, ')
          ..write('copiedFrom: $copiedFrom, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('sourceRef: $sourceRef')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, json, source, copiedFrom, updatedAt, sourceRef);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserWorkout &&
          other.id == this.id &&
          other.json == this.json &&
          other.source == this.source &&
          other.copiedFrom == this.copiedFrom &&
          other.updatedAt == this.updatedAt &&
          other.sourceRef == this.sourceRef);
}

class UserWorkoutsCompanion extends UpdateCompanion<UserWorkout> {
  final Value<String> id;
  final Value<String> json;
  final Value<String> source;
  final Value<String?> copiedFrom;
  final Value<DateTime> updatedAt;
  final Value<String?> sourceRef;
  final Value<int> rowid;
  const UserWorkoutsCompanion({
    this.id = const Value.absent(),
    this.json = const Value.absent(),
    this.source = const Value.absent(),
    this.copiedFrom = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.sourceRef = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserWorkoutsCompanion.insert({
    required String id,
    required String json,
    required String source,
    this.copiedFrom = const Value.absent(),
    required DateTime updatedAt,
    this.sourceRef = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       json = Value(json),
       source = Value(source),
       updatedAt = Value(updatedAt);
  static Insertable<UserWorkout> custom({
    Expression<String>? id,
    Expression<String>? json,
    Expression<String>? source,
    Expression<String>? copiedFrom,
    Expression<DateTime>? updatedAt,
    Expression<String>? sourceRef,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (json != null) 'json': json,
      if (source != null) 'source': source,
      if (copiedFrom != null) 'copied_from': copiedFrom,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (sourceRef != null) 'source_ref': sourceRef,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserWorkoutsCompanion copyWith({
    Value<String>? id,
    Value<String>? json,
    Value<String>? source,
    Value<String?>? copiedFrom,
    Value<DateTime>? updatedAt,
    Value<String?>? sourceRef,
    Value<int>? rowid,
  }) {
    return UserWorkoutsCompanion(
      id: id ?? this.id,
      json: json ?? this.json,
      source: source ?? this.source,
      copiedFrom: copiedFrom ?? this.copiedFrom,
      updatedAt: updatedAt ?? this.updatedAt,
      sourceRef: sourceRef ?? this.sourceRef,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (json.present) {
      map['json'] = Variable<String>(json.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (copiedFrom.present) {
      map['copied_from'] = Variable<String>(copiedFrom.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (sourceRef.present) {
      map['source_ref'] = Variable<String>(sourceRef.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserWorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('json: $json, ')
          ..write('source: $source, ')
          ..write('copiedFrom: $copiedFrom, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('sourceRef: $sourceRef, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SavedRunsTable savedRuns = $SavedRunsTable(this);
  late final $MasteryTable mastery = $MasteryTable(this);
  late final $EnrollmentsTable enrollments = $EnrollmentsTable(this);
  late final $UserWorkoutsTable userWorkouts = $UserWorkoutsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    settings,
    sessions,
    savedRuns,
    mastery,
    enrollments,
    userWorkouts,
  ];
}

typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer extends Composer<_$AppDb, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDb, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDb, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SettingsTable,
          Setting,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (Setting, BaseReferences<_$AppDb, $SettingsTable, Setting>),
          Setting,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDb db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, Setting>(table),
                  BaseReferences<_$AppDb, $SettingsTable, Setting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SettingsTable,
      Setting,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (Setting, BaseReferences<_$AppDb, $SettingsTable, Setting>),
      Setting,
      PrefetchHooks Function()
    >;
typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  required String id,
  required String workoutId,
  required String workoutJson,
  required DateTime startedAt,
  required DateTime endedAt,
  required int activeMs,
  required String completed,
  required String skipped,
  required String stopReason,
  Value<int?> effort,
  Value<String?> note,
  Value<String> ratings,
  Value<int> rowid,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<String> id,
  Value<String> workoutId,
  Value<String> workoutJson,
  Value<DateTime> startedAt,
  Value<DateTime> endedAt,
  Value<int> activeMs,
  Value<String> completed,
  Value<String> skipped,
  Value<String> stopReason,
  Value<int?> effort,
  Value<String?> note,
  Value<String> ratings,
  Value<int> rowid,
});

class $$SessionsTableFilterComposer extends Composer<_$AppDb, $SessionsTable> {
  $$SessionsTableFilterComposer({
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

  ColumnFilters<String> get workoutId => $composableBuilder(
    column: $table.workoutId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get workoutJson => $composableBuilder(
    column: $table.workoutJson,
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

  ColumnFilters<int> get activeMs => $composableBuilder(
    column: $table.activeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stopReason => $composableBuilder(
    column: $table.stopReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get effort => $composableBuilder(
    column: $table.effort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ratings => $composableBuilder(
    column: $table.ratings,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDb, $SessionsTable> {
  $$SessionsTableOrderingComposer({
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

  ColumnOrderings<String> get workoutId => $composableBuilder(
    column: $table.workoutId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get workoutJson => $composableBuilder(
    column: $table.workoutJson,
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

  ColumnOrderings<int> get activeMs => $composableBuilder(
    column: $table.activeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stopReason => $composableBuilder(
    column: $table.stopReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get effort => $composableBuilder(
    column: $table.effort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ratings => $composableBuilder(
    column: $table.ratings,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDb, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workoutId =>
      $composableBuilder(column: $table.workoutId, builder: (column) => column);

  GeneratedColumn<String> get workoutJson => $composableBuilder(
    column: $table.workoutJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get activeMs =>
      $composableBuilder(column: $table.activeMs, builder: (column) => column);

  GeneratedColumn<String> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<String> get skipped =>
      $composableBuilder(column: $table.skipped, builder: (column) => column);

  GeneratedColumn<String> get stopReason => $composableBuilder(
    column: $table.stopReason,
    builder: (column) => column,
  );

  GeneratedColumn<int> get effort =>
      $composableBuilder(column: $table.effort, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get ratings =>
      $composableBuilder(column: $table.ratings, builder: (column) => column);
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, BaseReferences<_$AppDb, $SessionsTable, Session>),
          Session,
          PrefetchHooks Function()
        > {
  $$SessionsTableTableManager(_$AppDb db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workoutId = const Value.absent(),
                Value<String> workoutJson = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<int> activeMs = const Value.absent(),
                Value<String> completed = const Value.absent(),
                Value<String> skipped = const Value.absent(),
                Value<String> stopReason = const Value.absent(),
                Value<int?> effort = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> ratings = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                workoutId: workoutId,
                workoutJson: workoutJson,
                startedAt: startedAt,
                endedAt: endedAt,
                activeMs: activeMs,
                completed: completed,
                skipped: skipped,
                stopReason: stopReason,
                effort: effort,
                note: note,
                ratings: ratings,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workoutId,
                required String workoutJson,
                required DateTime startedAt,
                required DateTime endedAt,
                required int activeMs,
                required String completed,
                required String skipped,
                required String stopReason,
                Value<int?> effort = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> ratings = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                workoutId: workoutId,
                workoutJson: workoutJson,
                startedAt: startedAt,
                endedAt: endedAt,
                activeMs: activeMs,
                completed: completed,
                skipped: skipped,
                stopReason: stopReason,
                effort: effort,
                note: note,
                ratings: ratings,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  BaseReferences<_$AppDb, $SessionsTable, Session>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, BaseReferences<_$AppDb, $SessionsTable, Session>),
      Session,
      PrefetchHooks Function()
    >;
typedef $$SavedRunsTableCreateCompanionBuilder = SavedRunsCompanion Function({
  Value<int> id,
  required String workoutJson,
  required int itemIndex,
  required int activeMs,
  required String completed,
  required String skipped,
  required DateTime startedAt,
  required DateTime savedAt,
});
typedef $$SavedRunsTableUpdateCompanionBuilder = SavedRunsCompanion Function({
  Value<int> id,
  Value<String> workoutJson,
  Value<int> itemIndex,
  Value<int> activeMs,
  Value<String> completed,
  Value<String> skipped,
  Value<DateTime> startedAt,
  Value<DateTime> savedAt,
});

class $$SavedRunsTableFilterComposer
    extends Composer<_$AppDb, $SavedRunsTable> {
  $$SavedRunsTableFilterComposer({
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

  ColumnFilters<String> get workoutJson => $composableBuilder(
    column: $table.workoutJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemIndex => $composableBuilder(
    column: $table.itemIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activeMs => $composableBuilder(
    column: $table.activeMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SavedRunsTableOrderingComposer
    extends Composer<_$AppDb, $SavedRunsTable> {
  $$SavedRunsTableOrderingComposer({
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

  ColumnOrderings<String> get workoutJson => $composableBuilder(
    column: $table.workoutJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemIndex => $composableBuilder(
    column: $table.itemIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeMs => $composableBuilder(
    column: $table.activeMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SavedRunsTableAnnotationComposer
    extends Composer<_$AppDb, $SavedRunsTable> {
  $$SavedRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workoutJson => $composableBuilder(
    column: $table.workoutJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get itemIndex =>
      $composableBuilder(column: $table.itemIndex, builder: (column) => column);

  GeneratedColumn<int> get activeMs =>
      $composableBuilder(column: $table.activeMs, builder: (column) => column);

  GeneratedColumn<String> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);

  GeneratedColumn<String> get skipped =>
      $composableBuilder(column: $table.skipped, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$SavedRunsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $SavedRunsTable,
          SavedRun,
          $$SavedRunsTableFilterComposer,
          $$SavedRunsTableOrderingComposer,
          $$SavedRunsTableAnnotationComposer,
          $$SavedRunsTableCreateCompanionBuilder,
          $$SavedRunsTableUpdateCompanionBuilder,
          (SavedRun, BaseReferences<_$AppDb, $SavedRunsTable, SavedRun>),
          SavedRun,
          PrefetchHooks Function()
        > {
  $$SavedRunsTableTableManager(_$AppDb db, $SavedRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> workoutJson = const Value.absent(),
                Value<int> itemIndex = const Value.absent(),
                Value<int> activeMs = const Value.absent(),
                Value<String> completed = const Value.absent(),
                Value<String> skipped = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
              }) => SavedRunsCompanion(
                id: id,
                workoutJson: workoutJson,
                itemIndex: itemIndex,
                activeMs: activeMs,
                completed: completed,
                skipped: skipped,
                startedAt: startedAt,
                savedAt: savedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String workoutJson,
                required int itemIndex,
                required int activeMs,
                required String completed,
                required String skipped,
                required DateTime startedAt,
                required DateTime savedAt,
              }) => SavedRunsCompanion.insert(
                id: id,
                workoutJson: workoutJson,
                itemIndex: itemIndex,
                activeMs: activeMs,
                completed: completed,
                skipped: skipped,
                startedAt: startedAt,
                savedAt: savedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SavedRunsTable, SavedRun>(table),
                  BaseReferences<_$AppDb, $SavedRunsTable, SavedRun>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SavedRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $SavedRunsTable,
      SavedRun,
      $$SavedRunsTableFilterComposer,
      $$SavedRunsTableOrderingComposer,
      $$SavedRunsTableAnnotationComposer,
      $$SavedRunsTableCreateCompanionBuilder,
      $$SavedRunsTableUpdateCompanionBuilder,
      (SavedRun, BaseReferences<_$AppDb, $SavedRunsTable, SavedRun>),
      SavedRun,
      PrefetchHooks Function()
    >;
typedef $$MasteryTableCreateCompanionBuilder = MasteryCompanion Function({
  required String token,
  required String status,
  required DateTime changedAt,
  Value<int> rowid,
});
typedef $$MasteryTableUpdateCompanionBuilder = MasteryCompanion Function({
  Value<String> token,
  Value<String> status,
  Value<DateTime> changedAt,
  Value<int> rowid,
});

class $$MasteryTableFilterComposer extends Composer<_$AppDb, $MasteryTable> {
  $$MasteryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MasteryTableOrderingComposer extends Composer<_$AppDb, $MasteryTable> {
  $$MasteryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get token => $composableBuilder(
    column: $table.token,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MasteryTableAnnotationComposer
    extends Composer<_$AppDb, $MasteryTable> {
  $$MasteryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get token =>
      $composableBuilder(column: $table.token, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);
}

class $$MasteryTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $MasteryTable,
          MasteryData,
          $$MasteryTableFilterComposer,
          $$MasteryTableOrderingComposer,
          $$MasteryTableAnnotationComposer,
          $$MasteryTableCreateCompanionBuilder,
          $$MasteryTableUpdateCompanionBuilder,
          (MasteryData, BaseReferences<_$AppDb, $MasteryTable, MasteryData>),
          MasteryData,
          PrefetchHooks Function()
        > {
  $$MasteryTableTableManager(_$AppDb db, $MasteryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MasteryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MasteryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MasteryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> token = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MasteryCompanion(
                token: token,
                status: status,
                changedAt: changedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String token,
                required String status,
                required DateTime changedAt,
                Value<int> rowid = const Value.absent(),
              }) => MasteryCompanion.insert(
                token: token,
                status: status,
                changedAt: changedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MasteryTable, MasteryData>(table),
                  BaseReferences<_$AppDb, $MasteryTable, MasteryData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MasteryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $MasteryTable,
      MasteryData,
      $$MasteryTableFilterComposer,
      $$MasteryTableOrderingComposer,
      $$MasteryTableAnnotationComposer,
      $$MasteryTableCreateCompanionBuilder,
      $$MasteryTableUpdateCompanionBuilder,
      (MasteryData, BaseReferences<_$AppDb, $MasteryTable, MasteryData>),
      MasteryData,
      PrefetchHooks Function()
    >;
typedef $$EnrollmentsTableCreateCompanionBuilder =
    EnrollmentsCompanion Function({
      required String programId,
      required bool current,
      required DateTime startedAt,
      Value<int> week,
      Value<String> done,
      Value<String> criteria,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });
typedef $$EnrollmentsTableUpdateCompanionBuilder =
    EnrollmentsCompanion Function({
      Value<String> programId,
      Value<bool> current,
      Value<DateTime> startedAt,
      Value<int> week,
      Value<String> done,
      Value<String> criteria,
      Value<DateTime?> completedAt,
      Value<int> rowid,
    });

class $$EnrollmentsTableFilterComposer
    extends Composer<_$AppDb, $EnrollmentsTable> {
  $$EnrollmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get programId => $composableBuilder(
    column: $table.programId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get current => $composableBuilder(
    column: $table.current,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get week => $composableBuilder(
    column: $table.week,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get criteria => $composableBuilder(
    column: $table.criteria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EnrollmentsTableOrderingComposer
    extends Composer<_$AppDb, $EnrollmentsTable> {
  $$EnrollmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get programId => $composableBuilder(
    column: $table.programId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get current => $composableBuilder(
    column: $table.current,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get week => $composableBuilder(
    column: $table.week,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get criteria => $composableBuilder(
    column: $table.criteria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EnrollmentsTableAnnotationComposer
    extends Composer<_$AppDb, $EnrollmentsTable> {
  $$EnrollmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get programId =>
      $composableBuilder(column: $table.programId, builder: (column) => column);

  GeneratedColumn<bool> get current =>
      $composableBuilder(column: $table.current, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get week =>
      $composableBuilder(column: $table.week, builder: (column) => column);

  GeneratedColumn<String> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);

  GeneratedColumn<String> get criteria =>
      $composableBuilder(column: $table.criteria, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );
}

class $$EnrollmentsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $EnrollmentsTable,
          Enrollment,
          $$EnrollmentsTableFilterComposer,
          $$EnrollmentsTableOrderingComposer,
          $$EnrollmentsTableAnnotationComposer,
          $$EnrollmentsTableCreateCompanionBuilder,
          $$EnrollmentsTableUpdateCompanionBuilder,
          (Enrollment, BaseReferences<_$AppDb, $EnrollmentsTable, Enrollment>),
          Enrollment,
          PrefetchHooks Function()
        > {
  $$EnrollmentsTableTableManager(_$AppDb db, $EnrollmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EnrollmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EnrollmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EnrollmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> programId = const Value.absent(),
                Value<bool> current = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<int> week = const Value.absent(),
                Value<String> done = const Value.absent(),
                Value<String> criteria = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EnrollmentsCompanion(
                programId: programId,
                current: current,
                startedAt: startedAt,
                week: week,
                done: done,
                criteria: criteria,
                completedAt: completedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String programId,
                required bool current,
                required DateTime startedAt,
                Value<int> week = const Value.absent(),
                Value<String> done = const Value.absent(),
                Value<String> criteria = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EnrollmentsCompanion.insert(
                programId: programId,
                current: current,
                startedAt: startedAt,
                week: week,
                done: done,
                criteria: criteria,
                completedAt: completedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EnrollmentsTable, Enrollment>(table),
                  BaseReferences<_$AppDb, $EnrollmentsTable, Enrollment>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EnrollmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $EnrollmentsTable,
      Enrollment,
      $$EnrollmentsTableFilterComposer,
      $$EnrollmentsTableOrderingComposer,
      $$EnrollmentsTableAnnotationComposer,
      $$EnrollmentsTableCreateCompanionBuilder,
      $$EnrollmentsTableUpdateCompanionBuilder,
      (Enrollment, BaseReferences<_$AppDb, $EnrollmentsTable, Enrollment>),
      Enrollment,
      PrefetchHooks Function()
    >;
typedef $$UserWorkoutsTableCreateCompanionBuilder =
    UserWorkoutsCompanion Function({
      required String id,
      required String json,
      required String source,
      Value<String?> copiedFrom,
      required DateTime updatedAt,
      Value<String?> sourceRef,
      Value<int> rowid,
    });
typedef $$UserWorkoutsTableUpdateCompanionBuilder =
    UserWorkoutsCompanion Function({
      Value<String> id,
      Value<String> json,
      Value<String> source,
      Value<String?> copiedFrom,
      Value<DateTime> updatedAt,
      Value<String?> sourceRef,
      Value<int> rowid,
    });

class $$UserWorkoutsTableFilterComposer
    extends Composer<_$AppDb, $UserWorkoutsTable> {
  $$UserWorkoutsTableFilterComposer({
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

  ColumnFilters<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get copiedFrom => $composableBuilder(
    column: $table.copiedFrom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserWorkoutsTableOrderingComposer
    extends Composer<_$AppDb, $UserWorkoutsTable> {
  $$UserWorkoutsTableOrderingComposer({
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

  ColumnOrderings<String> get json => $composableBuilder(
    column: $table.json,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get copiedFrom => $composableBuilder(
    column: $table.copiedFrom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceRef => $composableBuilder(
    column: $table.sourceRef,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserWorkoutsTableAnnotationComposer
    extends Composer<_$AppDb, $UserWorkoutsTable> {
  $$UserWorkoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get json =>
      $composableBuilder(column: $table.json, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get copiedFrom => $composableBuilder(
    column: $table.copiedFrom,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get sourceRef =>
      $composableBuilder(column: $table.sourceRef, builder: (column) => column);
}

class $$UserWorkoutsTableTableManager
    extends
        RootTableManager<
          _$AppDb,
          $UserWorkoutsTable,
          UserWorkout,
          $$UserWorkoutsTableFilterComposer,
          $$UserWorkoutsTableOrderingComposer,
          $$UserWorkoutsTableAnnotationComposer,
          $$UserWorkoutsTableCreateCompanionBuilder,
          $$UserWorkoutsTableUpdateCompanionBuilder,
          (
            UserWorkout,
            BaseReferences<_$AppDb, $UserWorkoutsTable, UserWorkout>,
          ),
          UserWorkout,
          PrefetchHooks Function()
        > {
  $$UserWorkoutsTableTableManager(_$AppDb db, $UserWorkoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserWorkoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserWorkoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserWorkoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> json = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> copiedFrom = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> sourceRef = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserWorkoutsCompanion(
                id: id,
                json: json,
                source: source,
                copiedFrom: copiedFrom,
                updatedAt: updatedAt,
                sourceRef: sourceRef,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String json,
                required String source,
                Value<String?> copiedFrom = const Value.absent(),
                required DateTime updatedAt,
                Value<String?> sourceRef = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserWorkoutsCompanion.insert(
                id: id,
                json: json,
                source: source,
                copiedFrom: copiedFrom,
                updatedAt: updatedAt,
                sourceRef: sourceRef,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserWorkoutsTable, UserWorkout>(table),
                  BaseReferences<_$AppDb, $UserWorkoutsTable, UserWorkout>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserWorkoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDb,
      $UserWorkoutsTable,
      UserWorkout,
      $$UserWorkoutsTableFilterComposer,
      $$UserWorkoutsTableOrderingComposer,
      $$UserWorkoutsTableAnnotationComposer,
      $$UserWorkoutsTableCreateCompanionBuilder,
      $$UserWorkoutsTableUpdateCompanionBuilder,
      (UserWorkout, BaseReferences<_$AppDb, $UserWorkoutsTable, UserWorkout>),
      UserWorkout,
      PrefetchHooks Function()
    >;

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SavedRunsTableTableManager get savedRuns =>
      $$SavedRunsTableTableManager(_db, _db.savedRuns);
  $$MasteryTableTableManager get mastery =>
      $$MasteryTableTableManager(_db, _db.mastery);
  $$EnrollmentsTableTableManager get enrollments =>
      $$EnrollmentsTableTableManager(_db, _db.enrollments);
  $$UserWorkoutsTableTableManager get userWorkouts =>
      $$UserWorkoutsTableTableManager(_db, _db.userWorkouts);
}
