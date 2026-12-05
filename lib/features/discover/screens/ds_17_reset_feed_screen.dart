import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds17ResetFeedScreen extends ConsumerWidget {
  const Ds17ResetFeedScreen({super.key});

  Future<void> _openModes(
    BuildContext context,
    WidgetRef ref,
    bool canReset,
  ) async {
    final session = ref.read(discoverProvider.notifier);
    if (canReset) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Reset your feed?'),
          content: const Text(
            'Your passes will be cleared. Your matches and chats will stay.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Keep history'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Reset feed'),
            ),
          ],
        ),
      );
      if (!context.mounted || confirm == null) return;
      if (confirm) session.resetFeed(DateTime.now());
    }

    if (!context.mounted) return;
    final mode = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const DesignHeading('Interest modes', size: 24),
            for (final zone in ['Dating', 'Marriage', 'Friendship'])
              ListTile(
                title: Text(zone),
                onTap: () => Navigator.pop(context, zone),
              ),
          ],
        ),
      ),
    );
    if (!context.mounted || mode == null) return;
    session.setZone(mode);
    context.go(discoverHome);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lastReset = ref.watch(discoverProvider).lastFeedReset;
    final eligible = lastReset?.add(const Duration(days: 30));
    final canReset = eligible == null || !DateTime.now().isBefore(eligible);
    final nextReset = eligible == null
        ? '2 January'
        : MaterialLocalizations.of(context).formatMediumDate(eligible);
    return DiscoverPage(
      title: 'Reset feed',
      hasHeroIcon: true,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignStatusHero(
            icon: 'reset-feed',
            title: 'Reset your feed?',
            detail:
                'Your passes and swipe history are cleared. Matches and chats stay.',
          ),
          DesignNotice(
            'reset-feed-notice',
            'You can do this once every 30 days. Next reset: $nextReset.',
          ),
        ],
      ),
      footer: AppButton(
        'Interest modes',
        onPressed: () => _openModes(context, ref, canReset),
      ),
    );
  }
}
