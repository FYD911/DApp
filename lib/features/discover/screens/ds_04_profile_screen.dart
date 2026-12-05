import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_session.dart';
import '../discover_widgets.dart';

class Ds04ProfileScreen extends ConsumerWidget {
  const Ds04ProfileScreen({this.profileId, super.key});
  final String? profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiles = ref.watch(mockRepositoryProvider).discoverProfiles;
    final profile =
        profiles.where((item) => item.person.id == profileId).firstOrNull ??
        profiles.first;
    final name = profile.person.name;
    final liked = ref.watch(discoverProvider).liked.contains(profile.person.id);

    void showCompatibility() {
      final values = (profile.match + 5).clamp(0, 100);
      final lifestyle = profile.match - 3;
      showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (context) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 16,
              children: [
                const DesignHeading('Compatibility map', size: 24),
                DesignProgress('Values', '$values%', values / 100),
                DesignProgress('Lifestyle', '$lifestyle%', lifestyle / 100),
                DesignCopy(profile.matchReason ?? profile.person.bio),
              ],
            ),
          ),
        ),
      );
    }

    return DiscoverPage(
      title: 'Profile',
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
                    DesignCopy(
                      '${profile.suburb ?? profile.person.city} · ${profile.distance} km away${profile.signals ? ' · Verified' : ''}',
                      size: 13,
                    ),
                  ],
                ),
              ),
            ),
          ),
          DesignPanel(
            child: Row(
              spacing: 10,
              children: [
                Expanded(
                  child: Column(
                    spacing: 6,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.sunday == null
                            ? 'About $name'
                            : 'My perfect Sunday',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0,
                        ),
                      ),
                      DesignCopy(profile.sunday ?? profile.person.bio),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: liked ? 'Profile liked' : 'Like this prompt',
                  onPressed: liked
                      ? null
                      : () {
                          ref
                              .read(discoverProvider.notifier)
                              .like(profile.person.id);
                          showDiscoverMessage(context, 'Liked $name');
                        },
                  icon: Icon(
                    liked
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: AppColors.hot,
                  ),
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DesignPill(profile.intent),
              for (final tag in profile.tags) DesignPill(tag),
            ],
          ),
          DesignRow(
            title: 'Why you match',
            subtitle:
                'Values ${(profile.match + 5).clamp(0, 100)}% · Lifestyle ${profile.match - 3}%',
            onTap: showCompatibility,
          ),
        ],
      ),
      footer: Column(
        spacing: 8,
        children: [
          AppButton('Compatibility map', onPressed: showCompatibility),
          AppButton(
            'Recommend to a friend',
            primary: false,
            outlined: true,
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(
                  text: 'Meet $name on Dating to Marry. ${profile.person.bio}',
                ),
              );
              if (context.mounted)
                showDiscoverMessage(context, 'Recommendation copied');
            },
          ),
        ],
      ),
    );
  }
}
