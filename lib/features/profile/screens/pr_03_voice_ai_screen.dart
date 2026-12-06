import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr03VoiceAiScreen extends ConsumerStatefulWidget {
  const Pr03VoiceAiScreen({super.key});
  @override
  ConsumerState<Pr03VoiceAiScreen> createState() => _Pr03VoiceAiScreenState();
}

class _Pr03VoiceAiScreenState extends ConsumerState<Pr03VoiceAiScreen> {
  bool _playing = false;
  @override
  Widget build(BuildContext context) {
    final hasVoice = ref.watch(profileVoiceProvider);
    return ProfilePage(
      title: 'Voice intro and AI rebuild',
      body: ScreenColumn(
        children: [
          const DesignHeading('Voice and AI'),
          if (hasVoice)
            DesignPanel(
              child: Row(
                spacing: 12,
                children: [
                  IconButton(
                    tooltip: _playing
                        ? 'Pause demo preview'
                        : 'Play demo preview',
                    icon: Icon(
                      _playing
                          ? Icons.pause_circle_outline
                          : Icons.play_circle_outline,
                      color: AppColors.hot,
                    ),
                    onPressed: () => setState(() => _playing = !_playing),
                  ),
                  const Expanded(
                    child: ScreenColumn(
                      gap: 2,
                      children: [
                        Text('My voice intro'),
                        DesignCopy('0:28', size: 13),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ScreenColumn(
            gap: 8,
            children: [
              DesignRow(
                title: hasVoice ? 'Record again' : 'Record voice intro',
                subtitle: '',
                icon: 'voice-microphone',
                onTap: () async {
                  if (await confirmChatAction(
                        context,
                        'Voice intro',
                        'Use the sample voice intro for this demo?',
                        'Use sample',
                      ) &&
                      mounted) {
                    ref.read(profileVoiceProvider.notifier).state = true;
                    setState(() => _playing = false);
                  }
                },
              ),
              DesignRow(
                title: 'Redo the AI interview',
                subtitle: 'Rewrites your profile draft',
                onTap: () async {
                  const key = 'Dating:About me';
                  final draft = await editDesignText(
                    context,
                    title: 'Redo the AI interview',
                    initialValue:
                        ref.read(profileTextProvider)[key] ??
                        'Weekend market regular…',
                  );
                  if (mounted && draft != null) {
                    ref
                        .read(profileTextProvider.notifier)
                        .update((values) => {...values, key: draft});
                  }
                },
              ),
              if (hasVoice)
                DesignRow(
                  title: 'Delete voice intro',
                  subtitle: '',
                  onTap: () async {
                    if (await confirmChatAction(
                          context,
                          'Delete voice intro?',
                          'Remove the voice intro from this demo profile?',
                          'Delete',
                        ) &&
                        mounted) {
                      ref.read(profileVoiceProvider.notifier).state = false;
                      setState(() => _playing = false);
                    }
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(profileHome)),
    );
  }
}
