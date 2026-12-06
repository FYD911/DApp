import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';

class Pr14BasicsScreen extends StatelessWidget {
  const Pr14BasicsScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Basics and lifestyle editor",
    body: ScreenColumn(
      children: [
        const DesignHeading('Basics'),
        ScreenColumn(
          gap: 10,
          children: [
            for (final (label, value, visibility) in const [
              ('Height', '168 cm', 'Public'),
              ('Work', 'Product designer', 'Matches only'),
              ('Education', 'Monash', 'Public'),
              ('Languages', 'English, Urdu', 'Public'),
              ('Smoking', 'Never', 'Public'),
            ])
              ProfileEditableRow(
                label,
                value,
                defaultVisibility: visibility,
                visibilityOptions: ['Public', 'Matches only', 'Private'],
              ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      "Music and integrations",
      onPressed: () => context.push('/profile/pr-15'),
    ),
  );
}
