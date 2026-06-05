// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $UsersTable extends Users with TableInfo<$UsersTable, User> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
      'email', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _currentLevelMeta =
      const VerificationMeta('currentLevel');
  @override
  late final GeneratedColumn<int> currentLevel = GeneratedColumn<int>(
      'current_level', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(1));
  static const VerificationMeta _maxLevelGrantedMeta =
      const VerificationMeta('maxLevelGranted');
  @override
  late final GeneratedColumn<int> maxLevelGranted = GeneratedColumn<int>(
      'max_level_granted', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(3));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime,
      requiredDuringInsert: false,
      defaultValue: currentDateAndTime);
  @override
  List<GeneratedColumn> get $columns =>
      [id, email, currentLevel, maxLevelGranted, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(Insertable<User> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
          _emailMeta, email.isAcceptableOrUnknown(data['email']!, _emailMeta));
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('current_level')) {
      context.handle(
          _currentLevelMeta,
          currentLevel.isAcceptableOrUnknown(
              data['current_level']!, _currentLevelMeta));
    }
    if (data.containsKey('max_level_granted')) {
      context.handle(
          _maxLevelGrantedMeta,
          maxLevelGranted.isAcceptableOrUnknown(
              data['max_level_granted']!, _maxLevelGrantedMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  User map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return User(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      email: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}email'])!,
      currentLevel: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_level'])!,
      maxLevelGranted: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}max_level_granted'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }
}

class User extends DataClass implements Insertable<User> {
  final String id;
  final String email;
  final int currentLevel;
  final int maxLevelGranted;
  final DateTime createdAt;
  const User(
      {required this.id,
      required this.email,
      required this.currentLevel,
      required this.maxLevelGranted,
      required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['email'] = Variable<String>(email);
    map['current_level'] = Variable<int>(currentLevel);
    map['max_level_granted'] = Variable<int>(maxLevelGranted);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  UsersCompanion toCompanion(bool nullToAbsent) {
    return UsersCompanion(
      id: Value(id),
      email: Value(email),
      currentLevel: Value(currentLevel),
      maxLevelGranted: Value(maxLevelGranted),
      createdAt: Value(createdAt),
    );
  }

  factory User.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return User(
      id: serializer.fromJson<String>(json['id']),
      email: serializer.fromJson<String>(json['email']),
      currentLevel: serializer.fromJson<int>(json['currentLevel']),
      maxLevelGranted: serializer.fromJson<int>(json['maxLevelGranted']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'email': serializer.toJson<String>(email),
      'currentLevel': serializer.toJson<int>(currentLevel),
      'maxLevelGranted': serializer.toJson<int>(maxLevelGranted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  User copyWith(
          {String? id,
          String? email,
          int? currentLevel,
          int? maxLevelGranted,
          DateTime? createdAt}) =>
      User(
        id: id ?? this.id,
        email: email ?? this.email,
        currentLevel: currentLevel ?? this.currentLevel,
        maxLevelGranted: maxLevelGranted ?? this.maxLevelGranted,
        createdAt: createdAt ?? this.createdAt,
      );
  User copyWithCompanion(UsersCompanion data) {
    return User(
      id: data.id.present ? data.id.value : this.id,
      email: data.email.present ? data.email.value : this.email,
      currentLevel: data.currentLevel.present
          ? data.currentLevel.value
          : this.currentLevel,
      maxLevelGranted: data.maxLevelGranted.present
          ? data.maxLevelGranted.value
          : this.maxLevelGranted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('User(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('currentLevel: $currentLevel, ')
          ..write('maxLevelGranted: $maxLevelGranted, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, email, currentLevel, maxLevelGranted, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is User &&
          other.id == this.id &&
          other.email == this.email &&
          other.currentLevel == this.currentLevel &&
          other.maxLevelGranted == this.maxLevelGranted &&
          other.createdAt == this.createdAt);
}

class UsersCompanion extends UpdateCompanion<User> {
  final Value<String> id;
  final Value<String> email;
  final Value<int> currentLevel;
  final Value<int> maxLevelGranted;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.email = const Value.absent(),
    this.currentLevel = const Value.absent(),
    this.maxLevelGranted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    required String email,
    this.currentLevel = const Value.absent(),
    this.maxLevelGranted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        email = Value(email);
  static Insertable<User> custom({
    Expression<String>? id,
    Expression<String>? email,
    Expression<int>? currentLevel,
    Expression<int>? maxLevelGranted,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (email != null) 'email': email,
      if (currentLevel != null) 'current_level': currentLevel,
      if (maxLevelGranted != null) 'max_level_granted': maxLevelGranted,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith(
      {Value<String>? id,
      Value<String>? email,
      Value<int>? currentLevel,
      Value<int>? maxLevelGranted,
      Value<DateTime>? createdAt,
      Value<int>? rowid}) {
    return UsersCompanion(
      id: id ?? this.id,
      email: email ?? this.email,
      currentLevel: currentLevel ?? this.currentLevel,
      maxLevelGranted: maxLevelGranted ?? this.maxLevelGranted,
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
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (currentLevel.present) {
      map['current_level'] = Variable<int>(currentLevel.value);
    }
    if (maxLevelGranted.present) {
      map['max_level_granted'] = Variable<int>(maxLevelGranted.value);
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
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('email: $email, ')
          ..write('currentLevel: $currentLevel, ')
          ..write('maxLevelGranted: $maxLevelGranted, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CardsTable extends Cards with TableInfo<$CardsTable, Card> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _noteIdMeta = const VerificationMeta('noteId');
  @override
  late final GeneratedColumn<String> noteId = GeneratedColumn<String>(
      'note_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES users (id) ON DELETE CASCADE'));
  static const VerificationMeta _deckIdMeta = const VerificationMeta('deckId');
  @override
  late final GeneratedColumn<String> deckId = GeneratedColumn<String>(
      'deck_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
      'state', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('new'));
  static const VerificationMeta _dueDateMeta =
      const VerificationMeta('dueDate');
  @override
  late final GeneratedColumn<DateTime> dueDate = GeneratedColumn<DateTime>(
      'due_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _intervalDaysMeta =
      const VerificationMeta('intervalDays');
  @override
  late final GeneratedColumn<int> intervalDays = GeneratedColumn<int>(
      'interval_days', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _easinessFactorMeta =
      const VerificationMeta('easinessFactor');
  @override
  late final GeneratedColumn<double> easinessFactor = GeneratedColumn<double>(
      'easiness_factor', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(2.500));
  static const VerificationMeta _stabilityMeta =
      const VerificationMeta('stability');
  @override
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
      'stability', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0000));
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
      'difficulty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.00));
  static const VerificationMeta _repsCountMeta =
      const VerificationMeta('repsCount');
  @override
  late final GeneratedColumn<int> repsCount = GeneratedColumn<int>(
      'reps_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _lapsesCountMeta =
      const VerificationMeta('lapsesCount');
  @override
  late final GeneratedColumn<int> lapsesCount = GeneratedColumn<int>(
      'lapses_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _meaningIncorrectCountMeta =
      const VerificationMeta('meaningIncorrectCount');
  @override
  late final GeneratedColumn<int> meaningIncorrectCount = GeneratedColumn<int>(
      'meaning_incorrect_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _meaningCurrentStreakMeta =
      const VerificationMeta('meaningCurrentStreak');
  @override
  late final GeneratedColumn<int> meaningCurrentStreak = GeneratedColumn<int>(
      'meaning_current_streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _readingIncorrectCountMeta =
      const VerificationMeta('readingIncorrectCount');
  @override
  late final GeneratedColumn<int> readingIncorrectCount = GeneratedColumn<int>(
      'reading_incorrect_count', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _readingCurrentStreakMeta =
      const VerificationMeta('readingCurrentStreak');
  @override
  late final GeneratedColumn<int> readingCurrentStreak = GeneratedColumn<int>(
      'reading_current_streak', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        noteId,
        userId,
        deckId,
        state,
        dueDate,
        intervalDays,
        easinessFactor,
        stability,
        difficulty,
        repsCount,
        lapsesCount,
        meaningIncorrectCount,
        meaningCurrentStreak,
        readingIncorrectCount,
        readingCurrentStreak
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(Insertable<Card> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('note_id')) {
      context.handle(_noteIdMeta,
          noteId.isAcceptableOrUnknown(data['note_id']!, _noteIdMeta));
    } else if (isInserting) {
      context.missing(_noteIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('deck_id')) {
      context.handle(_deckIdMeta,
          deckId.isAcceptableOrUnknown(data['deck_id']!, _deckIdMeta));
    } else if (isInserting) {
      context.missing(_deckIdMeta);
    }
    if (data.containsKey('state')) {
      context.handle(
          _stateMeta, state.isAcceptableOrUnknown(data['state']!, _stateMeta));
    }
    if (data.containsKey('due_date')) {
      context.handle(_dueDateMeta,
          dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta));
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('interval_days')) {
      context.handle(
          _intervalDaysMeta,
          intervalDays.isAcceptableOrUnknown(
              data['interval_days']!, _intervalDaysMeta));
    }
    if (data.containsKey('easiness_factor')) {
      context.handle(
          _easinessFactorMeta,
          easinessFactor.isAcceptableOrUnknown(
              data['easiness_factor']!, _easinessFactorMeta));
    }
    if (data.containsKey('stability')) {
      context.handle(_stabilityMeta,
          stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta));
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    }
    if (data.containsKey('reps_count')) {
      context.handle(_repsCountMeta,
          repsCount.isAcceptableOrUnknown(data['reps_count']!, _repsCountMeta));
    }
    if (data.containsKey('lapses_count')) {
      context.handle(
          _lapsesCountMeta,
          lapsesCount.isAcceptableOrUnknown(
              data['lapses_count']!, _lapsesCountMeta));
    }
    if (data.containsKey('meaning_incorrect_count')) {
      context.handle(
          _meaningIncorrectCountMeta,
          meaningIncorrectCount.isAcceptableOrUnknown(
              data['meaning_incorrect_count']!, _meaningIncorrectCountMeta));
    }
    if (data.containsKey('meaning_current_streak')) {
      context.handle(
          _meaningCurrentStreakMeta,
          meaningCurrentStreak.isAcceptableOrUnknown(
              data['meaning_current_streak']!, _meaningCurrentStreakMeta));
    }
    if (data.containsKey('reading_incorrect_count')) {
      context.handle(
          _readingIncorrectCountMeta,
          readingIncorrectCount.isAcceptableOrUnknown(
              data['reading_incorrect_count']!, _readingIncorrectCountMeta));
    }
    if (data.containsKey('reading_current_streak')) {
      context.handle(
          _readingCurrentStreakMeta,
          readingCurrentStreak.isAcceptableOrUnknown(
              data['reading_current_streak']!, _readingCurrentStreakMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Card map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Card(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      noteId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}note_id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      deckId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}deck_id'])!,
      state: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state'])!,
      dueDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}due_date'])!,
      intervalDays: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}interval_days'])!,
      easinessFactor: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}easiness_factor'])!,
      stability: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}stability'])!,
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}difficulty'])!,
      repsCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}reps_count'])!,
      lapsesCount: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}lapses_count'])!,
      meaningIncorrectCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}meaning_incorrect_count'])!,
      meaningCurrentStreak: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}meaning_current_streak'])!,
      readingIncorrectCount: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reading_incorrect_count'])!,
      readingCurrentStreak: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}reading_current_streak'])!,
    );
  }

  @override
  $CardsTable createAlias(String alias) {
    return $CardsTable(attachedDatabase, alias);
  }
}

class Card extends DataClass implements Insertable<Card> {
  final String id;
  final String noteId;
  final String userId;
  final String deckId;
  final String state;
  final DateTime dueDate;
  final int intervalDays;
  final double easinessFactor;
  final double stability;
  final double difficulty;
  final int repsCount;
  final int lapsesCount;
  final int meaningIncorrectCount;
  final int meaningCurrentStreak;
  final int readingIncorrectCount;
  final int readingCurrentStreak;
  const Card(
      {required this.id,
      required this.noteId,
      required this.userId,
      required this.deckId,
      required this.state,
      required this.dueDate,
      required this.intervalDays,
      required this.easinessFactor,
      required this.stability,
      required this.difficulty,
      required this.repsCount,
      required this.lapsesCount,
      required this.meaningIncorrectCount,
      required this.meaningCurrentStreak,
      required this.readingIncorrectCount,
      required this.readingCurrentStreak});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['note_id'] = Variable<String>(noteId);
    map['user_id'] = Variable<String>(userId);
    map['deck_id'] = Variable<String>(deckId);
    map['state'] = Variable<String>(state);
    map['due_date'] = Variable<DateTime>(dueDate);
    map['interval_days'] = Variable<int>(intervalDays);
    map['easiness_factor'] = Variable<double>(easinessFactor);
    map['stability'] = Variable<double>(stability);
    map['difficulty'] = Variable<double>(difficulty);
    map['reps_count'] = Variable<int>(repsCount);
    map['lapses_count'] = Variable<int>(lapsesCount);
    map['meaning_incorrect_count'] = Variable<int>(meaningIncorrectCount);
    map['meaning_current_streak'] = Variable<int>(meaningCurrentStreak);
    map['reading_incorrect_count'] = Variable<int>(readingIncorrectCount);
    map['reading_current_streak'] = Variable<int>(readingCurrentStreak);
    return map;
  }

  CardsCompanion toCompanion(bool nullToAbsent) {
    return CardsCompanion(
      id: Value(id),
      noteId: Value(noteId),
      userId: Value(userId),
      deckId: Value(deckId),
      state: Value(state),
      dueDate: Value(dueDate),
      intervalDays: Value(intervalDays),
      easinessFactor: Value(easinessFactor),
      stability: Value(stability),
      difficulty: Value(difficulty),
      repsCount: Value(repsCount),
      lapsesCount: Value(lapsesCount),
      meaningIncorrectCount: Value(meaningIncorrectCount),
      meaningCurrentStreak: Value(meaningCurrentStreak),
      readingIncorrectCount: Value(readingIncorrectCount),
      readingCurrentStreak: Value(readingCurrentStreak),
    );
  }

  factory Card.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Card(
      id: serializer.fromJson<String>(json['id']),
      noteId: serializer.fromJson<String>(json['noteId']),
      userId: serializer.fromJson<String>(json['userId']),
      deckId: serializer.fromJson<String>(json['deckId']),
      state: serializer.fromJson<String>(json['state']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      intervalDays: serializer.fromJson<int>(json['intervalDays']),
      easinessFactor: serializer.fromJson<double>(json['easinessFactor']),
      stability: serializer.fromJson<double>(json['stability']),
      difficulty: serializer.fromJson<double>(json['difficulty']),
      repsCount: serializer.fromJson<int>(json['repsCount']),
      lapsesCount: serializer.fromJson<int>(json['lapsesCount']),
      meaningIncorrectCount:
          serializer.fromJson<int>(json['meaningIncorrectCount']),
      meaningCurrentStreak:
          serializer.fromJson<int>(json['meaningCurrentStreak']),
      readingIncorrectCount:
          serializer.fromJson<int>(json['readingIncorrectCount']),
      readingCurrentStreak:
          serializer.fromJson<int>(json['readingCurrentStreak']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'noteId': serializer.toJson<String>(noteId),
      'userId': serializer.toJson<String>(userId),
      'deckId': serializer.toJson<String>(deckId),
      'state': serializer.toJson<String>(state),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'intervalDays': serializer.toJson<int>(intervalDays),
      'easinessFactor': serializer.toJson<double>(easinessFactor),
      'stability': serializer.toJson<double>(stability),
      'difficulty': serializer.toJson<double>(difficulty),
      'repsCount': serializer.toJson<int>(repsCount),
      'lapsesCount': serializer.toJson<int>(lapsesCount),
      'meaningIncorrectCount': serializer.toJson<int>(meaningIncorrectCount),
      'meaningCurrentStreak': serializer.toJson<int>(meaningCurrentStreak),
      'readingIncorrectCount': serializer.toJson<int>(readingIncorrectCount),
      'readingCurrentStreak': serializer.toJson<int>(readingCurrentStreak),
    };
  }

  Card copyWith(
          {String? id,
          String? noteId,
          String? userId,
          String? deckId,
          String? state,
          DateTime? dueDate,
          int? intervalDays,
          double? easinessFactor,
          double? stability,
          double? difficulty,
          int? repsCount,
          int? lapsesCount,
          int? meaningIncorrectCount,
          int? meaningCurrentStreak,
          int? readingIncorrectCount,
          int? readingCurrentStreak}) =>
      Card(
        id: id ?? this.id,
        noteId: noteId ?? this.noteId,
        userId: userId ?? this.userId,
        deckId: deckId ?? this.deckId,
        state: state ?? this.state,
        dueDate: dueDate ?? this.dueDate,
        intervalDays: intervalDays ?? this.intervalDays,
        easinessFactor: easinessFactor ?? this.easinessFactor,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        repsCount: repsCount ?? this.repsCount,
        lapsesCount: lapsesCount ?? this.lapsesCount,
        meaningIncorrectCount:
            meaningIncorrectCount ?? this.meaningIncorrectCount,
        meaningCurrentStreak: meaningCurrentStreak ?? this.meaningCurrentStreak,
        readingIncorrectCount:
            readingIncorrectCount ?? this.readingIncorrectCount,
        readingCurrentStreak: readingCurrentStreak ?? this.readingCurrentStreak,
      );
  Card copyWithCompanion(CardsCompanion data) {
    return Card(
      id: data.id.present ? data.id.value : this.id,
      noteId: data.noteId.present ? data.noteId.value : this.noteId,
      userId: data.userId.present ? data.userId.value : this.userId,
      deckId: data.deckId.present ? data.deckId.value : this.deckId,
      state: data.state.present ? data.state.value : this.state,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      intervalDays: data.intervalDays.present
          ? data.intervalDays.value
          : this.intervalDays,
      easinessFactor: data.easinessFactor.present
          ? data.easinessFactor.value
          : this.easinessFactor,
      stability: data.stability.present ? data.stability.value : this.stability,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      repsCount: data.repsCount.present ? data.repsCount.value : this.repsCount,
      lapsesCount:
          data.lapsesCount.present ? data.lapsesCount.value : this.lapsesCount,
      meaningIncorrectCount: data.meaningIncorrectCount.present
          ? data.meaningIncorrectCount.value
          : this.meaningIncorrectCount,
      meaningCurrentStreak: data.meaningCurrentStreak.present
          ? data.meaningCurrentStreak.value
          : this.meaningCurrentStreak,
      readingIncorrectCount: data.readingIncorrectCount.present
          ? data.readingIncorrectCount.value
          : this.readingIncorrectCount,
      readingCurrentStreak: data.readingCurrentStreak.present
          ? data.readingCurrentStreak.value
          : this.readingCurrentStreak,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Card(')
          ..write('id: $id, ')
          ..write('noteId: $noteId, ')
          ..write('userId: $userId, ')
          ..write('deckId: $deckId, ')
          ..write('state: $state, ')
          ..write('dueDate: $dueDate, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('easinessFactor: $easinessFactor, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('repsCount: $repsCount, ')
          ..write('lapsesCount: $lapsesCount, ')
          ..write('meaningIncorrectCount: $meaningIncorrectCount, ')
          ..write('meaningCurrentStreak: $meaningCurrentStreak, ')
          ..write('readingIncorrectCount: $readingIncorrectCount, ')
          ..write('readingCurrentStreak: $readingCurrentStreak')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      noteId,
      userId,
      deckId,
      state,
      dueDate,
      intervalDays,
      easinessFactor,
      stability,
      difficulty,
      repsCount,
      lapsesCount,
      meaningIncorrectCount,
      meaningCurrentStreak,
      readingIncorrectCount,
      readingCurrentStreak);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Card &&
          other.id == this.id &&
          other.noteId == this.noteId &&
          other.userId == this.userId &&
          other.deckId == this.deckId &&
          other.state == this.state &&
          other.dueDate == this.dueDate &&
          other.intervalDays == this.intervalDays &&
          other.easinessFactor == this.easinessFactor &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.repsCount == this.repsCount &&
          other.lapsesCount == this.lapsesCount &&
          other.meaningIncorrectCount == this.meaningIncorrectCount &&
          other.meaningCurrentStreak == this.meaningCurrentStreak &&
          other.readingIncorrectCount == this.readingIncorrectCount &&
          other.readingCurrentStreak == this.readingCurrentStreak);
}

class CardsCompanion extends UpdateCompanion<Card> {
  final Value<String> id;
  final Value<String> noteId;
  final Value<String> userId;
  final Value<String> deckId;
  final Value<String> state;
  final Value<DateTime> dueDate;
  final Value<int> intervalDays;
  final Value<double> easinessFactor;
  final Value<double> stability;
  final Value<double> difficulty;
  final Value<int> repsCount;
  final Value<int> lapsesCount;
  final Value<int> meaningIncorrectCount;
  final Value<int> meaningCurrentStreak;
  final Value<int> readingIncorrectCount;
  final Value<int> readingCurrentStreak;
  final Value<int> rowid;
  const CardsCompanion({
    this.id = const Value.absent(),
    this.noteId = const Value.absent(),
    this.userId = const Value.absent(),
    this.deckId = const Value.absent(),
    this.state = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.intervalDays = const Value.absent(),
    this.easinessFactor = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.repsCount = const Value.absent(),
    this.lapsesCount = const Value.absent(),
    this.meaningIncorrectCount = const Value.absent(),
    this.meaningCurrentStreak = const Value.absent(),
    this.readingIncorrectCount = const Value.absent(),
    this.readingCurrentStreak = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardsCompanion.insert({
    required String id,
    required String noteId,
    required String userId,
    required String deckId,
    this.state = const Value.absent(),
    required DateTime dueDate,
    this.intervalDays = const Value.absent(),
    this.easinessFactor = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.repsCount = const Value.absent(),
    this.lapsesCount = const Value.absent(),
    this.meaningIncorrectCount = const Value.absent(),
    this.meaningCurrentStreak = const Value.absent(),
    this.readingIncorrectCount = const Value.absent(),
    this.readingCurrentStreak = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        noteId = Value(noteId),
        userId = Value(userId),
        deckId = Value(deckId),
        dueDate = Value(dueDate);
  static Insertable<Card> custom({
    Expression<String>? id,
    Expression<String>? noteId,
    Expression<String>? userId,
    Expression<String>? deckId,
    Expression<String>? state,
    Expression<DateTime>? dueDate,
    Expression<int>? intervalDays,
    Expression<double>? easinessFactor,
    Expression<double>? stability,
    Expression<double>? difficulty,
    Expression<int>? repsCount,
    Expression<int>? lapsesCount,
    Expression<int>? meaningIncorrectCount,
    Expression<int>? meaningCurrentStreak,
    Expression<int>? readingIncorrectCount,
    Expression<int>? readingCurrentStreak,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (noteId != null) 'note_id': noteId,
      if (userId != null) 'user_id': userId,
      if (deckId != null) 'deck_id': deckId,
      if (state != null) 'state': state,
      if (dueDate != null) 'due_date': dueDate,
      if (intervalDays != null) 'interval_days': intervalDays,
      if (easinessFactor != null) 'easiness_factor': easinessFactor,
      if (stability != null) 'stability': stability,
      if (difficulty != null) 'difficulty': difficulty,
      if (repsCount != null) 'reps_count': repsCount,
      if (lapsesCount != null) 'lapses_count': lapsesCount,
      if (meaningIncorrectCount != null)
        'meaning_incorrect_count': meaningIncorrectCount,
      if (meaningCurrentStreak != null)
        'meaning_current_streak': meaningCurrentStreak,
      if (readingIncorrectCount != null)
        'reading_incorrect_count': readingIncorrectCount,
      if (readingCurrentStreak != null)
        'reading_current_streak': readingCurrentStreak,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardsCompanion copyWith(
      {Value<String>? id,
      Value<String>? noteId,
      Value<String>? userId,
      Value<String>? deckId,
      Value<String>? state,
      Value<DateTime>? dueDate,
      Value<int>? intervalDays,
      Value<double>? easinessFactor,
      Value<double>? stability,
      Value<double>? difficulty,
      Value<int>? repsCount,
      Value<int>? lapsesCount,
      Value<int>? meaningIncorrectCount,
      Value<int>? meaningCurrentStreak,
      Value<int>? readingIncorrectCount,
      Value<int>? readingCurrentStreak,
      Value<int>? rowid}) {
    return CardsCompanion(
      id: id ?? this.id,
      noteId: noteId ?? this.noteId,
      userId: userId ?? this.userId,
      deckId: deckId ?? this.deckId,
      state: state ?? this.state,
      dueDate: dueDate ?? this.dueDate,
      intervalDays: intervalDays ?? this.intervalDays,
      easinessFactor: easinessFactor ?? this.easinessFactor,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      repsCount: repsCount ?? this.repsCount,
      lapsesCount: lapsesCount ?? this.lapsesCount,
      meaningIncorrectCount:
          meaningIncorrectCount ?? this.meaningIncorrectCount,
      meaningCurrentStreak: meaningCurrentStreak ?? this.meaningCurrentStreak,
      readingIncorrectCount:
          readingIncorrectCount ?? this.readingIncorrectCount,
      readingCurrentStreak: readingCurrentStreak ?? this.readingCurrentStreak,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (noteId.present) {
      map['note_id'] = Variable<String>(noteId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (deckId.present) {
      map['deck_id'] = Variable<String>(deckId.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<DateTime>(dueDate.value);
    }
    if (intervalDays.present) {
      map['interval_days'] = Variable<int>(intervalDays.value);
    }
    if (easinessFactor.present) {
      map['easiness_factor'] = Variable<double>(easinessFactor.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (repsCount.present) {
      map['reps_count'] = Variable<int>(repsCount.value);
    }
    if (lapsesCount.present) {
      map['lapses_count'] = Variable<int>(lapsesCount.value);
    }
    if (meaningIncorrectCount.present) {
      map['meaning_incorrect_count'] =
          Variable<int>(meaningIncorrectCount.value);
    }
    if (meaningCurrentStreak.present) {
      map['meaning_current_streak'] = Variable<int>(meaningCurrentStreak.value);
    }
    if (readingIncorrectCount.present) {
      map['reading_incorrect_count'] =
          Variable<int>(readingIncorrectCount.value);
    }
    if (readingCurrentStreak.present) {
      map['reading_current_streak'] = Variable<int>(readingCurrentStreak.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsCompanion(')
          ..write('id: $id, ')
          ..write('noteId: $noteId, ')
          ..write('userId: $userId, ')
          ..write('deckId: $deckId, ')
          ..write('state: $state, ')
          ..write('dueDate: $dueDate, ')
          ..write('intervalDays: $intervalDays, ')
          ..write('easinessFactor: $easinessFactor, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('repsCount: $repsCount, ')
          ..write('lapsesCount: $lapsesCount, ')
          ..write('meaningIncorrectCount: $meaningIncorrectCount, ')
          ..write('meaningCurrentStreak: $meaningCurrentStreak, ')
          ..write('readingIncorrectCount: $readingIncorrectCount, ')
          ..write('readingCurrentStreak: $readingCurrentStreak, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KGNodesTable extends KGNodes with TableInfo<$KGNodesTable, KGNode> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KGNodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<KGNodeLabel, int> label =
      GeneratedColumn<int>('label', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<KGNodeLabel>($KGNodesTable.$converterlabel);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _propertiesMeta =
      const VerificationMeta('properties');
  @override
  late final GeneratedColumn<String> properties = GeneratedColumn<String>(
      'properties', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, label, name, properties];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'k_g_nodes';
  @override
  VerificationContext validateIntegrity(Insertable<KGNode> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('properties')) {
      context.handle(
          _propertiesMeta,
          properties.isAcceptableOrUnknown(
              data['properties']!, _propertiesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KGNode map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KGNode(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      label: $KGNodesTable.$converterlabel.fromSql(attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}label'])!),
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      properties: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}properties']),
    );
  }

  @override
  $KGNodesTable createAlias(String alias) {
    return $KGNodesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<KGNodeLabel, int, int> $converterlabel =
      const EnumIndexConverter<KGNodeLabel>(KGNodeLabel.values);
}

class KGNode extends DataClass implements Insertable<KGNode> {
  final String id;
  final KGNodeLabel label;
  final String name;
  final String? properties;
  const KGNode(
      {required this.id,
      required this.label,
      required this.name,
      this.properties});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['label'] = Variable<int>($KGNodesTable.$converterlabel.toSql(label));
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || properties != null) {
      map['properties'] = Variable<String>(properties);
    }
    return map;
  }

  KGNodesCompanion toCompanion(bool nullToAbsent) {
    return KGNodesCompanion(
      id: Value(id),
      label: Value(label),
      name: Value(name),
      properties: properties == null && nullToAbsent
          ? const Value.absent()
          : Value(properties),
    );
  }

  factory KGNode.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KGNode(
      id: serializer.fromJson<String>(json['id']),
      label: $KGNodesTable.$converterlabel
          .fromJson(serializer.fromJson<int>(json['label'])),
      name: serializer.fromJson<String>(json['name']),
      properties: serializer.fromJson<String?>(json['properties']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'label':
          serializer.toJson<int>($KGNodesTable.$converterlabel.toJson(label)),
      'name': serializer.toJson<String>(name),
      'properties': serializer.toJson<String?>(properties),
    };
  }

  KGNode copyWith(
          {String? id,
          KGNodeLabel? label,
          String? name,
          Value<String?> properties = const Value.absent()}) =>
      KGNode(
        id: id ?? this.id,
        label: label ?? this.label,
        name: name ?? this.name,
        properties: properties.present ? properties.value : this.properties,
      );
  KGNode copyWithCompanion(KGNodesCompanion data) {
    return KGNode(
      id: data.id.present ? data.id.value : this.id,
      label: data.label.present ? data.label.value : this.label,
      name: data.name.present ? data.name.value : this.name,
      properties:
          data.properties.present ? data.properties.value : this.properties,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KGNode(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('name: $name, ')
          ..write('properties: $properties')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, label, name, properties);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KGNode &&
          other.id == this.id &&
          other.label == this.label &&
          other.name == this.name &&
          other.properties == this.properties);
}

class KGNodesCompanion extends UpdateCompanion<KGNode> {
  final Value<String> id;
  final Value<KGNodeLabel> label;
  final Value<String> name;
  final Value<String?> properties;
  final Value<int> rowid;
  const KGNodesCompanion({
    this.id = const Value.absent(),
    this.label = const Value.absent(),
    this.name = const Value.absent(),
    this.properties = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KGNodesCompanion.insert({
    required String id,
    required KGNodeLabel label,
    required String name,
    this.properties = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        label = Value(label),
        name = Value(name);
  static Insertable<KGNode> custom({
    Expression<String>? id,
    Expression<int>? label,
    Expression<String>? name,
    Expression<String>? properties,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (label != null) 'label': label,
      if (name != null) 'name': name,
      if (properties != null) 'properties': properties,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KGNodesCompanion copyWith(
      {Value<String>? id,
      Value<KGNodeLabel>? label,
      Value<String>? name,
      Value<String?>? properties,
      Value<int>? rowid}) {
    return KGNodesCompanion(
      id: id ?? this.id,
      label: label ?? this.label,
      name: name ?? this.name,
      properties: properties ?? this.properties,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (label.present) {
      map['label'] =
          Variable<int>($KGNodesTable.$converterlabel.toSql(label.value));
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (properties.present) {
      map['properties'] = Variable<String>(properties.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KGNodesCompanion(')
          ..write('id: $id, ')
          ..write('label: $label, ')
          ..write('name: $name, ')
          ..write('properties: $properties, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KGEdgesTable extends KGEdges with TableInfo<$KGEdgesTable, KGEdge> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KGEdgesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sourceIdMeta =
      const VerificationMeta('sourceId');
  @override
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
      'source_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES k_g_nodes (id)'));
  static const VerificationMeta _targetIdMeta =
      const VerificationMeta('targetId');
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
      'target_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES k_g_nodes (id)'));
  @override
  late final GeneratedColumnWithTypeConverter<KGRelationType, int>
      relationType = GeneratedColumn<int>('relation_type', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<KGRelationType>($KGEdgesTable.$converterrelationType);
  static const VerificationMeta _confidenceMeta =
      const VerificationMeta('confidence');
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
      'confidence', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(1.0));
  static const VerificationMeta _metadataMeta =
      const VerificationMeta('metadata');
  @override
  late final GeneratedColumn<String> metadata = GeneratedColumn<String>(
      'metadata', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, sourceId, targetId, relationType, confidence, metadata];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'k_g_edges';
  @override
  VerificationContext validateIntegrity(Insertable<KGEdge> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(_sourceIdMeta,
          sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta));
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(_targetIdMeta,
          targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta));
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
          _confidenceMeta,
          confidence.isAcceptableOrUnknown(
              data['confidence']!, _confidenceMeta));
    }
    if (data.containsKey('metadata')) {
      context.handle(_metadataMeta,
          metadata.isAcceptableOrUnknown(data['metadata']!, _metadataMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {sourceId, targetId, relationType},
      ];
  @override
  KGEdge map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KGEdge(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      sourceId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}source_id'])!,
      targetId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_id'])!,
      relationType: $KGEdgesTable.$converterrelationType.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.int, data['${effectivePrefix}relation_type'])!),
      confidence: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}confidence'])!,
      metadata: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}metadata']),
    );
  }

  @override
  $KGEdgesTable createAlias(String alias) {
    return $KGEdgesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<KGRelationType, int, int> $converterrelationType =
      const EnumIndexConverter<KGRelationType>(KGRelationType.values);
}

class KGEdge extends DataClass implements Insertable<KGEdge> {
  final String id;
  final String sourceId;
  final String targetId;
  final KGRelationType relationType;
  final double confidence;
  final String? metadata;
  const KGEdge(
      {required this.id,
      required this.sourceId,
      required this.targetId,
      required this.relationType,
      required this.confidence,
      this.metadata});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['source_id'] = Variable<String>(sourceId);
    map['target_id'] = Variable<String>(targetId);
    {
      map['relation_type'] = Variable<int>(
          $KGEdgesTable.$converterrelationType.toSql(relationType));
    }
    map['confidence'] = Variable<double>(confidence);
    if (!nullToAbsent || metadata != null) {
      map['metadata'] = Variable<String>(metadata);
    }
    return map;
  }

  KGEdgesCompanion toCompanion(bool nullToAbsent) {
    return KGEdgesCompanion(
      id: Value(id),
      sourceId: Value(sourceId),
      targetId: Value(targetId),
      relationType: Value(relationType),
      confidence: Value(confidence),
      metadata: metadata == null && nullToAbsent
          ? const Value.absent()
          : Value(metadata),
    );
  }

  factory KGEdge.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KGEdge(
      id: serializer.fromJson<String>(json['id']),
      sourceId: serializer.fromJson<String>(json['sourceId']),
      targetId: serializer.fromJson<String>(json['targetId']),
      relationType: $KGEdgesTable.$converterrelationType
          .fromJson(serializer.fromJson<int>(json['relationType'])),
      confidence: serializer.fromJson<double>(json['confidence']),
      metadata: serializer.fromJson<String?>(json['metadata']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sourceId': serializer.toJson<String>(sourceId),
      'targetId': serializer.toJson<String>(targetId),
      'relationType': serializer.toJson<int>(
          $KGEdgesTable.$converterrelationType.toJson(relationType)),
      'confidence': serializer.toJson<double>(confidence),
      'metadata': serializer.toJson<String?>(metadata),
    };
  }

  KGEdge copyWith(
          {String? id,
          String? sourceId,
          String? targetId,
          KGRelationType? relationType,
          double? confidence,
          Value<String?> metadata = const Value.absent()}) =>
      KGEdge(
        id: id ?? this.id,
        sourceId: sourceId ?? this.sourceId,
        targetId: targetId ?? this.targetId,
        relationType: relationType ?? this.relationType,
        confidence: confidence ?? this.confidence,
        metadata: metadata.present ? metadata.value : this.metadata,
      );
  KGEdge copyWithCompanion(KGEdgesCompanion data) {
    return KGEdge(
      id: data.id.present ? data.id.value : this.id,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      relationType: data.relationType.present
          ? data.relationType.value
          : this.relationType,
      confidence:
          data.confidence.present ? data.confidence.value : this.confidence,
      metadata: data.metadata.present ? data.metadata.value : this.metadata,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KGEdge(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId, ')
          ..write('relationType: $relationType, ')
          ..write('confidence: $confidence, ')
          ..write('metadata: $metadata')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sourceId, targetId, relationType, confidence, metadata);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KGEdge &&
          other.id == this.id &&
          other.sourceId == this.sourceId &&
          other.targetId == this.targetId &&
          other.relationType == this.relationType &&
          other.confidence == this.confidence &&
          other.metadata == this.metadata);
}

class KGEdgesCompanion extends UpdateCompanion<KGEdge> {
  final Value<String> id;
  final Value<String> sourceId;
  final Value<String> targetId;
  final Value<KGRelationType> relationType;
  final Value<double> confidence;
  final Value<String?> metadata;
  final Value<int> rowid;
  const KGEdgesCompanion({
    this.id = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.targetId = const Value.absent(),
    this.relationType = const Value.absent(),
    this.confidence = const Value.absent(),
    this.metadata = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KGEdgesCompanion.insert({
    required String id,
    required String sourceId,
    required String targetId,
    required KGRelationType relationType,
    this.confidence = const Value.absent(),
    this.metadata = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        sourceId = Value(sourceId),
        targetId = Value(targetId),
        relationType = Value(relationType);
  static Insertable<KGEdge> custom({
    Expression<String>? id,
    Expression<String>? sourceId,
    Expression<String>? targetId,
    Expression<int>? relationType,
    Expression<double>? confidence,
    Expression<String>? metadata,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceId != null) 'source_id': sourceId,
      if (targetId != null) 'target_id': targetId,
      if (relationType != null) 'relation_type': relationType,
      if (confidence != null) 'confidence': confidence,
      if (metadata != null) 'metadata': metadata,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KGEdgesCompanion copyWith(
      {Value<String>? id,
      Value<String>? sourceId,
      Value<String>? targetId,
      Value<KGRelationType>? relationType,
      Value<double>? confidence,
      Value<String?>? metadata,
      Value<int>? rowid}) {
    return KGEdgesCompanion(
      id: id ?? this.id,
      sourceId: sourceId ?? this.sourceId,
      targetId: targetId ?? this.targetId,
      relationType: relationType ?? this.relationType,
      confidence: confidence ?? this.confidence,
      metadata: metadata ?? this.metadata,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (relationType.present) {
      map['relation_type'] = Variable<int>(
          $KGEdgesTable.$converterrelationType.toSql(relationType.value));
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (metadata.present) {
      map['metadata'] = Variable<String>(metadata.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KGEdgesCompanion(')
          ..write('id: $id, ')
          ..write('sourceId: $sourceId, ')
          ..write('targetId: $targetId, ')
          ..write('relationType: $relationType, ')
          ..write('confidence: $confidence, ')
          ..write('metadata: $metadata, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StudyEventsTable extends StudyEvents
    with TableInfo<$StudyEventsTable, StudyEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StudyEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
      'user_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES users (id) ON DELETE CASCADE'));
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES cards (id) ON DELETE CASCADE'));
  static const VerificationMeta _eventTypeMeta =
      const VerificationMeta('eventType');
  @override
  late final GeneratedColumn<String> eventType = GeneratedColumn<String>(
      'event_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _ratingScoreMeta =
      const VerificationMeta('ratingScore');
  @override
  late final GeneratedColumn<int> ratingScore = GeneratedColumn<int>(
      'rating_score', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _reviewDurationMsMeta =
      const VerificationMeta('reviewDurationMs');
  @override
  late final GeneratedColumn<int> reviewDurationMs = GeneratedColumn<int>(
      'review_duration_ms', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _dirtyMeta = const VerificationMeta('dirty');
  @override
  late final GeneratedColumn<bool> dirty = GeneratedColumn<bool>(
      'dirty', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("dirty" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _deviceSeqMeta =
      const VerificationMeta('deviceSeq');
  @override
  late final GeneratedColumn<int> deviceSeq = GeneratedColumn<int>(
      'device_seq', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _happenedAtMeta =
      const VerificationMeta('happenedAt');
  @override
  late final GeneratedColumn<DateTime> happenedAt = GeneratedColumn<DateTime>(
      'happened_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        userId,
        cardId,
        eventType,
        ratingScore,
        reviewDurationMs,
        dirty,
        deviceSeq,
        happenedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'study_events';
  @override
  VerificationContext validateIntegrity(Insertable<StudyEvent> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta,
          userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    }
    if (data.containsKey('event_type')) {
      context.handle(_eventTypeMeta,
          eventType.isAcceptableOrUnknown(data['event_type']!, _eventTypeMeta));
    } else if (isInserting) {
      context.missing(_eventTypeMeta);
    }
    if (data.containsKey('rating_score')) {
      context.handle(
          _ratingScoreMeta,
          ratingScore.isAcceptableOrUnknown(
              data['rating_score']!, _ratingScoreMeta));
    }
    if (data.containsKey('review_duration_ms')) {
      context.handle(
          _reviewDurationMsMeta,
          reviewDurationMs.isAcceptableOrUnknown(
              data['review_duration_ms']!, _reviewDurationMsMeta));
    }
    if (data.containsKey('dirty')) {
      context.handle(
          _dirtyMeta, dirty.isAcceptableOrUnknown(data['dirty']!, _dirtyMeta));
    }
    if (data.containsKey('device_seq')) {
      context.handle(_deviceSeqMeta,
          deviceSeq.isAcceptableOrUnknown(data['device_seq']!, _deviceSeqMeta));
    } else if (isInserting) {
      context.missing(_deviceSeqMeta);
    }
    if (data.containsKey('happened_at')) {
      context.handle(
          _happenedAtMeta,
          happenedAt.isAcceptableOrUnknown(
              data['happened_at']!, _happenedAtMeta));
    } else if (isInserting) {
      context.missing(_happenedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudyEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudyEvent(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      userId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}user_id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id']),
      eventType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_type'])!,
      ratingScore: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}rating_score']),
      reviewDurationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}review_duration_ms']),
      dirty: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}dirty'])!,
      deviceSeq: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}device_seq'])!,
      happenedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}happened_at'])!,
    );
  }

  @override
  $StudyEventsTable createAlias(String alias) {
    return $StudyEventsTable(attachedDatabase, alias);
  }
}

class StudyEvent extends DataClass implements Insertable<StudyEvent> {
  final String id;
  final String userId;
  final String? cardId;
  final String eventType;
  final int? ratingScore;
  final int? reviewDurationMs;
  final bool dirty;
  final int deviceSeq;
  final DateTime happenedAt;
  const StudyEvent(
      {required this.id,
      required this.userId,
      this.cardId,
      required this.eventType,
      this.ratingScore,
      this.reviewDurationMs,
      required this.dirty,
      required this.deviceSeq,
      required this.happenedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || cardId != null) {
      map['card_id'] = Variable<String>(cardId);
    }
    map['event_type'] = Variable<String>(eventType);
    if (!nullToAbsent || ratingScore != null) {
      map['rating_score'] = Variable<int>(ratingScore);
    }
    if (!nullToAbsent || reviewDurationMs != null) {
      map['review_duration_ms'] = Variable<int>(reviewDurationMs);
    }
    map['dirty'] = Variable<bool>(dirty);
    map['device_seq'] = Variable<int>(deviceSeq);
    map['happened_at'] = Variable<DateTime>(happenedAt);
    return map;
  }

  StudyEventsCompanion toCompanion(bool nullToAbsent) {
    return StudyEventsCompanion(
      id: Value(id),
      userId: Value(userId),
      cardId:
          cardId == null && nullToAbsent ? const Value.absent() : Value(cardId),
      eventType: Value(eventType),
      ratingScore: ratingScore == null && nullToAbsent
          ? const Value.absent()
          : Value(ratingScore),
      reviewDurationMs: reviewDurationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewDurationMs),
      dirty: Value(dirty),
      deviceSeq: Value(deviceSeq),
      happenedAt: Value(happenedAt),
    );
  }

  factory StudyEvent.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudyEvent(
      id: serializer.fromJson<String>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      cardId: serializer.fromJson<String?>(json['cardId']),
      eventType: serializer.fromJson<String>(json['eventType']),
      ratingScore: serializer.fromJson<int?>(json['ratingScore']),
      reviewDurationMs: serializer.fromJson<int?>(json['reviewDurationMs']),
      dirty: serializer.fromJson<bool>(json['dirty']),
      deviceSeq: serializer.fromJson<int>(json['deviceSeq']),
      happenedAt: serializer.fromJson<DateTime>(json['happenedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'userId': serializer.toJson<String>(userId),
      'cardId': serializer.toJson<String?>(cardId),
      'eventType': serializer.toJson<String>(eventType),
      'ratingScore': serializer.toJson<int?>(ratingScore),
      'reviewDurationMs': serializer.toJson<int?>(reviewDurationMs),
      'dirty': serializer.toJson<bool>(dirty),
      'deviceSeq': serializer.toJson<int>(deviceSeq),
      'happenedAt': serializer.toJson<DateTime>(happenedAt),
    };
  }

  StudyEvent copyWith(
          {String? id,
          String? userId,
          Value<String?> cardId = const Value.absent(),
          String? eventType,
          Value<int?> ratingScore = const Value.absent(),
          Value<int?> reviewDurationMs = const Value.absent(),
          bool? dirty,
          int? deviceSeq,
          DateTime? happenedAt}) =>
      StudyEvent(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        cardId: cardId.present ? cardId.value : this.cardId,
        eventType: eventType ?? this.eventType,
        ratingScore: ratingScore.present ? ratingScore.value : this.ratingScore,
        reviewDurationMs: reviewDurationMs.present
            ? reviewDurationMs.value
            : this.reviewDurationMs,
        dirty: dirty ?? this.dirty,
        deviceSeq: deviceSeq ?? this.deviceSeq,
        happenedAt: happenedAt ?? this.happenedAt,
      );
  StudyEvent copyWithCompanion(StudyEventsCompanion data) {
    return StudyEvent(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      eventType: data.eventType.present ? data.eventType.value : this.eventType,
      ratingScore:
          data.ratingScore.present ? data.ratingScore.value : this.ratingScore,
      reviewDurationMs: data.reviewDurationMs.present
          ? data.reviewDurationMs.value
          : this.reviewDurationMs,
      dirty: data.dirty.present ? data.dirty.value : this.dirty,
      deviceSeq: data.deviceSeq.present ? data.deviceSeq.value : this.deviceSeq,
      happenedAt:
          data.happenedAt.present ? data.happenedAt.value : this.happenedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudyEvent(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('cardId: $cardId, ')
          ..write('eventType: $eventType, ')
          ..write('ratingScore: $ratingScore, ')
          ..write('reviewDurationMs: $reviewDurationMs, ')
          ..write('dirty: $dirty, ')
          ..write('deviceSeq: $deviceSeq, ')
          ..write('happenedAt: $happenedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, cardId, eventType, ratingScore,
      reviewDurationMs, dirty, deviceSeq, happenedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudyEvent &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.cardId == this.cardId &&
          other.eventType == this.eventType &&
          other.ratingScore == this.ratingScore &&
          other.reviewDurationMs == this.reviewDurationMs &&
          other.dirty == this.dirty &&
          other.deviceSeq == this.deviceSeq &&
          other.happenedAt == this.happenedAt);
}

class StudyEventsCompanion extends UpdateCompanion<StudyEvent> {
  final Value<String> id;
  final Value<String> userId;
  final Value<String?> cardId;
  final Value<String> eventType;
  final Value<int?> ratingScore;
  final Value<int?> reviewDurationMs;
  final Value<bool> dirty;
  final Value<int> deviceSeq;
  final Value<DateTime> happenedAt;
  final Value<int> rowid;
  const StudyEventsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.eventType = const Value.absent(),
    this.ratingScore = const Value.absent(),
    this.reviewDurationMs = const Value.absent(),
    this.dirty = const Value.absent(),
    this.deviceSeq = const Value.absent(),
    this.happenedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudyEventsCompanion.insert({
    required String id,
    required String userId,
    this.cardId = const Value.absent(),
    required String eventType,
    this.ratingScore = const Value.absent(),
    this.reviewDurationMs = const Value.absent(),
    this.dirty = const Value.absent(),
    required int deviceSeq,
    required DateTime happenedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        userId = Value(userId),
        eventType = Value(eventType),
        deviceSeq = Value(deviceSeq),
        happenedAt = Value(happenedAt);
  static Insertable<StudyEvent> custom({
    Expression<String>? id,
    Expression<String>? userId,
    Expression<String>? cardId,
    Expression<String>? eventType,
    Expression<int>? ratingScore,
    Expression<int>? reviewDurationMs,
    Expression<bool>? dirty,
    Expression<int>? deviceSeq,
    Expression<DateTime>? happenedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (cardId != null) 'card_id': cardId,
      if (eventType != null) 'event_type': eventType,
      if (ratingScore != null) 'rating_score': ratingScore,
      if (reviewDurationMs != null) 'review_duration_ms': reviewDurationMs,
      if (dirty != null) 'dirty': dirty,
      if (deviceSeq != null) 'device_seq': deviceSeq,
      if (happenedAt != null) 'happened_at': happenedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudyEventsCompanion copyWith(
      {Value<String>? id,
      Value<String>? userId,
      Value<String?>? cardId,
      Value<String>? eventType,
      Value<int?>? ratingScore,
      Value<int?>? reviewDurationMs,
      Value<bool>? dirty,
      Value<int>? deviceSeq,
      Value<DateTime>? happenedAt,
      Value<int>? rowid}) {
    return StudyEventsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      cardId: cardId ?? this.cardId,
      eventType: eventType ?? this.eventType,
      ratingScore: ratingScore ?? this.ratingScore,
      reviewDurationMs: reviewDurationMs ?? this.reviewDurationMs,
      dirty: dirty ?? this.dirty,
      deviceSeq: deviceSeq ?? this.deviceSeq,
      happenedAt: happenedAt ?? this.happenedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (eventType.present) {
      map['event_type'] = Variable<String>(eventType.value);
    }
    if (ratingScore.present) {
      map['rating_score'] = Variable<int>(ratingScore.value);
    }
    if (reviewDurationMs.present) {
      map['review_duration_ms'] = Variable<int>(reviewDurationMs.value);
    }
    if (dirty.present) {
      map['dirty'] = Variable<bool>(dirty.value);
    }
    if (deviceSeq.present) {
      map['device_seq'] = Variable<int>(deviceSeq.value);
    }
    if (happenedAt.present) {
      map['happened_at'] = Variable<DateTime>(happenedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudyEventsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('cardId: $cardId, ')
          ..write('eventType: $eventType, ')
          ..write('ratingScore: $ratingScore, ')
          ..write('reviewDurationMs: $reviewDurationMs, ')
          ..write('dirty: $dirty, ')
          ..write('deviceSeq: $deviceSeq, ')
          ..write('happenedAt: $happenedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTable users = $UsersTable(this);
  late final $CardsTable cards = $CardsTable(this);
  late final $KGNodesTable kGNodes = $KGNodesTable(this);
  late final $KGEdgesTable kGEdges = $KGEdgesTable(this);
  late final $StudyEventsTable studyEvents = $StudyEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [users, cards, kGNodes, kGEdges, studyEvents];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('users',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('cards', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('users',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('study_events', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('cards',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('study_events', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$UsersTableCreateCompanionBuilder = UsersCompanion Function({
  required String id,
  required String email,
  Value<int> currentLevel,
  Value<int> maxLevelGranted,
  Value<DateTime> createdAt,
  Value<int> rowid,
});
typedef $$UsersTableUpdateCompanionBuilder = UsersCompanion Function({
  Value<String> id,
  Value<String> email,
  Value<int> currentLevel,
  Value<int> maxLevelGranted,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$UsersTableReferences
    extends BaseReferences<_$AppDatabase, $UsersTable, User> {
  $$UsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CardsTable, List<Card>> _cardsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.cards,
          aliasName: $_aliasNameGenerator(db.users.id, db.cards.userId));

  $$CardsTableProcessedTableManager get cardsRefs {
    final manager = $$CardsTableTableManager($_db, $_db.cards)
        .filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_cardsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$StudyEventsTable, List<StudyEvent>>
      _studyEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.studyEvents,
          aliasName: $_aliasNameGenerator(db.users.id, db.studyEvents.userId));

  $$StudyEventsTableProcessedTableManager get studyEventsRefs {
    final manager = $$StudyEventsTableTableManager($_db, $_db.studyEvents)
        .filter((f) => f.userId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_studyEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$UsersTableFilterComposer extends Composer<_$AppDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentLevel => $composableBuilder(
      column: $table.currentLevel, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get maxLevelGranted => $composableBuilder(
      column: $table.maxLevelGranted,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> cardsRefs(
      Expression<bool> Function($$CardsTableFilterComposer f) f) {
    final $$CardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cards,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableFilterComposer(
              $db: $db,
              $table: $db.cards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> studyEventsRefs(
      Expression<bool> Function($$StudyEventsTableFilterComposer f) f) {
    final $$StudyEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.studyEvents,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$StudyEventsTableFilterComposer(
              $db: $db,
              $table: $db.studyEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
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
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get email => $composableBuilder(
      column: $table.email, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentLevel => $composableBuilder(
      column: $table.currentLevel,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get maxLevelGranted => $composableBuilder(
      column: $table.maxLevelGranted,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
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

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<int> get currentLevel => $composableBuilder(
      column: $table.currentLevel, builder: (column) => column);

  GeneratedColumn<int> get maxLevelGranted => $composableBuilder(
      column: $table.maxLevelGranted, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> cardsRefs<T extends Object>(
      Expression<T> Function($$CardsTableAnnotationComposer a) f) {
    final $$CardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.cards,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableAnnotationComposer(
              $db: $db,
              $table: $db.cards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> studyEventsRefs<T extends Object>(
      Expression<T> Function($$StudyEventsTableAnnotationComposer a) f) {
    final $$StudyEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.studyEvents,
        getReferencedColumn: (t) => t.userId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$StudyEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.studyEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$UsersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UsersTable,
    User,
    $$UsersTableFilterComposer,
    $$UsersTableOrderingComposer,
    $$UsersTableAnnotationComposer,
    $$UsersTableCreateCompanionBuilder,
    $$UsersTableUpdateCompanionBuilder,
    (User, $$UsersTableReferences),
    User,
    PrefetchHooks Function({bool cardsRefs, bool studyEventsRefs})> {
  $$UsersTableTableManager(_$AppDatabase db, $UsersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> email = const Value.absent(),
            Value<int> currentLevel = const Value.absent(),
            Value<int> maxLevelGranted = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UsersCompanion(
            id: id,
            email: email,
            currentLevel: currentLevel,
            maxLevelGranted: maxLevelGranted,
            createdAt: createdAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String email,
            Value<int> currentLevel = const Value.absent(),
            Value<int> maxLevelGranted = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              UsersCompanion.insert(
            id: id,
            email: email,
            currentLevel: currentLevel,
            maxLevelGranted: maxLevelGranted,
            createdAt: createdAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$UsersTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {cardsRefs = false, studyEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (cardsRefs) db.cards,
                if (studyEventsRefs) db.studyEvents
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (cardsRefs)
                    await $_getPrefetchedData<User, $UsersTable, Card>(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._cardsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0).cardsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items),
                  if (studyEventsRefs)
                    await $_getPrefetchedData<User, $UsersTable, StudyEvent>(
                        currentTable: table,
                        referencedTable:
                            $$UsersTableReferences._studyEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$UsersTableReferences(db, table, p0)
                                .studyEventsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.userId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$UsersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UsersTable,
    User,
    $$UsersTableFilterComposer,
    $$UsersTableOrderingComposer,
    $$UsersTableAnnotationComposer,
    $$UsersTableCreateCompanionBuilder,
    $$UsersTableUpdateCompanionBuilder,
    (User, $$UsersTableReferences),
    User,
    PrefetchHooks Function({bool cardsRefs, bool studyEventsRefs})>;
typedef $$CardsTableCreateCompanionBuilder = CardsCompanion Function({
  required String id,
  required String noteId,
  required String userId,
  required String deckId,
  Value<String> state,
  required DateTime dueDate,
  Value<int> intervalDays,
  Value<double> easinessFactor,
  Value<double> stability,
  Value<double> difficulty,
  Value<int> repsCount,
  Value<int> lapsesCount,
  Value<int> meaningIncorrectCount,
  Value<int> meaningCurrentStreak,
  Value<int> readingIncorrectCount,
  Value<int> readingCurrentStreak,
  Value<int> rowid,
});
typedef $$CardsTableUpdateCompanionBuilder = CardsCompanion Function({
  Value<String> id,
  Value<String> noteId,
  Value<String> userId,
  Value<String> deckId,
  Value<String> state,
  Value<DateTime> dueDate,
  Value<int> intervalDays,
  Value<double> easinessFactor,
  Value<double> stability,
  Value<double> difficulty,
  Value<int> repsCount,
  Value<int> lapsesCount,
  Value<int> meaningIncorrectCount,
  Value<int> meaningCurrentStreak,
  Value<int> readingIncorrectCount,
  Value<int> readingCurrentStreak,
  Value<int> rowid,
});

final class $$CardsTableReferences
    extends BaseReferences<_$AppDatabase, $CardsTable, Card> {
  $$CardsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) =>
      db.users.createAlias($_aliasNameGenerator(db.cards.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$StudyEventsTable, List<StudyEvent>>
      _studyEventsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
          db.studyEvents,
          aliasName: $_aliasNameGenerator(db.cards.id, db.studyEvents.cardId));

  $$StudyEventsTableProcessedTableManager get studyEventsRefs {
    final manager = $$StudyEventsTableTableManager($_db, $_db.studyEvents)
        .filter((f) => f.cardId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_studyEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CardsTableFilterComposer extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get noteId => $composableBuilder(
      column: $table.noteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deckId => $composableBuilder(
      column: $table.deckId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intervalDays => $composableBuilder(
      column: $table.intervalDays, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get easinessFactor => $composableBuilder(
      column: $table.easinessFactor,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get repsCount => $composableBuilder(
      column: $table.repsCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lapsesCount => $composableBuilder(
      column: $table.lapsesCount, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get meaningIncorrectCount => $composableBuilder(
      column: $table.meaningIncorrectCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get meaningCurrentStreak => $composableBuilder(
      column: $table.meaningCurrentStreak,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get readingIncorrectCount => $composableBuilder(
      column: $table.readingIncorrectCount,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get readingCurrentStreak => $composableBuilder(
      column: $table.readingCurrentStreak,
      builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> studyEventsRefs(
      Expression<bool> Function($$StudyEventsTableFilterComposer f) f) {
    final $$StudyEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.studyEvents,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$StudyEventsTableFilterComposer(
              $db: $db,
              $table: $db.studyEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CardsTableOrderingComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get noteId => $composableBuilder(
      column: $table.noteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deckId => $composableBuilder(
      column: $table.deckId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get state => $composableBuilder(
      column: $table.state, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get dueDate => $composableBuilder(
      column: $table.dueDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intervalDays => $composableBuilder(
      column: $table.intervalDays,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get easinessFactor => $composableBuilder(
      column: $table.easinessFactor,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get stability => $composableBuilder(
      column: $table.stability, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get repsCount => $composableBuilder(
      column: $table.repsCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lapsesCount => $composableBuilder(
      column: $table.lapsesCount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get meaningIncorrectCount => $composableBuilder(
      column: $table.meaningIncorrectCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get meaningCurrentStreak => $composableBuilder(
      column: $table.meaningCurrentStreak,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get readingIncorrectCount => $composableBuilder(
      column: $table.readingIncorrectCount,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get readingCurrentStreak => $composableBuilder(
      column: $table.readingCurrentStreak,
      builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CardsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardsTable> {
  $$CardsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get noteId =>
      $composableBuilder(column: $table.noteId, builder: (column) => column);

  GeneratedColumn<String> get deckId =>
      $composableBuilder(column: $table.deckId, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<DateTime> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get intervalDays => $composableBuilder(
      column: $table.intervalDays, builder: (column) => column);

  GeneratedColumn<double> get easinessFactor => $composableBuilder(
      column: $table.easinessFactor, builder: (column) => column);

  GeneratedColumn<double> get stability =>
      $composableBuilder(column: $table.stability, builder: (column) => column);

  GeneratedColumn<double> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<int> get repsCount =>
      $composableBuilder(column: $table.repsCount, builder: (column) => column);

  GeneratedColumn<int> get lapsesCount => $composableBuilder(
      column: $table.lapsesCount, builder: (column) => column);

  GeneratedColumn<int> get meaningIncorrectCount => $composableBuilder(
      column: $table.meaningIncorrectCount, builder: (column) => column);

  GeneratedColumn<int> get meaningCurrentStreak => $composableBuilder(
      column: $table.meaningCurrentStreak, builder: (column) => column);

  GeneratedColumn<int> get readingIncorrectCount => $composableBuilder(
      column: $table.readingIncorrectCount, builder: (column) => column);

  GeneratedColumn<int> get readingCurrentStreak => $composableBuilder(
      column: $table.readingCurrentStreak, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> studyEventsRefs<T extends Object>(
      Expression<T> Function($$StudyEventsTableAnnotationComposer a) f) {
    final $$StudyEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.studyEvents,
        getReferencedColumn: (t) => t.cardId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$StudyEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.studyEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CardsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CardsTable,
    Card,
    $$CardsTableFilterComposer,
    $$CardsTableOrderingComposer,
    $$CardsTableAnnotationComposer,
    $$CardsTableCreateCompanionBuilder,
    $$CardsTableUpdateCompanionBuilder,
    (Card, $$CardsTableReferences),
    Card,
    PrefetchHooks Function({bool userId, bool studyEventsRefs})> {
  $$CardsTableTableManager(_$AppDatabase db, $CardsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> noteId = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String> deckId = const Value.absent(),
            Value<String> state = const Value.absent(),
            Value<DateTime> dueDate = const Value.absent(),
            Value<int> intervalDays = const Value.absent(),
            Value<double> easinessFactor = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<int> repsCount = const Value.absent(),
            Value<int> lapsesCount = const Value.absent(),
            Value<int> meaningIncorrectCount = const Value.absent(),
            Value<int> meaningCurrentStreak = const Value.absent(),
            Value<int> readingIncorrectCount = const Value.absent(),
            Value<int> readingCurrentStreak = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CardsCompanion(
            id: id,
            noteId: noteId,
            userId: userId,
            deckId: deckId,
            state: state,
            dueDate: dueDate,
            intervalDays: intervalDays,
            easinessFactor: easinessFactor,
            stability: stability,
            difficulty: difficulty,
            repsCount: repsCount,
            lapsesCount: lapsesCount,
            meaningIncorrectCount: meaningIncorrectCount,
            meaningCurrentStreak: meaningCurrentStreak,
            readingIncorrectCount: readingIncorrectCount,
            readingCurrentStreak: readingCurrentStreak,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String noteId,
            required String userId,
            required String deckId,
            Value<String> state = const Value.absent(),
            required DateTime dueDate,
            Value<int> intervalDays = const Value.absent(),
            Value<double> easinessFactor = const Value.absent(),
            Value<double> stability = const Value.absent(),
            Value<double> difficulty = const Value.absent(),
            Value<int> repsCount = const Value.absent(),
            Value<int> lapsesCount = const Value.absent(),
            Value<int> meaningIncorrectCount = const Value.absent(),
            Value<int> meaningCurrentStreak = const Value.absent(),
            Value<int> readingIncorrectCount = const Value.absent(),
            Value<int> readingCurrentStreak = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CardsCompanion.insert(
            id: id,
            noteId: noteId,
            userId: userId,
            deckId: deckId,
            state: state,
            dueDate: dueDate,
            intervalDays: intervalDays,
            easinessFactor: easinessFactor,
            stability: stability,
            difficulty: difficulty,
            repsCount: repsCount,
            lapsesCount: lapsesCount,
            meaningIncorrectCount: meaningIncorrectCount,
            meaningCurrentStreak: meaningCurrentStreak,
            readingIncorrectCount: readingIncorrectCount,
            readingCurrentStreak: readingCurrentStreak,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$CardsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({userId = false, studyEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (studyEventsRefs) db.studyEvents],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable: $$CardsTableReferences._userIdTable(db),
                    referencedColumn:
                        $$CardsTableReferences._userIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (studyEventsRefs)
                    await $_getPrefetchedData<Card, $CardsTable, StudyEvent>(
                        currentTable: table,
                        referencedTable:
                            $$CardsTableReferences._studyEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CardsTableReferences(db, table, p0)
                                .studyEventsRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.cardId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CardsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CardsTable,
    Card,
    $$CardsTableFilterComposer,
    $$CardsTableOrderingComposer,
    $$CardsTableAnnotationComposer,
    $$CardsTableCreateCompanionBuilder,
    $$CardsTableUpdateCompanionBuilder,
    (Card, $$CardsTableReferences),
    Card,
    PrefetchHooks Function({bool userId, bool studyEventsRefs})>;
typedef $$KGNodesTableCreateCompanionBuilder = KGNodesCompanion Function({
  required String id,
  required KGNodeLabel label,
  required String name,
  Value<String?> properties,
  Value<int> rowid,
});
typedef $$KGNodesTableUpdateCompanionBuilder = KGNodesCompanion Function({
  Value<String> id,
  Value<KGNodeLabel> label,
  Value<String> name,
  Value<String?> properties,
  Value<int> rowid,
});

class $$KGNodesTableFilterComposer
    extends Composer<_$AppDatabase, $KGNodesTable> {
  $$KGNodesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<KGNodeLabel, KGNodeLabel, int> get label =>
      $composableBuilder(
          column: $table.label,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get properties => $composableBuilder(
      column: $table.properties, builder: (column) => ColumnFilters(column));
}

class $$KGNodesTableOrderingComposer
    extends Composer<_$AppDatabase, $KGNodesTable> {
  $$KGNodesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get label => $composableBuilder(
      column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get properties => $composableBuilder(
      column: $table.properties, builder: (column) => ColumnOrderings(column));
}

class $$KGNodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KGNodesTable> {
  $$KGNodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KGNodeLabel, int> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get properties => $composableBuilder(
      column: $table.properties, builder: (column) => column);
}

class $$KGNodesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KGNodesTable,
    KGNode,
    $$KGNodesTableFilterComposer,
    $$KGNodesTableOrderingComposer,
    $$KGNodesTableAnnotationComposer,
    $$KGNodesTableCreateCompanionBuilder,
    $$KGNodesTableUpdateCompanionBuilder,
    (KGNode, BaseReferences<_$AppDatabase, $KGNodesTable, KGNode>),
    KGNode,
    PrefetchHooks Function()> {
  $$KGNodesTableTableManager(_$AppDatabase db, $KGNodesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KGNodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KGNodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KGNodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<KGNodeLabel> label = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> properties = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KGNodesCompanion(
            id: id,
            label: label,
            name: name,
            properties: properties,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required KGNodeLabel label,
            required String name,
            Value<String?> properties = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KGNodesCompanion.insert(
            id: id,
            label: label,
            name: name,
            properties: properties,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$KGNodesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $KGNodesTable,
    KGNode,
    $$KGNodesTableFilterComposer,
    $$KGNodesTableOrderingComposer,
    $$KGNodesTableAnnotationComposer,
    $$KGNodesTableCreateCompanionBuilder,
    $$KGNodesTableUpdateCompanionBuilder,
    (KGNode, BaseReferences<_$AppDatabase, $KGNodesTable, KGNode>),
    KGNode,
    PrefetchHooks Function()>;
typedef $$KGEdgesTableCreateCompanionBuilder = KGEdgesCompanion Function({
  required String id,
  required String sourceId,
  required String targetId,
  required KGRelationType relationType,
  Value<double> confidence,
  Value<String?> metadata,
  Value<int> rowid,
});
typedef $$KGEdgesTableUpdateCompanionBuilder = KGEdgesCompanion Function({
  Value<String> id,
  Value<String> sourceId,
  Value<String> targetId,
  Value<KGRelationType> relationType,
  Value<double> confidence,
  Value<String?> metadata,
  Value<int> rowid,
});

final class $$KGEdgesTableReferences
    extends BaseReferences<_$AppDatabase, $KGEdgesTable, KGEdge> {
  $$KGEdgesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KGNodesTable _sourceIdTable(_$AppDatabase db) => db.kGNodes
      .createAlias($_aliasNameGenerator(db.kGEdges.sourceId, db.kGNodes.id));

  $$KGNodesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<String>('source_id')!;

    final manager = $$KGNodesTableTableManager($_db, $_db.kGNodes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $KGNodesTable _targetIdTable(_$AppDatabase db) => db.kGNodes
      .createAlias($_aliasNameGenerator(db.kGEdges.targetId, db.kGNodes.id));

  $$KGNodesTableProcessedTableManager get targetId {
    final $_column = $_itemColumn<String>('target_id')!;

    final manager = $$KGNodesTableTableManager($_db, $_db.kGNodes)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_targetIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$KGEdgesTableFilterComposer
    extends Composer<_$AppDatabase, $KGEdgesTable> {
  $$KGEdgesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<KGRelationType, KGRelationType, int>
      get relationType => $composableBuilder(
          column: $table.relationType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get metadata => $composableBuilder(
      column: $table.metadata, builder: (column) => ColumnFilters(column));

  $$KGNodesTableFilterComposer get sourceId {
    final $$KGNodesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceId,
        referencedTable: $db.kGNodes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KGNodesTableFilterComposer(
              $db: $db,
              $table: $db.kGNodes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KGNodesTableFilterComposer get targetId {
    final $$KGNodesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetId,
        referencedTable: $db.kGNodes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KGNodesTableFilterComposer(
              $db: $db,
              $table: $db.kGNodes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KGEdgesTableOrderingComposer
    extends Composer<_$AppDatabase, $KGEdgesTable> {
  $$KGEdgesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get relationType => $composableBuilder(
      column: $table.relationType,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get metadata => $composableBuilder(
      column: $table.metadata, builder: (column) => ColumnOrderings(column));

  $$KGNodesTableOrderingComposer get sourceId {
    final $$KGNodesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceId,
        referencedTable: $db.kGNodes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KGNodesTableOrderingComposer(
              $db: $db,
              $table: $db.kGNodes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KGNodesTableOrderingComposer get targetId {
    final $$KGNodesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetId,
        referencedTable: $db.kGNodes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KGNodesTableOrderingComposer(
              $db: $db,
              $table: $db.kGNodes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KGEdgesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KGEdgesTable> {
  $$KGEdgesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KGRelationType, int> get relationType =>
      $composableBuilder(
          column: $table.relationType, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
      column: $table.confidence, builder: (column) => column);

  GeneratedColumn<String> get metadata =>
      $composableBuilder(column: $table.metadata, builder: (column) => column);

  $$KGNodesTableAnnotationComposer get sourceId {
    final $$KGNodesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.sourceId,
        referencedTable: $db.kGNodes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KGNodesTableAnnotationComposer(
              $db: $db,
              $table: $db.kGNodes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$KGNodesTableAnnotationComposer get targetId {
    final $$KGNodesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.targetId,
        referencedTable: $db.kGNodes,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$KGNodesTableAnnotationComposer(
              $db: $db,
              $table: $db.kGNodes,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KGEdgesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KGEdgesTable,
    KGEdge,
    $$KGEdgesTableFilterComposer,
    $$KGEdgesTableOrderingComposer,
    $$KGEdgesTableAnnotationComposer,
    $$KGEdgesTableCreateCompanionBuilder,
    $$KGEdgesTableUpdateCompanionBuilder,
    (KGEdge, $$KGEdgesTableReferences),
    KGEdge,
    PrefetchHooks Function({bool sourceId, bool targetId})> {
  $$KGEdgesTableTableManager(_$AppDatabase db, $KGEdgesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KGEdgesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KGEdgesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KGEdgesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> sourceId = const Value.absent(),
            Value<String> targetId = const Value.absent(),
            Value<KGRelationType> relationType = const Value.absent(),
            Value<double> confidence = const Value.absent(),
            Value<String?> metadata = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KGEdgesCompanion(
            id: id,
            sourceId: sourceId,
            targetId: targetId,
            relationType: relationType,
            confidence: confidence,
            metadata: metadata,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String sourceId,
            required String targetId,
            required KGRelationType relationType,
            Value<double> confidence = const Value.absent(),
            Value<String?> metadata = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KGEdgesCompanion.insert(
            id: id,
            sourceId: sourceId,
            targetId: targetId,
            relationType: relationType,
            confidence: confidence,
            metadata: metadata,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$KGEdgesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({sourceId = false, targetId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (sourceId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.sourceId,
                    referencedTable:
                        $$KGEdgesTableReferences._sourceIdTable(db),
                    referencedColumn:
                        $$KGEdgesTableReferences._sourceIdTable(db).id,
                  ) as T;
                }
                if (targetId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.targetId,
                    referencedTable:
                        $$KGEdgesTableReferences._targetIdTable(db),
                    referencedColumn:
                        $$KGEdgesTableReferences._targetIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$KGEdgesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $KGEdgesTable,
    KGEdge,
    $$KGEdgesTableFilterComposer,
    $$KGEdgesTableOrderingComposer,
    $$KGEdgesTableAnnotationComposer,
    $$KGEdgesTableCreateCompanionBuilder,
    $$KGEdgesTableUpdateCompanionBuilder,
    (KGEdge, $$KGEdgesTableReferences),
    KGEdge,
    PrefetchHooks Function({bool sourceId, bool targetId})>;
typedef $$StudyEventsTableCreateCompanionBuilder = StudyEventsCompanion
    Function({
  required String id,
  required String userId,
  Value<String?> cardId,
  required String eventType,
  Value<int?> ratingScore,
  Value<int?> reviewDurationMs,
  Value<bool> dirty,
  required int deviceSeq,
  required DateTime happenedAt,
  Value<int> rowid,
});
typedef $$StudyEventsTableUpdateCompanionBuilder = StudyEventsCompanion
    Function({
  Value<String> id,
  Value<String> userId,
  Value<String?> cardId,
  Value<String> eventType,
  Value<int?> ratingScore,
  Value<int?> reviewDurationMs,
  Value<bool> dirty,
  Value<int> deviceSeq,
  Value<DateTime> happenedAt,
  Value<int> rowid,
});

final class $$StudyEventsTableReferences
    extends BaseReferences<_$AppDatabase, $StudyEventsTable, StudyEvent> {
  $$StudyEventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $UsersTable _userIdTable(_$AppDatabase db) => db.users
      .createAlias($_aliasNameGenerator(db.studyEvents.userId, db.users.id));

  $$UsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<String>('user_id')!;

    final manager = $$UsersTableTableManager($_db, $_db.users)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CardsTable _cardIdTable(_$AppDatabase db) => db.cards
      .createAlias($_aliasNameGenerator(db.studyEvents.cardId, db.cards.id));

  $$CardsTableProcessedTableManager? get cardId {
    final $_column = $_itemColumn<String>('card_id');
    if ($_column == null) return null;
    final manager = $$CardsTableTableManager($_db, $_db.cards)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cardIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$StudyEventsTableFilterComposer
    extends Composer<_$AppDatabase, $StudyEventsTable> {
  $$StudyEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ratingScore => $composableBuilder(
      column: $table.ratingScore, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get reviewDurationMs => $composableBuilder(
      column: $table.reviewDurationMs,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get dirty => $composableBuilder(
      column: $table.dirty, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get deviceSeq => $composableBuilder(
      column: $table.deviceSeq, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get happenedAt => $composableBuilder(
      column: $table.happenedAt, builder: (column) => ColumnFilters(column));

  $$UsersTableFilterComposer get userId {
    final $$UsersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableFilterComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CardsTableFilterComposer get cardId {
    final $$CardsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableFilterComposer(
              $db: $db,
              $table: $db.cards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$StudyEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $StudyEventsTable> {
  $$StudyEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get eventType => $composableBuilder(
      column: $table.eventType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ratingScore => $composableBuilder(
      column: $table.ratingScore, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get reviewDurationMs => $composableBuilder(
      column: $table.reviewDurationMs,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get dirty => $composableBuilder(
      column: $table.dirty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get deviceSeq => $composableBuilder(
      column: $table.deviceSeq, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get happenedAt => $composableBuilder(
      column: $table.happenedAt, builder: (column) => ColumnOrderings(column));

  $$UsersTableOrderingComposer get userId {
    final $$UsersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableOrderingComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CardsTableOrderingComposer get cardId {
    final $$CardsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableOrderingComposer(
              $db: $db,
              $table: $db.cards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$StudyEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StudyEventsTable> {
  $$StudyEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get eventType =>
      $composableBuilder(column: $table.eventType, builder: (column) => column);

  GeneratedColumn<int> get ratingScore => $composableBuilder(
      column: $table.ratingScore, builder: (column) => column);

  GeneratedColumn<int> get reviewDurationMs => $composableBuilder(
      column: $table.reviewDurationMs, builder: (column) => column);

  GeneratedColumn<bool> get dirty =>
      $composableBuilder(column: $table.dirty, builder: (column) => column);

  GeneratedColumn<int> get deviceSeq =>
      $composableBuilder(column: $table.deviceSeq, builder: (column) => column);

  GeneratedColumn<DateTime> get happenedAt => $composableBuilder(
      column: $table.happenedAt, builder: (column) => column);

  $$UsersTableAnnotationComposer get userId {
    final $$UsersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.userId,
        referencedTable: $db.users,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$UsersTableAnnotationComposer(
              $db: $db,
              $table: $db.users,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$CardsTableAnnotationComposer get cardId {
    final $$CardsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.cardId,
        referencedTable: $db.cards,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CardsTableAnnotationComposer(
              $db: $db,
              $table: $db.cards,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$StudyEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $StudyEventsTable,
    StudyEvent,
    $$StudyEventsTableFilterComposer,
    $$StudyEventsTableOrderingComposer,
    $$StudyEventsTableAnnotationComposer,
    $$StudyEventsTableCreateCompanionBuilder,
    $$StudyEventsTableUpdateCompanionBuilder,
    (StudyEvent, $$StudyEventsTableReferences),
    StudyEvent,
    PrefetchHooks Function({bool userId, bool cardId})> {
  $$StudyEventsTableTableManager(_$AppDatabase db, $StudyEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StudyEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StudyEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StudyEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> userId = const Value.absent(),
            Value<String?> cardId = const Value.absent(),
            Value<String> eventType = const Value.absent(),
            Value<int?> ratingScore = const Value.absent(),
            Value<int?> reviewDurationMs = const Value.absent(),
            Value<bool> dirty = const Value.absent(),
            Value<int> deviceSeq = const Value.absent(),
            Value<DateTime> happenedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyEventsCompanion(
            id: id,
            userId: userId,
            cardId: cardId,
            eventType: eventType,
            ratingScore: ratingScore,
            reviewDurationMs: reviewDurationMs,
            dirty: dirty,
            deviceSeq: deviceSeq,
            happenedAt: happenedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String userId,
            Value<String?> cardId = const Value.absent(),
            required String eventType,
            Value<int?> ratingScore = const Value.absent(),
            Value<int?> reviewDurationMs = const Value.absent(),
            Value<bool> dirty = const Value.absent(),
            required int deviceSeq,
            required DateTime happenedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              StudyEventsCompanion.insert(
            id: id,
            userId: userId,
            cardId: cardId,
            eventType: eventType,
            ratingScore: ratingScore,
            reviewDurationMs: reviewDurationMs,
            dirty: dirty,
            deviceSeq: deviceSeq,
            happenedAt: happenedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$StudyEventsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({userId = false, cardId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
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
                      dynamic>>(state) {
                if (userId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.userId,
                    referencedTable:
                        $$StudyEventsTableReferences._userIdTable(db),
                    referencedColumn:
                        $$StudyEventsTableReferences._userIdTable(db).id,
                  ) as T;
                }
                if (cardId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.cardId,
                    referencedTable:
                        $$StudyEventsTableReferences._cardIdTable(db),
                    referencedColumn:
                        $$StudyEventsTableReferences._cardIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$StudyEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $StudyEventsTable,
    StudyEvent,
    $$StudyEventsTableFilterComposer,
    $$StudyEventsTableOrderingComposer,
    $$StudyEventsTableAnnotationComposer,
    $$StudyEventsTableCreateCompanionBuilder,
    $$StudyEventsTableUpdateCompanionBuilder,
    (StudyEvent, $$StudyEventsTableReferences),
    StudyEvent,
    PrefetchHooks Function({bool userId, bool cardId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableManager get users =>
      $$UsersTableTableManager(_db, _db.users);
  $$CardsTableTableManager get cards =>
      $$CardsTableTableManager(_db, _db.cards);
  $$KGNodesTableTableManager get kGNodes =>
      $$KGNodesTableTableManager(_db, _db.kGNodes);
  $$KGEdgesTableTableManager get kGEdges =>
      $$KGEdgesTableTableManager(_db, _db.kGEdges);
  $$StudyEventsTableTableManager get studyEvents =>
      $$StudyEventsTableTableManager(_db, _db.studyEvents);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$appDatabaseHash() => r'b81d82de1d47a231076e10bea539080a62667e35';

/// Riverpod Provider for the Drift Database instance
///
/// Copied from [appDatabase].
@ProviderFor(appDatabase)
final appDatabaseProvider = Provider<AppDatabase>.internal(
  appDatabase,
  name: r'appDatabaseProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appDatabaseHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AppDatabaseRef = ProviderRef<AppDatabase>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
