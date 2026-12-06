import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';

class Pr05VerificationScreen extends StatelessWidget {
  const Pr05VerificationScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Verification",
    body: ScreenColumn(
      children: [
        const DesignHeading('Verification'),
        ScreenColumn(
          gap: 8,
          children: [
            DesignRow(
              title: 'Liveness selfie',
              subtitle: 'Done 1 Dec',
              icon: 'plan-check',
              trailing: const SizedBox.shrink(),
              onTap: () => showChatNotice(
                context,
                'Liveness selfie',
                'Demo verification complete on 1 Dec.',
              ),
            ),
            DesignRow(
              title: 'Photo ID',
              subtitle: 'Optional · needed to host',
              icon: 'recovery-phone',
              onTap: () => context.push('/profile/pr-08'),
            ),
            DesignRow(
              title: 'Re-check',
              subtitle: 'Needed after big photo changes',
              icon: 'selfie-retry',
              onTap: () => showChatNotice(
                context,
                'Re-check',
                'The demo profile is already verified.',
              ),
            ),
          ],
        ),
        const DesignNotice(
          'rules-safe',
          'Ask a match to verify? You can send a request in chat.',
        ),
      ],
    ),
    footer: AppButton(
      "Student verification",
      onPressed: () => context.push('/profile/pr-19'),
    ),
  );
}
