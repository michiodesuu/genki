import 'package:drift/drift.dart';
import 'users.dart';

class Cards extends Table {
  TextColumn get id => text()();
  TextColumn get noteId => text()();
  TextColumn get userId => text().references(Users, #id, onDelete: KeyAction.cascade)();
  TextColumn get deckId => text()();
  TextColumn get state => text().withDefault(const Constant('new'))();
  DateTimeColumn get dueDate => dateTime()();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  RealColumn get easinessFactor => real().withDefault(const Constant(2.500))();
  RealColumn get stability => real().withDefault(const Constant(0.0000))();
  RealColumn get difficulty => real().withDefault(const Constant(0.00))();
  IntColumn get repsCount => integer().withDefault(const Constant(0))();
  IntColumn get lapsesCount => integer().withDefault(const Constant(0))();
  IntColumn get meaningIncorrectCount => integer().withDefault(const Constant(0))();
  IntColumn get meaningCurrentStreak => integer().withDefault(const Constant(0))();
  IntColumn get readingIncorrectCount => integer().withDefault(const Constant(0))();
  IntColumn get readingCurrentStreak => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
