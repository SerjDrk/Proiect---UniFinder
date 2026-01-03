import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Universities extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get website => text()();
  TextColumn get address => text()();
  TextColumn get description => text()();
  TextColumn get admissionGuideId => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Faculties extends Table {
  TextColumn get id => text()();
  TextColumn get universityId => text().references(Universities, #id)();
  TextColumn get name => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class Programs extends Table {
  TextColumn get id => text()();
  TextColumn get universityId => text().references(Universities, #id)();
  TextColumn get facultyId => text().references(Faculties, #id)();
  TextColumn get name => text()();
  TextColumn get website => text()();
  TextColumn get description => text()();
  TextColumn get language => text()();
  TextColumn get duration => text()();
  TextColumn get form => text()();
  TextColumn get tuition => text().nullable()();
  TextColumn get admissionRequirements =>
      text().map(const StringListConverter())();
  TextColumn get admissionSteps => text().map(const StringListConverter())();
  TextColumn get applicationLink => text()();
  TextColumn get positives => text().map(const StringListConverter())();
  TextColumn get negatives => text().map(const StringListConverter())();
  TextColumn get riasec => text()(); // stored as JSON map

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class QuestionsTable extends Table {
  TextColumn get id => text()();
  TextColumn get body => text()();
  TextColumn get type => text()();
  TextColumn get dimension => text().nullable()();
  RealColumn get weight => real().withDefault(const Constant(1.0))();
  TextColumn get options => text().nullable()(); // JSON string

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class TestResultsTable extends Table {
  TextColumn get id => text()();
  TextColumn get code => text()();
  TextColumn get scoresJson => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class UserAnswersTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get resultId => text().references(TestResultsTable, #id)();
  TextColumn get questionId => text()();
  RealColumn get value => real().withDefault(const Constant(0.0))();
  TextColumn get selectedOption => text().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {resultId, questionId}, // ensures one answer per question per test
  ];
}

class FavoritesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get programId => text().references(Programs, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class DraftResponses extends Table {
  TextColumn get questionId => text()();
  TextColumn get value =>
      text()(); // stored as string to support multiple types
  TextColumn get valueType => text()(); // num|string|bool

  @override
  Set<Column<Object>> get primaryKey => {questionId};
}

class KeyValues extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) {
    return fromDb.isEmpty ? <String>[] : (fromDb.split('|'));
  }

  @override
  String toSql(List<String> value) {
    return value.join('|');
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'unifinder.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(
  tables: [
    Universities,
    Faculties,
    Programs,
    QuestionsTable,
    TestResultsTable,
    UserAnswersTable,
    FavoritesTable,
    DraftResponses,
    KeyValues,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.createTable(draftResponses);
        await migrator.createTable(keyValues);
      }
      if (from < 3) {
        await migrator.deleteTable('user_answers_table');
        await migrator.createTable(userAnswersTable);
      }
      if (from < 4) {
        // Force recreation to ensure NOT NULL + default on value column
        await migrator.deleteTable('user_answers_table');
        await migrator.createTable(userAnswersTable);
      }
    },
  );

  Future<void> clearUserData() async {
    await transaction(() async {
      await delete(favoritesTable).go();
      await delete(userAnswersTable).go();
      await delete(testResultsTable).go();
      await delete(draftResponses).go();
      await delete(keyValues).go();
    });
  }
}
