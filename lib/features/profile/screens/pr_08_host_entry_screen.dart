import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';

class Pr08HostEntryScreen extends StatelessWidget {
  const Pr08HostEntryScreen({super.key});
  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Host dashboard entry",
    body: ScreenColumn(
      children: [
        const ChatHero(
          icon: 'communities',
          title: 'Host on Dating to Marry',
          subtitle: 'Run groups and events. Hosts need ID.',
        ),
        ScreenColumn(
          gap: 8,
          children: [
            DesignRow(
              title: 'Apply to host',
              subtitle: '',
              onTap: () => context.push('/communities/cm-08'),
            ),
            DesignRow(
              title: 'Go to host dashboard',
              subtitle: 'If approved',
              onTap: () => context.push('/host/ht-01'),
            ),
          ],
        ),
      ],
    ),
    footer: AppButton(
      'Host dashboard',
      onPressed: () => context.push('/host/ht-01'),
    ),
  );
}
