import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

class Pl11ReservationScreen extends StatelessWidget {
  const Pl11ReservationScreen({super.key});
  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Venue reservation status",
    body: ScreenColumn(
      children: [
        const DesignHeading('Table booked'),
        const PlanTimeline(
          steps: [
            ('Request sent', 'Mon 2 Dec'),
            ('Held by venue', 'Tue 3 Dec'),
            ('Confirmed', 'Waiting for venue'),
          ],
          completed: 2,
          stepPadding: 7,
        ),
        DesignRow(
          title: 'Higher Ground, Melbourne',
          subtitle: 'Sat 7 Dec, 11:00 · table for 2',
          minHeight: 64,
          onTap: () => context.push('/plans/pl-22'),
        ),
      ],
    ),
    footer: AppButton(
      'Reservation requests',
      onPressed: () => showChatNotice(
        context,
        'Reservation requests',
        'Higher Ground is holding a table for two while the venue confirms.',
      ),
    ),
  );
}
