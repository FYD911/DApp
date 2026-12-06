import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/mock/plans_data.dart';
import '../plan_session.dart';

class Pl12SharePreviewScreen extends ConsumerWidget {
  const Pl12SharePreviewScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final time = planTimes[ref.watch(proposedTimeProvider)];
    return PlansPage(
      title: 'Share and export preview',
      body: ScreenColumn(
        children: [
          const DesignHeading('What Mum will see'),
          DesignPanel(
            strong: true,
            child: ScreenColumn(
              gap: 8,
              children: [
                for (final (label, value) in [
                  ('Who', 'Ava, 27 (first name only)'),
                  ('Where', time.$2),
                  ('When', time.$1),
                  ('Check-in', 'You will confirm you are safe'),
                ])
                  DesignRow(title: label, subtitle: value, verticalPadding: 8),
              ],
            ),
          ),
          const DesignCopy('Mum does not see your chats or profile.', size: 13),
        ],
      ),
      footer: AppButton(
        'Done',
        onPressed: () async {
          final result = await openDesignSheet(context, 17);
          if (context.mounted && result?.confirmed == true)
            context.go(plansHome);
        },
      ),
    );
  }
}
