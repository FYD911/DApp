import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';

class Lk02DetailScreen extends ConsumerWidget {
  const Lk02DetailScreen({this.profileId, super.key});
  final String? profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    final profile = repo.discoverProfile(profileId);
    final name = profile.person.name;
    return DiscoverPage(
      title: 'Like detail',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProfilePhoto(
            profile: profile,
            height: 360,
            overlay: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DesignHeading(profile.nameAndAge),
                    DesignCopy(profile.suburb ?? profile.person.city, size: 13),
                  ],
                ),
              ),
            ),
          ),
          DesignPanel(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DesignCopy(
                  '$name liked your prompt',
                  size: 13,
                  weight: FontWeight.w700,
                ),
                if (profile.person.id == 'person-0')
                  Text(
                    '"${repo.likeNote}"',
                    style: const TextStyle(fontSize: 16, letterSpacing: 0),
                  ),
              ],
            ),
          ),
          DesignRow(
            title: 'Report this like',
            subtitle: '',
            onTap: () async {
              final report = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Report this like?'),
                  content: const Text('Move this like to your hidden list.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Report and hide'),
                    ),
                  ],
                ),
              );
              if (!context.mounted || report != true) return;
              ref
                  .read(hiddenLikesProvider.notifier)
                  .update(
                    (items) => Map.unmodifiable({
                      ...items,
                      profile.person.id: 'Hidden: reported',
                    }),
                  );
              showDiscoverMessage(context, 'Like hidden');
            },
          ),
        ],
      ),
      footer: AppButton(
        'Hidden likes',
        onPressed: () => context.push('/likes/lk-09'),
      ),
    );
  }
}
