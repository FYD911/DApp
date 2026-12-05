import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds06EmptyPoolScreen extends ConsumerWidget {
  const Ds06EmptyPoolScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(discoverProvider);
    final session = ref.read(discoverProvider.notifier);
    final city = ref.watch(onboardingProvider)['city'] ?? 'Melbourne';
    final next = DiscoverFilter.distance.options
        .where((option) => int.parse(option.split(' ')[1]) > state.distance)
        .firstOrNull;

    void secondLook() {
      session.secondLook();
      context.go('/discover/ds-03');
    }

    return DiscoverPage(
      title: 'Empty pool',
      hasHeroIcon: true,
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignStatusHero(
            icon: 'discover-empty',
            title: "You've seen everyone for now",
            detail: 'New people join every day in $city.',
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                icon: 'discover-distance',
                title: 'Widen my distance',
                subtitle: next == null
                    ? 'Review your distance filter'
                    : 'From ${state.distance} km to ${next.split(' ')[1]} km',
                onTap: next == null
                    ? () => context.push('/discover/ds-05')
                    : () {
                        session.setFilter(
                          DiscoverFilter.distance,
                          next,
                          state.strict.contains(DiscoverFilter.distance),
                        );
                        context.go('/discover/ds-03');
                      },
              ),
              DesignRow(
                icon: 'discover-second-look',
                title: 'Second look',
                subtitle: 'People you passed who may suit you',
                onTap: secondLook,
              ),
              DesignRow(
                icon: 'discover-invite',
                title: 'Invite a friend',
                subtitle: 'Grow the pool',
                onTap: () async {
                  final code = ref.read(mockRepositoryProvider).invite;
                  await Clipboard.setData(
                    ClipboardData(
                      text:
                          'Join me on Dating to Marry with invite code $code.',
                    ),
                  );
                  if (context.mounted)
                    showDiscoverMessage(context, 'Invite copied');
                },
              ),
            ],
          ),
        ],
      ),
      footer: AppButton('Second look', onPressed: secondLook),
    );
  }
}
