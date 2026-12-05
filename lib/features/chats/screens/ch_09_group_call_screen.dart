import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';

class Ch09GroupCallScreen extends StatelessWidget {
  const Ch09GroupCallScreen({super.key});

  @override
  Widget build(BuildContext context) => DiscoverPage(
    title: 'Group call',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Hiking crew call'),
        Column(
          spacing: 8,
          children: [
            for (final pair in const [
              ['Liam', 'Noah'],
              ['Omar', 'Ethan'],
            ])
              Row(
                spacing: 8,
                children: [
                  for (final person in pair)
                    Expanded(
                      child: Container(
                        height: 150,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceStrong,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Semantics(
                          label: person,
                          child: ChatInitial(person, size: 64, fontSize: 25),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
        const DesignCopy('4 of 8 joined · 12:40', size: 13),
      ],
    ),
    footerColor: AppColors.surface,
    footer: AppButton('Done', onPressed: () => context.go(MainTab.chats.path)),
  );
}
