import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../safety_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../likes/likes_session.dart';
import '../../settings/settings_session.dart';
import '../../settings/settings_widgets.dart';

final safetyReportsProvider = StateProvider<List<String>>((ref) => const []);

class Sf01HomeScreen extends ConsumerWidget {
  const Sf01HomeScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blocked = ref.watch(settingsBlockListProvider);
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
              DesignRow(
                title: 'Report someone',
                subtitle: '',
                onTap: () async {
                  final report = await editDesignText(
                    context,
                    title: 'Describe the issue',
                    initialValue: '',
                  );
                  if (context.mounted && report != null && report.isNotEmpty) {
                    ref
                        .read(safetyReportsProvider.notifier)
                        .update((reports) => [...reports, report]);
                    showChatNotice(
                      context,
                      'Demo report saved',
                      'You can see this report under My reports and appeals.',
                    );
                  }
                },
              ),
              DesignRow(
                title: 'Blocked list',
                subtitle: '',
                onTap: () => _blockedList(context, ref, blocked),
                trailing: blocked.isEmpty
                    ? null
                    : DesignCopy('${blocked.length}', size: 13),
              ),
              DesignRow(
                title: 'My reports and appeals',
                subtitle: '',
                onTap: () {
                  final reports = ref.read(safetyReportsProvider);
                  showChatNotice(
                    context,
                    'My reports and appeals',
                    reports.isEmpty
                        ? 'No demo reports yet.'
                        : reports.join(' · '),
                  );
                },
              ),
              const SettingsLink(
                'Trusted contacts',
                'For Share my date',
                '/plans/pl-12',
              ),
              DesignRow(
                title: 'Safety quiz',
                subtitle: '',
                onTap: () async {
                  final safe = await confirmChatAction(
                    context,
                    'Safety quiz',
                    'Would you meet somewhere public for a first date?',
                    'Yes',
                  );
                  if (context.mounted && safe)
                    showChatNotice(
                      context,
                      'Safety quiz',
                      'A public venue is a good first-date choice.',
                    );
                },
              ),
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
                  if (context.mounted && words != null)
                    ref.read(hiddenWordsProvider.notifier).state = [
                      for (final word in words.split(','))
                        if (word.trim().isNotEmpty) word.trim(),
                    ];
                },
              ),
              const SettingsDemoRow(
                'Help and support',
                '',
                'Use Report someone to save an issue for review in the demo.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _blockedList(
    BuildContext context,
    WidgetRef ref,
    Set<String> entries,
  ) async {
    final result = await showDialog<String>(
      context: context,
      builder: (dialog) => SimpleDialog(
        title: const Text('Blocked list'),
        children: [
          if (entries.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No blocked phone numbers or email addresses.'),
            ),
          for (final entry in entries)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialog, entry),
              child: Text('Unblock $entry'),
            ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(dialog, ''),
            child: const Text('Contact exclusion'),
          ),
        ],
      ),
    );
    if (!context.mounted || result == null) return;
    if (result.isEmpty) {
      context.push('/settings/st-09');
    } else {
      ref
          .read(settingsBlockListProvider.notifier)
          .update((entries) => {...entries}..remove(result));
    }
  }
}
