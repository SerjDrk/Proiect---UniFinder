import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/program.dart';
import 'package:unifinder/domain/models/university.dart';

final universitiesProvider = FutureProvider<List<University>>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getUniversities();
});

final programsProvider = FutureProvider.autoDispose<List<Program>>((ref) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getPrograms();
});

final programByIdProvider = FutureProvider.family<Program?, String>((ref, id) {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getProgram(id);
});

final favoritesIdsProvider = FutureProvider<List<String>>((ref) {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getFavorites();
});

final programsByUniversityProvider = FutureProvider.family<List<Program>, String>((ref, universityId) async {
  final repo = ref.read(dataRepositoryProvider);
  return repo.getProgramsByUniversity(universityId);
});
