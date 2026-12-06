import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr28PersonalityExplorerScreen extends StatefulWidget {
  const Pr28PersonalityExplorerScreen({super.key});
  @override
  State<Pr28PersonalityExplorerScreen> createState() =>
      _Pr28PersonalityExplorerScreenState();
}

class _Pr28PersonalityExplorerScreenState
    extends State<Pr28PersonalityExplorerScreen> {
  String _category = '16 types';

  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Personality explorer",
    body: ScreenColumn(
      children: [
        const DesignHeading('Personality explorer'),
        ProfilePicker(
          const ['16 types', 'Enneagram', 'Zodiac'],
          selected: _category,
          onSelect: (value) => setState(() => _category = value),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => context.push('/profile/pr-04'),
          child: DesignPanel(
            strong: true,
            child: ScreenColumn(
              gap: 8,
              children: [
                DesignHeading(switch (_category) {
                  'Enneagram' => 'Type 9 · The Peacemaker',
                  'Zodiac' => 'Pisces',
                  _ => 'The Steady Heart',
                }, size: 22),
                const DesignCopy('Clicks with The Adventurer and The Planner.'),
              ],
            ),
          ),
        ),
        const DesignCopy(
          'Labels are just for fun. They never change your match score.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/profile/pr-01')),
  );
}
