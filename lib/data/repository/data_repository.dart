import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import 'package:unifinder/data/local/app_database.dart' as db;
import 'package:unifinder/domain/models/admission_guide.dart' as dm;
import 'package:unifinder/domain/models/program.dart' as dm;
import 'package:unifinder/domain/models/question.dart' as dm;
import 'package:unifinder/domain/models/riasec_profile.dart';
import 'package:unifinder/domain/models/riasec_v2.dart' as dm;
import 'package:unifinder/domain/models/test_result.dart' as dm;
import 'package:unifinder/domain/models/university.dart' as dm;

class DataRepository {
  DataRepository(this._db);

  final db.AppDatabase _db;
  final _uuid = const Uuid();
  List<dm.AdmissionGuide>? _cachedGuides;
  static const int _contentVersion = 3;

  Future<void> seedIfNeeded() async {
    final uniCount = await _db.select(_db.universities).get();
    final storedVersion =
        int.tryParse((await _getKeyValue('data_version')) ?? '0') ?? 0;
    final shouldReseed = uniCount.isEmpty || storedVersion < _contentVersion;
    if (!shouldReseed) return;

    if (uniCount.isNotEmpty && storedVersion < _contentVersion) {
      await _clearContentTables();
    }

    final uniRaw =
        jsonDecode(await rootBundle.loadString('assets/data/universities.json'))
            as Map<String, dynamic>;
    final programsRaw =
        jsonDecode(await rootBundle.loadString('assets/data/programs.json'))
            as Map<String, dynamic>;
    final questionsRaw =
        jsonDecode(await rootBundle.loadString('assets/data/questions.json'))
            as Map<String, dynamic>;
    final guidesRaw =
        jsonDecode(
              await rootBundle.loadString('assets/data/admission_guides.json'),
            )
            as Map<String, dynamic>;

    final universitiesRaw =
        (uniRaw['universities'] as List<dynamic>? ?? const <dynamic>[])
            .whereType<Map>()
            .map((e) => e.cast<String, dynamic>())
            .toList();

    final universitiesById = <String, Map<String, dynamic>>{
      for (final u in universitiesRaw)
        if (u['id'] != null) u['id'].toString(): u,
    };

    final facultyNamesByUniversity = <String, List<String>>{};
    for (final u in universitiesRaw) {
      final uniId = u['id']?.toString();
      if (uniId == null || uniId.isEmpty) continue;
      final faculties = (u['faculties'] as List<dynamic>? ?? const <dynamic>[])
          .whereType<Map>()
          .map((f) => f.cast<String, dynamic>())
          .toList();
      facultyNamesByUniversity[uniId] = faculties
          .map((f) => (f['name'] ?? '').toString().trim())
          .where((name) => name.isNotEmpty)
          .toList();
    }

    final programs = (programsRaw['programs'] as List<dynamic>? ?? const <dynamic>[])
        .whereType<Map>()
        .map((e) => dm.Program.fromJson(e.cast<String, dynamic>()))
        .toList();

    for (final program in programs) {
      universitiesById.putIfAbsent(program.universityId, () {
        return <String, dynamic>{
          'id': program.universityId,
          'name': program.universityId,
          'website': '',
          'city': '',
        };
      });
    }

    final questions = (questionsRaw['questions'] as List<dynamic>).map(
      (e) => dm.Question.fromJson(e as Map<String, dynamic>),
    );

    final genericRaw = guidesRaw['generic'] as Map<String, dynamic>;
    final genericGuide = dm.AdmissionGuide.fromJson({
      'steps': genericRaw['steps'] ?? <String>[],
      'documents': genericRaw['documents'] ?? <String>[],
      'calendar': genericRaw['calendar'] ?? <Map<String, dynamic>>[],
      'applyLink': (genericRaw['links'] as List<dynamic>?)?.isNotEmpty == true
          ? (genericRaw['links'] as List<dynamic>?)?.first['url']
          : null,
    });
    _cachedGuides = [
      genericGuide,
      ...(guidesRaw['universities'] as List<dynamic>).map(
        (e) => dm.AdmissionGuide.fromJson(e as Map<String, dynamic>),
      ),
    ];

    await _db.transaction(() async {
      String readString(Map<String, dynamic> json, String key) =>
          (json[key] ?? '').toString().trim();

      String inferFacultyName(String universityId, String facultyId) {
        final names = facultyNamesByUniversity[universityId];
        final match = RegExp(r'_f(\d+)$').firstMatch(facultyId);
        if (names != null && match != null) {
          final idx = int.tryParse(match.group(1)!) ?? 0;
          final listIndex = idx - 1;
          if (listIndex >= 0 && listIndex < names.length) {
            return names[listIndex];
          }
        }
        return facultyId;
      }

      for (final uni in universitiesById.values) {
        final uniId = readString(uni, 'id');
        if (uniId.isEmpty) continue;
        final website = readString(uni, 'website');
        final city = readString(uni, 'city');
        await _db
            .into(_db.universities)
            .insert(
              db.UniversitiesCompanion.insert(
                id: uniId,
                name: readString(uni, 'name'),
                website: website,
                address: city,
                description: readString(uni, 'description'),
                admissionGuideId: drift.Value(
                  uni['admissionGuideId']?.toString(),
                ),
              ),
            );
      }

      final facultyById = <String, db.FacultiesCompanion>{};
      for (final program in programs) {
        facultyById.putIfAbsent(
          program.facultyId,
          () => db.FacultiesCompanion.insert(
            id: program.facultyId,
            universityId: program.universityId,
            name: inferFacultyName(program.universityId, program.facultyId),
          ),
        );
      }

      for (final faculty in facultyById.values) {
        await _db.into(_db.faculties).insert(faculty);
      }

      for (final program in programs) {
        await _db
            .into(_db.programs)
            .insert(
              db.ProgramsCompanion.insert(
                id: program.id,
                universityId: program.universityId,
                facultyId: program.facultyId,
                name: program.name,
                website: program.website ?? '',
                description: program.description,
                language: program.language,
                duration: program.duration,
                form: program.form,
                tuition: drift.Value(program.tuition),
                admissionRequirements: program.admissionRequirements,
                admissionSteps: program.admissionSteps,
                applicationLink: program.applicationLink ?? '',
                positives: program.positives,
                negatives: program.negatives,
                riasec: jsonEncode(program.riasec.toShortMap()),
              ),
            );
      }

      for (final q in questions) {
        await _db
            .into(_db.questionsTable)
            .insert(
              db.QuestionsTableCompanion.insert(
                id: q.id,
                body: q.text,
                type: q.type.name,
                dimension: drift.Value(q.dimension),
                weight: drift.Value(q.weight),
                options: q.options.isNotEmpty
                    ? drift.Value(
                        jsonEncode(q.options.map((o) => o.toJson()).toList()),
                      )
                    : const drift.Value.absent(),
              ),
            );
      }
    });

    await _setKeyValue('data_version', _contentVersion.toString());
  }

