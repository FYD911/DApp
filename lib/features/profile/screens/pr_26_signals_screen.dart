import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr26SignalsScreen extends StatelessWidget {
  const Pr26SignalsScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Signals",
    body: ScreenColumn(
      children: [
        const DesignPanel(
          strong: true,
          child: ScreenColumn(
            gap: 10,
            children: [
              Text(
                'Signals: 5 of 7',
                style: TextStyle(
                  fontSize: 16,
                  height: 21 / 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0,
                ),
              ),
              DesignProgress(
                '',
                'Badge at 6',
                5 / 7,
                labelHeight: 16 / 13,
                solidBar: true,
              ),
            ],
          ),
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (index, label) in const [
              'Selfie verified',
              'Thoughtful likes',
              'Replies to likes',
              'Meaningful chats',
              'Confirms dates',
              'Browses with intent',
              'Profile kept fresh',
            ].indexed)
              DesignRow(
                title: label,
                subtitle: '',
                trailing: DesignCopy(index < 5 ? 'Done' : 'To do', size: 13),
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Badges",
      onPressed: () => context.push('/profile/pr-17'),
    ),
  );
}
