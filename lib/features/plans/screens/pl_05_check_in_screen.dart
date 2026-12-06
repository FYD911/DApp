import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../plan_session.dart';

class Pl05CheckInScreen extends ConsumerStatefulWidget {
  const Pl05CheckInScreen({super.key});
  @override
  ConsumerState<Pl05CheckInScreen> createState() => _Pl05CheckInScreenState();
}

class _Pl05CheckInScreenState extends ConsumerState<Pl05CheckInScreen> {
  late String _answer =
      ref.read(dateCheckInProvider) ?? 'We met and it was good';
  @override
  Widget build(BuildContext context) => PlansPage(
    title: 'Post-date check-in',
    body: ScreenColumn(
      children: [
        const ChatHero(
          icon: 'on-28-status',
          title: 'How was it?',
          subtitle: 'Only you see this.',
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final choice in [
              'We met and it was good',
              'We met, not for me',
              'We did not meet',
              'I need help',
            ])
              DesignRadioCard(
                choice,
                selected: _answer == choice,
                detail: choice == 'I need help'
                    ? 'Talk to our safety team'
                    : null,
                onTap: () => setState(() => _answer = choice),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Done',
      onPressed: () {
        ref.read(dateCheckInProvider.notifier).state = _answer;
        if (_answer == 'I need help') {
          context.push('/chats/ch-16');
        } else {
          context.go(plansHome);
        }
      },
    ),
  );
}
