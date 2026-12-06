import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../settings_widgets.dart';
import '../../plans/plan_widgets.dart';

class St11DataExportScreen extends StatelessWidget {
  const St11DataExportScreen({super.key});
  @override
  Widget build(BuildContext context) => SettingsPage(
    title: "Export and deletion status",
    body: ScreenColumn(
      children: [
        const DesignHeading('Your data'),
        const PlanTimeline(
          steps: [
            ('Export requested', '1 Dec'),
            ('Preparing', 'Up to 48 hours'),
            ('Email with link', ''),
          ],
          completed: 1,
          stepPadding: 6,
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
  );
}
