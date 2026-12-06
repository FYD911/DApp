import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr04PersonalityScreen extends StatelessWidget {
  const Pr04PersonalityScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Personality and deep test",
    body: ScreenColumn(
      children: [
        const DesignPanel(
          strong: true,
          child: ScreenColumn(
            gap: 10,
            children: [
              Text(
                'The Steady Heart',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.15,
                  color: designPink,
                  letterSpacing: 0,
                ),
              ),
              ScreenColumn(
                gap: 8,
                children: [
                  DesignProgress(
                    'Agreeable',
                    '',
                    .82,
                    labelHeight: 1.1,
                    headerGap: 5,
                  ),
                  DesignProgress(
                    'Open',
                    '',
                    .64,
                    labelHeight: 1.1,
                    headerGap: 5,
                  ),
                  DesignProgress(
                    'Steady',
                    '',
                    .70,
                    labelHeight: 1.1,
                    headerGap: 5,
                  ),
                ],
              ),
            ],
          ),
        ),
        DesignRow(
          title: 'Take the deep test',
          subtitle: '60 questions, 15 minutes',
          onTap: () => context.push('/profile/pr-09'),
        ),
      ],
    ),
    footer: AppButton(
      "My answers",
      onPressed: () => context.push('/profile/pr-09'),
    ),
  );
}
