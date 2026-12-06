import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../plan_widgets.dart';
import '../../chats/chat_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Pl26SquadDiscoveryScreen extends ConsumerStatefulWidget {
  const Pl26SquadDiscoveryScreen({super.key});
  @override
  ConsumerState<Pl26SquadDiscoveryScreen> createState() =>
      _Pl26SquadDiscoveryScreenState();
}

class _Pl26SquadDiscoveryScreenState
    extends ConsumerState<Pl26SquadDiscoveryScreen> {
  String? _action;
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return PlansPage(
      title: 'Squad discover deck',
      footerBand: false,
      body: ScreenColumn(
        children: [
          const DesignHeading('Squads near you'),
          Row(
            spacing: 8,
            children: [
              for (final id in ['person-2', 'person-4'])
                Expanded(
                  child: ProfilePhoto(
                    profile: repo.discoverProfile(id),
                    height: 200,
                    radius: 18,
                    portraitOpacity: .55,
                  ),
                ),
            ],
          ),
          DesignRow(
            title: 'The Climbers',
            subtitle: '4 friends · bouldering, brunch',
            onTap: () => showChatNotice(
              context,
              'The Climbers',
              'Liam, Noah and friends · bouldering and brunch',
            ),
          ),
          PlanChoices(
            const ['Pass', 'Like', 'Super like'],
            primaryChoice: 'Like',
            selected: {if (_action != null) _action!},
            onSelect: (value) => setState(() => _action = value),
          ),
        ],
      ),
      footer: AppButton(
        'Squad invite landing',
        onPressed: () => context.push('/plans/pl-27'),
      ),
    );
  }
}
