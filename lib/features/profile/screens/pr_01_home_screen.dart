import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';

class Pr01HomeScreen extends StatelessWidget {
  const Pr01HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: 'Profile',
    topLevel: true,
    headerTopPadding: 17,
    body: ScreenColumn(
      children: [
        const ScreenColumn(
          gap: 11,
          children: [
            Row(
              spacing: 14,
              children: [
                DiscoverInitial('Z', size: 72, fontSize: 28),
                Expanded(
                  child: ScreenColumn(
                    gap: 4,
                    children: [
                      DesignHeading('Zara, 29', size: 22),
                      Row(
                        spacing: 6,
                        children: [
                          DesignIcon('plan-check', 14),
                          Text(
                            'Verified',
                            style: TextStyle(
                              color: AppColors.hot,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            DesignPanel(
              strong: true,
              child: DesignProgress(
                'Profile strength',
                '82%',
                .82,
                labelSize: 16,
                detailSize: 16,
                labelWeight: FontWeight.w700,
                labelHeight: 21 / 16,
                headerGap: 10,
                solidBar: true,
              ),
            ),
          ],
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (title, detail, route) in const [
              ('Edit Dating card', 'Photos, prompts, bio', '/profile/pr-02'),
              (
                'Marriage card',
                'Timeline, family, faith',
                '/profile/pr-02?zone=Marriage',
              ),
              ('Verification', 'Liveness done · ID optional', '/profile/pr-05'),
              ('Premium', 'Plus and Premium', '/profile/pr-06'),
              ('Wallet', 'Credits, boosts', '/profile/pr-10'),
              ('Signals', '5 of 7 this month', ''),
              ('Photo insights', 'Which photo works best', '/profile/pr-12'),
              ('Safety Centre', 'Tools and reports', '/safety/sf-01'),
              ('Settings', '', '/settings/st-01'),
            ])
              DesignRow(
                title: title,
                subtitle: detail,
                onTap: () {
                  if (route.isNotEmpty) {
                    context.push(route);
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
