import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../community_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../../data/models/discover_models.dart';

DiscoverProfile demoProfileForVideo(BuildContext context) =>
    ProviderScope.containerOf(
      context,
    ).read(mockRepositoryProvider).discoverProfile('person-3');

class Cm12VideoFeedScreen extends StatelessWidget {
  const Cm12VideoFeedScreen({super.key});
  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Video feed",
    body: ScreenColumn(
      children: [
        ProfilePhoto(
          profile: demoProfileForVideo(context),
          height: 620,
          portraitOpacity: .55,
          background: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.maroon, AppColors.rich, AppColors.purple],
            stops: [0, .52, 1],
          ),
          overlay: const Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: ScreenColumn(
                gap: 4,
                children: [
                  Text(
                    'Aisha',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                  DesignCopy('Sunrise at Brighton beach boxes · 0:24'),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
    footer: AppButton(
      "Custom feed builder",
      onPressed: () => context.push('/communities/cm-13'),
    ),
  );
}
