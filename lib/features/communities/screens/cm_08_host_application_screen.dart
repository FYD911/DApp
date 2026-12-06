import 'package:flutter/material.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../community_widgets.dart';

class Cm08HostApplicationScreen extends StatefulWidget {
  const Cm08HostApplicationScreen({super.key});
  @override
  State<Cm08HostApplicationScreen> createState() =>
      _Cm08HostApplicationScreenState();
}

class _Cm08HostApplicationScreenState extends State<Cm08HostApplicationScreen> {
  final _event = TextEditingController();
  final _experience = TextEditingController();

  @override
  void dispose() {
    _event.dispose();
    _experience.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Host application",
    body: ScreenColumn(
      children: [
        const DesignHeading('Apply to host'),
        DesignField(
          label: 'What will you host?',
          hint: 'Monthly hikes',
          controller: _event,
        ),
        DesignField(
          label: 'Experience',
          hint: '3 years running a run club',
          controller: _experience,
        ),
        const DesignNotice('device-check', 'Hosts need ID verification.'),
      ],
    ),
    footer: AppButton(
      'Host dashboard entry',
      onPressed: () {
        final event = _event.text.trim();
        final experience = _experience.text.trim();
        if (event.isEmpty || experience.isEmpty) {
          showChatNotice(
            context,
            'Apply to host',
            'Enter what you will host and your experience.',
          );
          return;
        }
        showChatNotice(
          context,
          'Host dashboard entry',
          'Your local application for $event is ready for ID verification.',
        );
      },
    ),
  );
}
