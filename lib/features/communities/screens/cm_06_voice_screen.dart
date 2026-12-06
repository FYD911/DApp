import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/community_data.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';

class Cm06VoiceScreen extends StatefulWidget {
  const Cm06VoiceScreen({super.key});

  @override
  State<Cm06VoiceScreen> createState() => _Cm06VoiceScreenState();
}

class _Cm06VoiceScreenState extends State<Cm06VoiceScreen> {
  bool _raised = false;

  @override
  Widget build(BuildContext context) => DiscoverPage(
    title: 'Voice room',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('Voice room: First dates'),
        const DesignCopy('Speakers'),
        Wrap(
          spacing: 14,
          runSpacing: 8,
          children: [
            for (final person in communitySpeakers)
              Semantics(
                label: person,
                child: ChatInitial(person, size: 60, fontSize: 24),
              ),
          ],
        ),
        const DesignCopy('Listening · 38'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final person in communityListeners)
              Semantics(
                label: person,
                child: ChatInitial(person, size: 40, fontSize: 15),
              ),
          ],
        ),
        DesignRow(
          title: _raised ? 'Lower hand' : 'Raise hand',
          subtitle: _raised ? 'Waiting for a speaker slot' : '',
          icon: 'voice-microphone',
          onTap: () => setState(() => _raised = !_raised),
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go(discoverHome)),
  );
}
