import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds08SlowModeScreen extends ConsumerWidget {
  const Ds08SlowModeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final enabled = ref.watch(discoverProvider).slowMode;
    return DiscoverPage(
      title: 'Slow Mode',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          DesignNotice(
            'slow-mode',
            enabled
                ? 'Slow Mode is on: 3 people a day, 1 like.'
                : 'Slow Mode is off.',
          ),
          if (enabled) ...[
            Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final id in repo.slowModeIds)
                  Builder(
                    builder: (context) {
                      final profile = repo.discoverProfile(id);
                      return Semantics(
                        button: true,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => openDiscoverProfile(context, profile),
                          child: ProfilePhoto(
                            profile: profile,
                            height: 220,
                            radius: 20,
                            overlay: Align(
                              alignment: Alignment.bottomLeft,
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Text(
                                  profile.nameAndAge,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
            const DesignCopy('Next batch tomorrow at 9 am.', size: 13),
          ],
        ],
      ),
      footer: AppButton(
        'Discovery settings',
        onPressed: () => context.push('/discover/ds-05?slow=1'),
      ),
    );
  }
}
