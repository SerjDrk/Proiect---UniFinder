import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/features/profile/profile_providers.dart';
import 'package:unifinder/features/universities/university_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);
    final favorites = ref.watch(favoritesProvider);
    final programs = ref.watch(programsProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Istoric teste', style: TextStyle(fontWeight: FontWeight.bold)),
          history.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Text('Eroare: $e'),
            data: (items) {
              if (items.isEmpty) return const ListTile(title: Text('Niciun test completat.'));
              return Column(
                children: items
                    .map(
                      (r) => Card(
                        child: ListTile(
                          title: Text(r.code),
                          subtitle: Text(r.createdAt.toLocal().toString()),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.go('/recommendations', extra: r),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 16),
          const Text('Favorite', style: TextStyle(fontWeight: FontWeight.bold)),
          favorites.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Text('Eroare: $e'),
            data: (favIds) => programs.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, st) => Text('Eroare: $e'),
              data: (progs) {
                final favPrograms = progs.where((p) => favIds.contains(p.id)).toList();
                if (favPrograms.isEmpty) return const ListTile(title: Text('Nimic salvat.'));
                return Column(
                  children: favPrograms
                      .map((p) => Card(
                            child: ListTile(
                              title: Text(p.name),
                              subtitle: Text(p.universityId),
                              onTap: () => context.push('/admission/${p.universityId}', extra: p),
                            ),
                          ))
                      .toList(),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          const Text('GDPR si setari', style: TextStyle(fontWeight: FontWeight.bold)),
          Card(
            child: ListTile(
              leading: const Icon(Icons.delete_forever),
              title: const Text('Sterge toate datele locale'),
              onTap: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Confirma stergerea'),
                    content: const Text('Acest lucru va sterge istoricul testelor si favoritele.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Anuleaza')),
                      FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Sterge')),
                    ],
                  ),
                );
                if (confirmed == true) {
                  await ref.read(dataRepositoryProvider).clearUserData();
                  ref.invalidate(historyProvider);
                  ref.invalidate(favoritesProvider);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Date sterse')));
                  }
                }
              },
            ),
          ),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.brightness_6),
              title: const Text('Dark mode'),
              value: themeMode == ThemeMode.dark,
              onChanged: (v) => ref.read(themeModeProvider.notifier).state = v ? ThemeMode.dark : ThemeMode.light,
            ),
          ),
        ],
      ),
    );
  }
}
