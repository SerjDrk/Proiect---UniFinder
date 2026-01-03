import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/test_result.dart';

final historyProvider = FutureProvider<List<TestResult>>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getResultsHistory();
});

final favoritesProvider = FutureProvider<List<String>>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getFavorites();
});
