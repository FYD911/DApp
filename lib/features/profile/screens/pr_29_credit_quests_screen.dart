import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../profile_session.dart';

class Pr29CreditQuestsScreen extends ConsumerWidget {
  const Pr29CreditQuestsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final story = ref.watch(profileStoryQuestProvider);
    return ProfilePage(
      title: 'Credit quests',
      body: ScreenColumn(
        children: [
          const DesignHeading('Credit quests'),
          ScreenColumn(
            gap: 10,
            children: [
              DesignRow(
                title: 'Add a voice story',
                subtitle: '+20 credits',
                trailing: story ? const DesignCopy('Done', size: 13) : null,
                onTap: story ? null : () => context.push('/profile/pr-22'),
              ),
              const DesignRow(
                title: 'Finish your basics',
                subtitle: '+15 credits',
                trailing: DesignCopy('Done', size: 13),
              ),
              DesignRow(
                title: 'Verify your ID',
                subtitle: '+30 credits',
                onTap: () => context.push('/profile/pr-05'),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton('Done', onPressed: () => context.go(profileHome)),
    );
  }
}