  Future<List<dm.Question>> getQuestions() async {
    final rows = await _db.select(_db.questionsTable).get();
    return rows
        .map(
          (q) => dm.Question(
            id: q.id,
            text: q.body,
            type: dm.QuestionType.values.firstWhere(
              (e) => e.name == q.type,
              orElse: () => dm.QuestionType.likert,
            ),
            dimension: q.dimension,
            weight: q.weight,
            options: q.options == null
                ? []
                : (jsonDecode(q.options!) as List<dynamic>)
                      .map(
                        (e) => dm.QuestionOption.fromJson(
                          e as Map<String, dynamic>,
                        ),
                      )
                      .toList(),
          ),
        )
        .toList();
  }

  Future<dm.RiasecV2Quiz> getRiasecV2Quiz() async {
    final raw = jsonDecode(
      await rootBundle.loadString('assets/data/riasec_quick_v2.json'),
    ) as Map<String, dynamic>;
    return dm.RiasecV2Quiz.fromJson(raw);
  }

  Future<List<dm.University>> getUniversities() async {
    final rows = await _db.select(_db.universities).get();
    final faculties = await _db.select(_db.faculties).get();
    return rows
        .map(
          (u) => dm.University(
            id: u.id,
            name: u.name,
            website: u.website,
            address: u.address,
            description: u.description,
            admissionGuideId: u.admissionGuideId,
            faculties: faculties
                .where((f) => f.universityId == u.id)
                .map((f) => dm.Faculty(id: f.id, name: f.name))
                .toList(),
          ),
        )
        .toList();
  }

