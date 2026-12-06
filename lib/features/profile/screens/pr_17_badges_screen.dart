import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr17BadgesScreen extends ConsumerWidget {
  const Pr17BadgesScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(profileBadgeProvider);
    final student = ref.watch(profileStudentProvider);
    return ProfilePage(
      title: 'Badges',
      body: ScreenColumn(
        children: [
          const DesignHeading('Badges'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final badge in [
                'Verified',
                'Signals',
                'Student',
                'Coaching week 4',
              ])
                ChatToggle(
                  badge,
                  value: enabled.contains(badge),
                  onChanged: (active) {
                    if (badge == 'Student' && !student && active) {
                      context.push('/profile/pr-19');
                      return;
                    }
                    ref
                        .read(profileBadgeProvider.notifier)
                        .update(
                          (badges) => active
                              ? {...badges, badge}
                              : ({...badges}..remove(badge)),
                        );
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Ask me about hint',
        onPressed: () async {
          final current = ref.read(profileTextProvider)['Ask me about'] ?? '';
          final hint = await editDesignText(
            context,
            title: 'Ask me about',
            initialValue: current,
          );
          if (context.mounted && hint != null)
            ref
                .read(profileTextProvider.notifier)
                .update((values) => {...values, 'Ask me about': hint});
        },
      ),
    );
  }
}
