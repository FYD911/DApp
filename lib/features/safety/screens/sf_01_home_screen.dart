import 'package:flutter/material.dart';
import '../../../core/widgets/design_widgets.dart';
import '../safety_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../likes/likes_session.dart';
import '../../settings/settings_widgets.dart';

final safetyReportsProvider = StateProvider<List<String>>((ref) => const []);

class Sf01HomeScreen extends ConsumerWidget {
  const Sf01HomeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidden = ref.watch(hiddenWordsProvider);
    return SafetyPage(
      title: 'Safety Centre',
      body: ScreenColumn(
        children: [
          const DesignPanel(
            strong: true,
            child: ScreenColumn(
              gap: 8,
              children: [
                Row(
                  spacing: 8,
                  children: [
                    DesignIcon('rules-safe', 20),
                    Expanded(
                      child: Text(
                        'All safety tools are free',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                DesignCopy('Report, block and share your date from anywhere.'),
              ],
            ),
          ),
          ScreenColumn(
            gap: 8,
            children: [
              const SettingsLink('Report someone', '', '/safety/sf-02'),
              const SettingsLink('Blocked list', '', '/safety/sf-03'),
              const SettingsLink('My reports and appeals', '', '/safety/sf-04'),
              const SettingsLink(
                'Trusted contacts',
                'For Share my date',
                '/safety/sf-05',
              ),
              const SettingsLink('Safety quiz', '', '/safety/sf-11'),
              const SettingsLink('Emergency partner', '', '/plans/pl-12'),
              DesignRow(
                title: 'Hidden words',
                subtitle: '',
                onTap: () async {
                  final words = await editDesignText(
                    context,
                    title: 'Hidden words',
                    initialValue: hidden.join(', '),
                  );
                  if (context.mounted && words != null) {
                    ref.read(hiddenWordsProvider.notifier).state = [
                      for (final word in words.split(','))
                        if (word.trim().isNotEmpty) word.trim(),
                    ];
                  }
                },
              ),
              const SettingsLink('Help and support', '', '/safety/sf-08'),
            ],
          ),
        ],
      ),
    );
  }
}
