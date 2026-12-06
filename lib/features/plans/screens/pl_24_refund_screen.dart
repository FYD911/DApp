import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../plan_session.dart';

class Pl24RefundScreen extends ConsumerStatefulWidget {
  const Pl24RefundScreen({super.key});
  @override
  ConsumerState<Pl24RefundScreen> createState() => _Pl24RefundScreenState();
}

class _Pl24RefundScreenState extends ConsumerState<Pl24RefundScreen> {
  bool _requested = false;
  @override
  Widget build(BuildContext context) => PlansPage(
    title: 'Refund request',
    body: ScreenColumn(
      children: [
        const DesignHeading('Refund request'),
        const DesignPanel(
          child: ScreenColumn(
            gap: 6,
            children: [
              Text(
                'Singles dinner, Fitzroy',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              DesignCopy(r'Thu 12 Dec · A$[PRICE]', size: 13),
            ],
          ),
        ),
        const DesignCopy('More than 24 hours before: refunded automatically.'),
        const PlanTimeline(
          steps: [('Requested', 'Today'), ('Refund on its way', '3 to 5 days')],
          completed: 1,
        ),
      ],
    ),
    footer: AppButton(
      _requested ? 'Done' : 'Refund request',
      onPressed: () async {
        if (_requested) {
          context.go(plansHome);
          return;
        }
        if (await confirmChatAction(
              context,
              'Confirm refund',
              'Release your demo seat and request a refund?',
              'Request refund',
            ) &&
            mounted) {
          ref.read(eventBookingProvider.notifier).state = false;
          setState(() => _requested = true);
        }
      },
    ),
  );
}
