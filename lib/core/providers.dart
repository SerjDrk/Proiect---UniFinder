import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:unifinder/data/local/app_database.dart';
import 'package:unifinder/data/repository/data_repository.dart';
import 'package:unifinder/data/services/recommendation_engine.dart';
import 'package:unifinder/features/test/services/test_scoring_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final dataRepositoryProvider = Provider<DataRepository>((ref) {
  final repo = DataRepository(ref.read(databaseProvider));
  return repo;
});

final seedProvider = FutureProvider<void>((ref) async {
  await ref.read(dataRepositoryProvider).seedIfNeeded();
});

final recommendationEngineProvider = Provider<RecommendationEngine>(
  (ref) => RecommendationEngine(),
);

final testScoringServiceProvider = Provider<TestScoringService>(
  (ref) => TestScoringService(),
);

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

final consentProvider = FutureProvider<bool>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.hasConsent();
});
