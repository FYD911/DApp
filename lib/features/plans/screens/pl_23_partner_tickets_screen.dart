import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

class Pl23PartnerTicketsScreen extends StatelessWidget {
  const Pl23PartnerTicketsScreen({super.key});
  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Partner ticket listings",
    body: ScreenColumn(
      children: [
        const DesignHeading('More events nearby'),
        const DesignNotice(
          'birth-info',
          'Sold by our partners. Opens their website.',
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (name, detail) in const [
              ('Rooftop cinema', r'Fri 13 Dec · from A$[PRICE] · partner'),
              ('Comedy night', 'Sat 14 Dec · partner'),
            ])
              DesignRow(
                title: name,
                subtitle: detail,
                icon: 'birth-calendar',
                onTap: () =>
                    showChatNotice(context, name, '$detail • Demo listing'),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/plans/pl-01')),
  );
}
