import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../plan_session.dart';

class Pl07BookingScreen extends ConsumerWidget {
  const Pl07BookingScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booked = ref.watch(eventBookingProvider);
    return PlansPage(
      title: 'Event booking',
      body: ScreenColumn(
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              gradient: AppColors.actionGradient,
              borderRadius: BorderRadius.circular(22),
            ),
          ),
          const DesignHeading('Singles dinner, Fitzroy'),
          ScreenColumn(
            gap: 8,
            children: [
              const DesignRow(
                title: 'Thu 12 Dec, 7 pm',
                subtitle: '',
                icon: 'birth-calendar',
                trailing: const DesignIcon('row-chevron', 18),
              ),
              const DesignRow(
                title: 'Smith St, Fitzroy',
                subtitle: '',
                icon: 'plan-pin',
                trailing: const DesignIcon('row-chevron', 18),
              ),
              DesignRow(
                title: booked ? '5 of 12 seats left' : '6 of 12 seats left',
                subtitle: 'Ages 27 to 35',
                icon: 'recovery-phone',
                trailing: const DesignIcon('row-chevron', 18),
              ),
            ],
          ),
          const DesignCopy(
            r'A$[PRICE] · Refund automatic up to 24 hours before.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        booked ? 'View ticket' : 'Booking confirmed or waitlisted',
        onPressed: () async {
          if (booked) {
            context.push('/plans/pl-15');
            return;
          }
          final ok = await confirmChatAction(
            context,
            'Book a seat',
            'Reserve a seat at Singles dinner, Fitzroy in this demo?',
            'Book seat',
          );
          if (context.mounted && ok) {
            ref.read(eventBookingProvider.notifier).state = true;
            context.push('/plans/pl-15');
          }
        },
      ),
    );
  }
}
