import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';

class Pr01HomeScreen extends StatelessWidget {
  const Pr01HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: 'Profile',
    topLevel: true,
    headerTopPadding: 14,
    body: ScreenColumn(
      children: [
        const Row(
          spacing: 12,
          children: [
            ChatInitial('Zara', size: 58, fontSize: 22),
            Expanded(
              child: ScreenColumn(
                gap: 4,
                children: [
                  DesignHeading('Zara, 29', size: 22),
                  DesignCopy('Verified', size: 13),
                ],
              ),
            ),
          ],
        ),
        const DesignProgress('Profile strength', '82%', .82),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (title, detail, icon, route) in const [
              (
                'Edit Dating card',
                'Photos, prompts, bio',
                'dating',
                '/profile/pr-02',
              ),
              (
                'Marriage card',
                'Timeline, family, faith',
                'marriage',
                '/profile/pr-02?zone=Marriage',
              ),
              (
                'Verification',
                'Liveness done · ID optional',
                'rules-safe',
                '/profile/pr-05',
              ),
              ('Premium', 'Plus and Premium', 'likes-plus', '/profile/pr-06'),
              ('Wallet', 'Credits, boosts', 'boost-live', '/profile/pr-10'),
              ('Signals', '5 of 7 this month', 'discover-today', ''),
              (
                'Photo insights',
                'Which photo works best',
                'photo-add',
                '/profile/pr-12',
              ),
              (
                'Safety Centre',
                'Tools and reports',
                'rules-safe',
                '/chats/ch-13',
              ),
              ('Settings', '', 'device-check', ''),
            ])
              DesignRow(
                title: title,
                subtitle: detail,
                icon: icon,
                onTap: () {
                  if (route.isNotEmpty) {
                    context.push(route);
                  } else if (title == 'Settings') {
                    showProfileSettings(context);
                  } else {
                    showChatNotice(context, title, detail);
                  }
                },
              ),
          ],
        ),
      ],
    ),
  );
}