  Future<List<dm.Program>> getPrograms({
    String? query,
    String? universityId,
  }) async {
    final select = _db.select(_db.programs);
    if (query != null && query.isNotEmpty) {
      select.where(
        (tbl) =>
            tbl.name.like('%${query.replaceAll('%', '')}%') |
            tbl.description.like('%${query.replaceAll('%', '')}%'),
      );
    }
    if (universityId != null) {
      select.where((tbl) => tbl.universityId.equals(universityId));
    }
    final rows = await select.get();
    return rows.map(_mapProgram).toList();
  }

  Future<dm.Program?> getProgram(String id) async {
    final row = await (_db.select(
      _db.programs,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    return row == null ? null : _mapProgram(row);
  }

  dm.Program _mapProgram(db.Program row) {
    return dm.Program(
      id: row.id,
      universityId: row.universityId,
      facultyId: row.facultyId,
      name: row.name,
      website: row.website,
      description: row.description,
      language: row.language,
      duration: row.duration,
      form: row.form,
      tuition: row.tuition,
      admissionRequirements: row.admissionRequirements,
      admissionSteps: row.admissionSteps,
      applicationLink: row.applicationLink,
      positives: row.positives,
      negatives: row.negatives,
      riasec: RiasecProfile.fromMap(
        (jsonDecode(row.riasec) as Map<String, dynamic>).map(
          (k, v) => MapEntry(k, (v as num).toDouble()),
        ),
      ).normalized(),
    );
  }

  Future<List<dm.Program>> getProgramsByUniversity(String universityId) =>
      getPrograms(universityId: universityId);

  Future<dm.TestResult> saveResult(
    RiasecProfile scores,
    List<dm.UserAnswer> answers, {
    String? code,
  }) async {
    final resultId = _uuid.v4();
    final resultCode = code ?? scores.topCode();
    final now = DateTime.now();
    if (kDebugMode) {
      debugPrint('[TEST] create resultId=$resultId code=$resultCode scores=${scores.toShortMap()}');
    }
    await _db
        .into(_db.testResultsTable)
        .insert(
          db.TestResultsTableCompanion.insert(
            id: resultId,
            code: resultCode,
            scoresJson: jsonEncode(scores.toShortMap()),
            createdAt: now,
          ),
        );
    for (final answer in answers) {
      await _db
          .into(_db.userAnswersTable)
          .insert(
            db.UserAnswersTableCompanion.insert(
              resultId: resultId,
              questionId: answer.questionId,
              value: drift.Value<double>(answer.value),
              selectedOption: drift.Value(answer.selectedOption),
            ),
          );
    }
    if (kDebugMode) {
      final countExp = _db.userAnswersTable.id.count();
      final countRow = await (_db.selectOnly(_db.userAnswersTable)
            ..addColumns([countExp])
            ..where(_db.userAnswersTable.resultId.equals(resultId)))
          .getSingle();
      final answersCount = countRow.read(countExp) ?? 0;
      debugPrint('[TEST] saved answers resultId=$resultId count=$answersCount');
    }
    return dm.TestResult(
      id: resultId,
      scores: scores,
      code: resultCode,
      createdAt: now,
      answers: answers,
    );
  }

  Future<List<dm.TestResult>> getResultsHistory() async {
    final results = await _db.select(_db.testResultsTable).get();
    return results
        .map(
          (r) => dm.TestResult(
            id: r.id,
            scores: RiasecProfile.fromMap(
              (jsonDecode(r.scoresJson) as Map<String, dynamic>).map(
                (k, v) => MapEntry(k, (v as num).toDouble()),
              ),
            ),
            code: r.code,
            createdAt: r.createdAt,
            answers: const [],
          ),
        )
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> saveDraftResponses(Map<String, dynamic> responses) async {
    await _db.transaction(() async {
      await _db.delete(_db.draftResponses).go();
      for (final entry in responses.entries) {
        final val = entry.value;
        String type = 'string';
        String stored = val.toString();
        if (val is num) {
          type = 'num';
          stored = val.toString();
        } else if (val is bool) {
          type = 'bool';
          stored = val ? 'true' : 'false';
        }
        await _db
            .into(_db.draftResponses)
            .insert(
              db.DraftResponsesCompanion.insert(
                questionId: entry.key,
                value: stored,
                valueType: type,
              ),
            );
      }
    });
  }

  Future<Map<String, dynamic>> getDraftResponses() async {
    final rows = await _db.select(_db.draftResponses).get();
    final Map<String, dynamic> result = {};
    for (final row in rows) {
      switch (row.valueType) {
        case 'num':
          result[row.questionId] = double.tryParse(row.value) ?? 0;
          break;
        case 'bool':
          result[row.questionId] = row.value.toLowerCase() == 'true';
          break;
        default:
          result[row.questionId] = row.value;
      }
    }
    return result;
  }

  Future<void> clearDraft() async {
    await _db.delete(_db.draftResponses).go();
    await clearTestProgress();
  }

  Future<void> toggleFavorite(String programId) async {
    final existing = await (_db.select(
      _db.favoritesTable,
    )..where((tbl) => tbl.programId.equals(programId))).getSingleOrNull();
    if (existing == null) {
      await _db
          .into(_db.favoritesTable)
          .insert(db.FavoritesTableCompanion.insert(programId: programId));
    } else {
      await (_db.delete(
        _db.favoritesTable,
      )..where((tbl) => tbl.id.equals(existing.id))).go();
    }
  }

  Future<List<String>> getFavorites() async {
    final rows = await _db.select(_db.favoritesTable).get();
    return rows.map((e) => e.programId).toList();
  }

  Future<bool> isFavorite(String programId) async {
    final row = await (_db.select(
      _db.favoritesTable,
    )..where((tbl) => tbl.programId.equals(programId))).getSingleOrNull();
    return row != null;
  }

  Future<void> clearUserData() => _db.clearUserData();

  Future<void> saveTestProgress(int index) =>
      _setKeyValue('test_progress_index', index.toString());

  Future<int?> getTestProgress() async {
    final value = await _getKeyValue('test_progress_index');
    if (value == null) return null;
    return int.tryParse(value);
  }

  Future<void> clearTestProgress() async {
    await _deleteKey('test_progress_index');
  }

  Future<bool> hasConsent() async {
    final value = await _getKeyValue('consent_accepted');
    return value == 'true';
  }

  Future<void> setConsentAccepted() => _setKeyValue('consent_accepted', 'true');

  Future<List<dm.AdmissionGuide>> getAdmissionGuides() async {
    if (_cachedGuides != null) return _cachedGuides!;
    final raw =
        jsonDecode(
              await rootBundle.loadString('assets/data/admission_guides.json'),
            )
            as Map<String, dynamic>;
    final guides = <dm.AdmissionGuide>[];
    guides.add(
      dm.AdmissionGuide.fromJson(raw['generic'] as Map<String, dynamic>),
    );
    guides.addAll(
      (raw['universities'] as List<dynamic>).map(
        (e) => dm.AdmissionGuide.fromJson(e as Map<String, dynamic>),
      ),
    );
    _cachedGuides = guides;
    return guides;
  }

  Future<dm.AdmissionGuide?> getAdmissionGuideForUniversity(
    String universityId,
  ) async {
    final guides = await getAdmissionGuides();
    return guides.firstWhere(
      (g) => g.universityId == universityId,
      orElse: () => guides.first,
    );
  }

  Future<void> _clearContentTables() async {
    await _db.transaction(() async {
      await _db.delete(_db.favoritesTable).go();
      await _db.delete(_db.programs).go();
      await _db.delete(_db.faculties).go();
      await _db.delete(_db.universities).go();
      await _db.delete(_db.questionsTable).go();
    });
  }

  Future<void> _setKeyValue(String key, String value) async {
    await _db
        .into(_db.keyValues)
        .insertOnConflictUpdate(
          db.KeyValuesCompanion.insert(key: key, value: value),
        );
  }

  Future<String?> _getKeyValue(String key) async {
    final row = await (_db.select(
      _db.keyValues,
    )..where((tbl) => tbl.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> _deleteKey(String key) async {
    await (_db.delete(_db.keyValues)..where((tbl) => tbl.key.equals(key))).go();
  }
}
