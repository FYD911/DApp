import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter/services.dart';

class Pr16SharingScreen extends StatefulWidget {
  const Pr16SharingScreen({super.key});
  @override
  State<Pr16SharingScreen> createState() => _Pr16SharingScreenState();
}

class _Pr16SharingScreenState extends State<Pr16SharingScreen> {
  bool _recommend = true;
  static const _link = 'dtm.app/@zara';
  Future<void> _copy() async {
    await Clipboard.setData(const ClipboardData(text: 'https://$_link'));
    if (mounted)
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile link copied.')));
  }

  @override
  Widget build(BuildContext context) => ProfilePage(
    stackedFooter: true,
    title: "Profile link and sharing",
    body: ScreenColumn(
      children: [
        const DesignHeading('Your profile link'),
        const Center(
          child: CustomPaint(
            painter: DesignDashedBorder(),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 14, horizontal: 22),
              child: Text(
                _link,
                style: TextStyle(
                  color: designPink,
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                  letterSpacing: 3,
                  height: 1.3,
                ),
              ),
            ),
          ),
        ),
        ScreenColumn(
          gap: 8,
          children: [
            DesignRow(title: 'Copy link', subtitle: '', onTap: _copy),
            DesignRow(
              title: 'Share with a friend',
              subtitle: '',
              onTap: () => showDialog<void>(
                context: context,
                builder: (dialog) => AlertDialog(
                  title: const Text('Share with a friend'),
                  content: const SelectableText('https://$_link'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialog),
                      child: const Text('Done'),
                    ),
                    TextButton(
                      onPressed: _copy,
                      child: const Text('Copy link'),
                    ),
                  ],
                ),
              ),
            ),
            ChatToggle(
              'Let others recommend my profile',
              value: _recommend,
              onChanged: (value) => setState(() => _recommend = value),
            ),
          ],
        ),
      ],
    ),
    footer: ScreenColumn(
      gap: 8,
      children: [
        AppButton(
          "Friend's Take",
          onPressed: () => showChatNotice(
            context,
            "Friend's Take",
            _recommend
                ? 'Recommendations are enabled for your demo profile.'
                : 'Recommendations are turned off.',
          ),
        ),
        AppButton(
          'Show: Shared profile not available',
          minHeight: 52,
          primary: false,
          outlined: true,
          onPressed: () => showChatNotice(
            context,
            'Shared profile not available',
            'This is a local preview of the unavailable profile state.',
          ),
        ),
      ],
    ),
  );
}
