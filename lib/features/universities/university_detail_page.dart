import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/features/profile/profile_providers.dart';
import 'package:unifinder/features/universities/university_providers.dart';

class UniversityDetailPage extends ConsumerWidget {
  const UniversityDetailPage({super.key, required this.universityId});

  final String universityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final universities = ref.watch(universitiesProvider);
    final programs = ref.watch(programsByUniversityProvider(universityId));
    final favorites = ref.watch(favoritesIdsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalii universitate'),
        actions: [
          IconButton(
            icon: const Icon(Icons.article_outlined),
            onPressed: () => context.push('/admission/$universityId'),
          )
        ],
      ),
      body: universities.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Eroare: $e')),
        data: (items) {
          final uni = items.firstWhere((e) => e.id == universityId);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(uni.name, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(uni.description),
              const SizedBox(height: 10),
              Text('Website: ${uni.website ?? 'N/A'}'),
              Text('Adresa: ${uni.address}'),
              const SizedBox(height: 16),
              const Text('Facultati', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: uni.faculties.map((f) => Chip(label: Text(f.name))).toList(),
              ),
              const SizedBox(height: 16),
              const Text('Programe', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              programs.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Text('Eroare: $e'),
                data: (list) {
                  if (list.isEmpty) return const Text('Nu sunt programe listate.');
                  return Column(
                    children: list
                        .map(
                          (p) => Card(
                            child: ListTile(
                              title: Text(p.name),
                              subtitle: Text('${p.duration} • ${p.language}\n${p.description}'),
                              isThreeLine: true,
                              trailing: favorites.when(
                                data: (ids) => IconButton(
                                  icon: Icon(ids.contains(p.id) ? Icons.favorite : Icons.favorite_border),
                                  onPressed: () async {
                                    await ref.read(dataRepositoryProvider).toggleFavorite(p.id);
                                    ref.invalidate(favoritesIdsProvider);
                                    ref.invalidate(favoritesProvider);
                                  },
                                ),
                                loading: () => const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                ),
                                error: (error, stack) => const SizedBox.shrink(),
                              ),
                              onTap: () => context.push('/program/${p.id}'),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
