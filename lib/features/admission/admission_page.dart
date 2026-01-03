import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:unifinder/core/providers.dart';
import 'package:unifinder/domain/models/admission_guide.dart';
import 'package:url_launcher/url_launcher.dart';

class AdmissionPage extends ConsumerWidget {
  const AdmissionPage({super.key, required this.universityId});

  final String universityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            final router = GoRouter.of(context);
            if (router.canPop()) {
              router.pop();
            } else {
              router.go('/');
            }
          },
        ),
        title: const Text('Ghid admitere'),
      ),
      body: FutureBuilder<AdmissionGuide?>(
        future: ref.read(dataRepositoryProvider).getAdmissionGuideForUniversity(universityId),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Eroare: ${snapshot.error}'));
          }
          final guide = snapshot.data;
          if (guide == null) {
            return Center(child: Text('Nu exista ghid de admitere pentru: $universityId'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Universitate: $universityId', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              const Text('Pasi', style: TextStyle(fontWeight: FontWeight.bold)),
              ...guide.steps.map((e) => ListTile(leading: const Icon(Icons.check_circle_outline), title: Text(e))),
              const SizedBox(height: 12),
              const Text('Documente', style: TextStyle(fontWeight: FontWeight.bold)),
              ...guide.documents.map((e) => ListTile(leading: const Icon(Icons.folder_shared), title: Text(e))),
              const SizedBox(height: 12),
              if (guide.calendar.isNotEmpty) const Text('Calendar', style: TextStyle(fontWeight: FontWeight.bold)),
              ...guide.calendar.map((c) => ListTile(leading: const Icon(Icons.event), title: Text(c.label), subtitle: Text(c.date))),
              const SizedBox(height: 12),
              if (guide.applyLink != null)
                FilledButton.icon(
                  onPressed: () async {
                    final uri = Uri.parse(guide.applyLink!);
                    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
                      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Nu pot deschide linkul')));
                    }
                  },
                  icon: const Icon(Icons.open_in_new),
                  label: Text('Aplica online: ${guide.applyLink}'),
                ),
            ],
          );
        },
      ),
    );
  }
}
