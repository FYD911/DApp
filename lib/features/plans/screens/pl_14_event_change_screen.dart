import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../plan_session.dart';

class Pl14EventChangeScreen extends ConsumerStatefulWidget {
  const Pl14EventChangeScreen({super.key});
  @override
  ConsumerState<Pl14EventChangeScreen> createState() =>
      _Pl14EventChangeScreenState();
}

class _Pl14EventChangeScreenState extends ConsumerState<Pl14EventChangeScreen> {
  String _selection = 'Keep my seat';
  @override
  Widget build(BuildContext context) => PlansPage(
    title: 'Event change',
    body: ScreenColumn(
      children: [
        const DesignNotice(
          'birth-info',
          'The venue changed. Same date, new place.',
        ),
        const ScreenColumn(
          gap: 8,
          children: [
            DesignRow(title: 'Was', subtitle: 'Smith St, Fitzroy'),
            DesignRow(title: 'Now', subtitle: 'Gertrude St, Fitzroy'),
          ],
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final option in [
              'Keep my seat',
              'Move to another date',
              'Get a full refund',
            ])
              DesignRadioCard(
                option,
                selected: _selection == option,
                onTap: () => setState(() => _selection = option),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Refund request',
      onPressed: () async {
        if (_selection == 'Keep my seat') {
          context.push('/plans/pl-15');
        } else if (_selection == 'Move to another date') {
          context.push('/plans/pl-06');
        } else if (await confirmChatAction(
              context,
              'Refund request',
              'Release your demo booking and request a full refund?',
              'Request refund',
            ) &&
            mounted) {
          ref.read(eventBookingProvider.notifier).state = false;
          showChatNotice(
            context,
            'Refund requested',
            'Your demo seat was released.',
          );
        }
      },
    ),
  );
}
