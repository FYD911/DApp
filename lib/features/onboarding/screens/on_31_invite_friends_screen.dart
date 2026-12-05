import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';

class On31InviteFriendsScreen extends StatelessWidget {
  const On31InviteFriendsScreen({super.key});

  static const _link = 'https://dtm.app/f/zara-29';
  static const _message =
      'Could you share feedback on my Dating to Marry draft? $_link';

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: _link));
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Invite link copied.')));
  }

  Future<void> _share(BuildContext context, Uri destination) async {
    try {
      if (await launchUrl(destination, mode: LaunchMode.externalApplication))
        return;
    } on PlatformException {
      // Some devices have no app registered for this share destination.
    }
    if (context.mounted) await _copy(context);
  }

  @override
  Widget build(BuildContext context) => OnboardingScaffold(
    bodyTopPadding: 12,
    title: 'Invite friends',
    footerBottom: 16,
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Invite friends for honest feedback'),
        const DesignCopy(
          'Optional. Up to 3 friends can see your draft and suggest changes.',
        ),
        Column(
          spacing: 8,
          children: [
            DesignRow(
              title: 'Copy invite link',
              subtitle: 'dtm.app/f/zara-29',
              onTap: () => _copy(context),
              trailing: const SizedBox.shrink(),
            ),
            DesignRow(
              title: 'Share via WhatsApp',
              subtitle: '',
              onTap: () =>
                  _share(context, Uri.https('wa.me', '/', {'text': _message})),
            ),
            DesignRow(
              title: 'Share via Messages',
              subtitle: '',
              onTap: () => _share(
                context,
                Uri(
                  scheme: 'sms',
                  query: 'body=${Uri.encodeComponent(_message)}',
                ),
              ),
            ),
          ],
        ),
        const DesignCopy('Friends never see your matches or chats.', size: 13),
      ],
    ),
    footer: AppButton(
      'Preview and publish',
      onPressed: () => context.push('/onboarding/on-15'),
    ),
  );
}
