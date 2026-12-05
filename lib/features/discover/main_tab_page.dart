import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/design_widgets.dart';
import '../../data/repositories/mock_repository.dart';
import 'discover_session.dart';
import 'discover_extras_state.dart';
import 'discover_widgets.dart';

class MainTabPage extends ConsumerWidget {
  const MainTabPage(this.tab, {super.key});
  final MainTab tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final onboarding = ref.watch(onboardingProvider);
    final liked = ref.watch(discoverProvider).liked;
    final maybe = ref.watch(maybeListProvider);
    final instant = ref.watch(instantMatchProvider);
    final profiles = {
      for (final profile in repo.discoverProfiles) profile.person.id: profile,
    };

    void showDetails(String title, List<Widget> details) {
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: [
              DesignHeading(title, size: 24),
              const SizedBox(height: 12),
              ...details,
            ],
          ),
        ),
      );
    }

    return DiscoverPage(
      title: tab.label,
      topLevel: true,
      body: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: switch (tab) {
          MainTab.likes => [
            if (maybe.isNotEmpty) ...[
              const DesignHeading('Maybe list', size: 24),
              for (final id in maybe)
                if (profiles[id] case final profile?)
                  DesignRow(
                    title: profile.nameAndAge,
                    subtitle: profile.location,
                    onTap: () => openDiscoverProfile(context, profile),
                  ),
            ],
            const DesignHeading('Likes you'),
            for (final id in repo.likes)
              if (profiles[id] case final profile?)
                DesignRow(
                  title: profile.nameAndAge,
                  subtitle: profile.location,
                  onTap: () => openDiscoverProfile(context, profile),
                ),
            if (liked.isNotEmpty) ...[
              const SizedBox(height: 8),
              const DesignHeading('Liked by you', size: 24),
              for (final id in liked)
                if (profiles[id] case final profile?)
                  DesignRow(
                    title: profile.nameAndAge,
                    subtitle: profile.location,
                    onTap: () => openDiscoverProfile(context, profile),
                  ),
            ],
          ],
          MainTab.chats => [
            if (instant != null)
              DesignRow(
                title: 'Aisha',
                subtitle: 'Instant Match · ${instant.zone}',
                onTap: () => showDetails('Aisha', const [
                  DesignCopy('You matched through Instant Match.'),
                ]),
              ),
            for (final chat in repo.chats)
              if (profiles[chat.profileId] case final profile?)
                DesignRow(
                  title: profile.person.name,
                  subtitle: chat.messages.lastOrNull?.text ?? '',
                  onTap: () => showDetails(profile.person.name, [
                    for (final message in chat.messages)
                      ListTile(
                        title: Text(message.text),
                        subtitle: Text(
                          message.fromCurrentUser ? 'You' : profile.person.name,
                        ),
                      ),
                  ]),
                ),
          ],
          MainTab.coaching => [
            DesignRow(
              title: 'Week ${repo.coachingWeek} of coaching',
              subtitle: 'Your practice for this week',
              onTap: () => showDetails('Week ${repo.coachingWeek}', const [
                DesignCopy(
                  'Practice starting a conversation with an open-ended question.',
                ),
              ]),
            ),
          ],
          MainTab.plans => [
            for (final plan in repo.plans)
              DesignRow(
                title: plan.title,
                subtitle: plan.place,
                onTap: () => showDetails(plan.title, [
                  DesignCopy(plan.place),
                  DesignCopy(
                    MaterialLocalizations.of(
                      context,
                    ).formatFullDate(plan.startsAt),
                  ),
                ]),
              ),
            DesignRow(
              title: 'Pair or group introductions',
              subtitle: 'Double Date',
              onTap: () => context.push('/discover/ds-10'),
            ),
          ],
          MainTab.profile => [
            const DesignHeading('Your profile'),
            for (final (title, path) in [
              ('Profile views', '/discover/ds-27'),
              ('Passing Thoughts', '/discover/ds-24'),
              ('Recently passed', '/discover/ds-21'),
              ('Explore more matches', '/discover/ds-20'),
            ])
              DesignRow(
                title: title,
                subtitle: '',
                onTap: () => context.push(path),
              ),
            DesignRow(
              title: 'Boost status and results',
              subtitle: '',
              onTap: () => context.push('/discover/ds-15'),
            ),
            DesignRow(
              title: 'Your Type and feedback',
              subtitle: '',
              onTap: () => context.push('/discover/ds-16'),
            ),
            DesignRow(
              title: 'Crossed paths',
              subtitle: '',
              onTap: () => context.push('/discover/ds-18'),
            ),
            if (onboarding['bio'] case final bio?)
              DesignPanel(child: DesignCopy(bio)),
            if (onboarding['city'] case final city?)
              DesignRow(title: 'City', subtitle: city),
            if (onboarding['goal'] case final goal?)
              DesignRow(title: 'Looking for', subtitle: goal),
            if (onboarding['city'] == null &&
                onboarding['bio'] == null &&
                onboarding['goal'] == null)
              const DesignCopy('Your onboarding details will appear here.'),
          ],
          MainTab.discover => const [],
        },
      ),
    );
  }
}
