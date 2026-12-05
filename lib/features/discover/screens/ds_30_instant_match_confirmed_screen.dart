import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../chats/chat_session.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds30InstantMatchConfirmedScreen extends ConsumerStatefulWidget {
  const Ds30InstantMatchConfirmedScreen({super.key});
  @override
  ConsumerState<Ds30InstantMatchConfirmedScreen> createState() =>
      _Ds30InstantMatchConfirmedScreenState();
}

class _Ds30InstantMatchConfirmedScreenState
    extends ConsumerState<Ds30InstantMatchConfirmedScreen> {
  late final InstantMatch _demoMatch = InstantMatch('Dating', DateTime.now());

  Future<void> _undo(InstantMatch match) async {
    if (!match.canUndo) {
      showDiscoverMessage(context, 'The 10-minute undo window has ended.');
      return;
    }
    final undo = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Undo this match?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep match'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Undo match'),
          ),
        ],
      ),
    );
    if (!mounted || undo != true) return;
    if (!match.canUndo) {
      showDiscoverMessage(context, 'The 10-minute undo window has ended.');
      return;
    }
    ref.read(instantMatchProvider.notifier).state = null;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/discover/ds-29');
    }
  }

  @override
  Widget build(BuildContext context) {
    final match = ref.watch(instantMatchProvider) ?? _demoMatch;
    final person = ref
        .watch(mockRepositoryProvider)
        .discoverProfile('person-3')
        .person;
    return DiscoverPage(
      title: 'Instant Match confirmed',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Center(
              child: DiscoverInitial(person.name[0], size: 120, fontSize: 48),
            ),
          ),
          Column(
            spacing: 8,
            children: [
              DesignHeading(
                'You matched with ${person.name}',
                align: TextAlign.center,
              ),
              const DesignCopy(
                'You met in person and both scanned. Say hi while it is fresh.',
                align: TextAlign.center,
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final zone in ['Dating', 'Friendship'])
                DesignPill(
                  zone,
                  selected: match.zone == zone,
                  onPressed: () =>
                      ref.read(instantMatchProvider.notifier).state =
                          InstantMatch(zone, match.confirmedAt),
                ),
            ],
          ),
          DesignRow(
            title: 'Undo this match',
            subtitle: 'Within 10 minutes',
            onTap: () => _undo(match),
          ),
        ],
      ),
      footer: AppButton(
        'Chat',
        onPressed: () {
          ref.read(instantMatchProvider.notifier).state = match;
          openChatThread(context, person.id);
        },
      ),
    );
  }
}
