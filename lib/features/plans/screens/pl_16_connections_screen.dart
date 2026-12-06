import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../plan_session.dart';

class Pl16ConnectionsScreen extends ConsumerWidget {
  const Pl16ConnectionsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(postEventConnectionsProvider);
    return PlansPage(
      title: 'Post-event connections',
      body: ScreenColumn(
        children: [
          const DesignHeading('Who do you want to see again?'),
          const DesignCopy('Matches happen only if both say yes.'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final (name, detail) in const [
                ('Liam, 31', 'Sat next to you'),
                ('Noah, 30', 'Round 3'),
                ('Omar, 32', 'Round 3'),
              ])
                DesignRadioCard(
                  name,
                  detail: detail,
                  selected: selected.contains(name),
                  onTap: () => ref
                      .read(postEventConnectionsProvider.notifier)
                      .update(
                        (names) => names.contains(name)
                            ? ({...names}..remove(name))
                            : {...names, name},
                      ),
                ),
            ],
          ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(plansHome)),
    );
  }
}
