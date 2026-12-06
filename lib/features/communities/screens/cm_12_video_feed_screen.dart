import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../community_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Cm12VideoFeedScreen extends ConsumerWidget {
  const Cm12VideoFeedScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => CommunityPage(
    title: "Video feed",
    body: ScreenColumn(
      children: [
        ProfilePhoto(
          profile: ref
              .watch(mockRepositoryProvider)
              .discoverProfile('person-3'),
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
              padding: EdgeInsets.fromLTRB(16, 16, 16, 11),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    'Aisha',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                  Text(
                    'Sunrise at Brighton beach boxes · 0:24',
                    style: TextStyle(fontSize: 13, letterSpacing: 0),
                  ),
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
