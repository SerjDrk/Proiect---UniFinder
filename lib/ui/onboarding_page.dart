import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:unifinder/core/providers.dart';

class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bine ai venit in UniFinder MD',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),
              const Text(
                'Aplicatie offline-first pentru orientare universitara in Republica Moldova. '
                'Datele tale raman pe dispozitiv. Avem nevoie de consimtamant pentru a salva raspunsurile tale la test si favoritele.',
              ),
              const SizedBox(height: 16),
              const _Bullet(
                text:
                    'Test RIASEC (50-100 intrebari) cu scoruri 0..100 si cod top 3 litere',
              ),
              const _Bullet(
                text:
                    'Recomandari programe pe baza similaritatii vectorilor RIASEC',
              ),
              const _Bullet(
                text:
                    'Catalog universitati + ghid de admitere, disponibil offline',
              ),
              const _Bullet(text: 'Optiuni GDPR: stergere date locale oricand'),
              const SizedBox(height: 20),
              FilledButton.icon(
                icon: const Icon(Icons.check),
                label: const Text('Sunt de acord si continui'),
                onPressed: () async {
                  await ref.read(dataRepositoryProvider).setConsentAccepted();
                  ref.invalidate(consentProvider);
                },
              ),
              TextButton(
                onPressed: () => showDialog(
                  context: context,
                  builder: (context) => const _GdprDialog(),
                ),
                child: const Text('Vezi detalii GDPR'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.check_circle_outline, size: 18),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _GdprDialog extends StatelessWidget {
  const _GdprDialog();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('GDPR - Date locale'),
      content: const Text(
        'UniFinder functioneaza offline-first. Raspunsurile la test, istoricul si favoritele sunt stocate local in SQLite. '
        'Poti sterge oricand toate datele din ecranul Profil > GDPR. Nu trimitem date catre un server extern.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    );
  }
}
