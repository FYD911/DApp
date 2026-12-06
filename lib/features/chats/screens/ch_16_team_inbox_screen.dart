import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';

class Ch16TeamInboxScreen extends StatelessWidget {
  const Ch16TeamInboxScreen({super.key});

  @override
  Widget build(BuildContext context) => ChatPage(
    title: 'Team inbox',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Team inbox'),
        Column(
          spacing: 8,
          children: [
            for (final (title, message, route) in const [
              (
                'New: Instant Match',
                'Met someone at an event? Scan their code to match.',
                '/discover/ds-29',
              ),
              (
                'Your weekly safety tip',
                'Always meet in a public place first.',
                '/chats/ch-13',
              ),
            ])
              InkWell(
                onTap: () => context.push(route),
                borderRadius: BorderRadius.circular(20),
                child: DesignPanel(
                  child: Column(
                    spacing: 10,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0,
                        ),
                      ),
                      Text(
                        message,
                        style: const TextStyle(fontSize: 15, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go(MainTab.chats.path)),
  );
}
