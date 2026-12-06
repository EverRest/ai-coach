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

abstract class _$AppDb extends GeneratedDatabase {
  _$AppDb(QueryExecutor e) : super(e);
  $AppDbManager get managers => $AppDbManager(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $SavedRunsTable savedRuns = $SavedRunsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    settings,
    sessions,
    savedRuns,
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

class $AppDbManager {
  final _$AppDb _db;
  $AppDbManager(this._db);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$SavedRunsTableTableManager get savedRuns =>
      $$SavedRunsTableTableManager(_db, _db.savedRuns);
}
