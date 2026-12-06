import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';

class Cm04StoriesScreen extends ConsumerStatefulWidget {
  const Cm04StoriesScreen({super.key});

  @override
  ConsumerState<Cm04StoriesScreen> createState() => _Cm04StoriesScreenState();
}

class _Cm04StoriesScreenState extends ConsumerState<Cm04StoriesScreen> {
  static const _stories = ['person-4', 'person-2', 'person-6', 'person-3'];
  int _index = 2;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return DiscoverPage(
      title: 'Stories viewer',
      body: GestureDetector(
        onTapUp: (details) {
          final width = context.size?.width ?? 390;
          final next = _index + (details.localPosition.dx < width / 2 ? -1 : 1);
          setState(() => _index = next.clamp(0, _stories.length - 1));
        },
        child: Stack(
          children: [
            ProfilePhoto(
              profile: repo.discoverProfile(_stories[_index]),
              height: 600,
              portraitOpacity: .55,
              background: const LinearGradient(
                begin: Alignment(-.47, -1),
                end: Alignment(.47, 1),
                colors: [
                  AppColors.deepPurple,
                  AppColors.surfaceStrong,
                  AppColors.rich,
                ],
                stops: [0, .48, 1],
              ),
            ),
            Positioned(
              top: 12,
              left: 12,
              right: 12,
              child: Row(
                spacing: 4,
                children: [
                  for (var index = 0; index < _stories.length; index++)
                    Expanded(
                      child: Container(
                        height: 3,
                        decoration: BoxDecoration(
                          color: index < _index
                              ? AppColors.surface
                              : Colors.white.withValues(
                                  alpha: index == _index ? .4 : .2,
                                ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      footer: AppButton(
        'Poll results',
        onPressed: () => showModalBottomSheet<void>(
          context: context,
          showDragHandle: true,
          builder: (_) => const SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 14,
                children: [
                  DesignHeading('Poll results', size: 24),
                  DesignProgress('Saturday', '75%', .75),
                  DesignProgress('Sunday', '25%', .25),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
