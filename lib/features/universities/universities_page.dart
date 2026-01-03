import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:unifinder/features/recommendations/handwriting_service.dart';
import 'package:unifinder/features/universities/university_providers.dart';

class UniversitiesPage extends ConsumerStatefulWidget {
  const UniversitiesPage({super.key});

  @override
  ConsumerState<UniversitiesPage> createState() => _UniversitiesPageState();
}

class _UniversitiesPageState extends ConsumerState<UniversitiesPage> {
  String query = '';
  String? language;
  String? form;

  @override
  Widget build(BuildContext context) {
    final universities = ref.watch(universitiesProvider);
    final programs = ref.watch(programsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Universitati'),
        actions: [
          IconButton(
            icon: const Icon(Icons.gesture),
            onPressed: () => _openHandwriting(context),
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () => _openScan(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cauta universitate sau program'),
              onChanged: (value) => setState(() => query = value),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('RO'),
                  selected: language == 'RO',
                  onSelected: (v) => setState(() => language = v ? 'RO' : null),
                ),
                FilterChip(
                  label: const Text('EN'),
                  selected: language == 'EN',
                  onSelected: (v) => setState(() => language = v ? 'EN' : null),
                ),
                FilterChip(
                  label: const Text('Forma zi'),
                  selected: form == 'zi',
                  onSelected: (v) => setState(() => form = v ? 'zi' : null),
                ),
                FilterChip(
                  label: const Text('IFR'),
                  selected: form == 'ifr',
                  onSelected: (v) => setState(() => form = v ? 'ifr' : null),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: programs.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, st) => Center(child: Text('Eroare: $e')),
                data: (progs) {
                  return universities.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (e, st) => Center(child: Text('Eroare: $e')),
                    data: (items) {
                      var filtered = items.where((u) => query.isEmpty || u.name.toLowerCase().contains(query.toLowerCase()) || u.description.toLowerCase().contains(query.toLowerCase())).toList();
                      if (language != null || form != null) {
                        final matchedUniIds = progs.where((p) {
                          final langOk = language == null || p.language.toLowerCase().contains(language!.toLowerCase());
                          final formOk = form == null || p.form.toLowerCase().contains(form!);
                          return langOk && formOk;
                        }).map((p) => p.universityId).toSet();
                        filtered = filtered.where((u) => matchedUniIds.contains(u.id)).toList();
                      }
                      return ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final uni = filtered[index];
                          return Card(
                            child: ListTile(
                              title: Text(uni.name),
                              subtitle: Text(uni.description),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.push('/universities/detail/${uni.id}'),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openHandwriting(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(12),
        child: HandwritingCanvas(
          onRecognized: (text) => setState(() => query = text),
        ),
      ),
    );
  }

  void _openScan(BuildContext context) async {
    final service = HandwritingService();
    final text = await service.recognizeTextFromImage(ImageSource.camera);
    if (text != null && mounted) {
      setState(() => query = text);
    }
  }
}
