import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';
import 'package:qr_flutter/qr_flutter.dart';

class Pl15TicketsScreen extends StatelessWidget {
  const Pl15TicketsScreen({super.key});
  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Ticket wallet",
    body: ScreenColumn(
      children: [
        const DesignHeading('Tickets'),
        DesignPanel(
          strong: true,
          child: ScreenColumn(
            gap: 10,
            children: [
              InkWell(
                onTap: () => openDesignSheet(context, 22),
                child: const Text(
                  'Singles dinner, Fitzroy',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ),
              const DesignCopy('Thu 12 Dec · Seat 4', size: 13),
              Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: QrImageView(
                      data: 'dtm-demo:singles-dinner-fitzroy:seat-4',
                      size: 170,
                      padding: EdgeInsets.zero,
                      semanticsLabel: 'Demo ticket QR code for seat 4',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        DesignRow(
          title: 'Past tickets',
          subtitle: '2',
          onTap: () => showChatNotice(
            context,
            'Past tickets',
            'Live voice round · November\nPicnic in Carlton Gardens · October',
          ),
        ),
      ],
    ),
    footer: AppButton(
      'Event guest list',
      onPressed: () => context.push('/plans/pl-19'),
    ),
  );
}
