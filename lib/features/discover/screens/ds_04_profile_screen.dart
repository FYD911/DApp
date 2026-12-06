import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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

    void showCompatibility() => context.push(
      Uri(
        path: '/discover/ds-07',
        queryParameters: {'profile': profile.person.id},
      ).toString(),
    );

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
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 106),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  DesignCopy(
                    profile.sunday == null
                        ? 'About $name'
                        : 'My perfect Sunday',
                    size: 14,
                    height: 1.25,
                    weight: FontWeight.w600,
                  ),
                  if (profile.sunday != null &&
                      MediaQuery.textScalerOf(context).scale(17) <= 17)
                    FittedBox(
                      alignment: Alignment.centerLeft,
                      fit: BoxFit.scaleDown,
                      child: Text(
                        profile.sunday!,
                        maxLines: 1,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 17,
                          height: 1.25,
                          letterSpacing: 0,
                        ),
                      ),
                    )
                  else
                    Text(
                      profile.sunday ?? profile.person.bio,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 17,
                        height: 1.25,
                        letterSpacing: 0,
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      tooltip: liked ? 'Profile liked' : 'Like this prompt',
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.surfaceStrong,
                        foregroundColor: AppColors.hot,
                        disabledForegroundColor: AppColors.hot,
                        disabledBackgroundColor: AppColors.surfaceStrong,
                        fixedSize: const Size(44, 44),
                      ),
                      onPressed: liked
                          ? null
                          : () async {
                              final result = await openDesignSheet(context, 2);
                              if (!context.mounted || result?.confirmed != true)
                                return;
                              ref
                                  .read(discoverProvider.notifier)
                                  .likeWithNote(
                                    profile.person.id,
                                    result!.note.trim(),
                                  );
                              showDiscoverMessage(context, 'Liked $name');
                              await openDesignSheet(context, 43);
                            },
                      icon: const Icon(Icons.favorite_border_rounded),
                    ),
                  ),
                ],
              ),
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
            minHeight: 52,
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
