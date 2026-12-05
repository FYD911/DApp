import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../likes_session.dart';
import '../likes_widgets.dart';

class Lk06FreeRevealScreen extends ConsumerStatefulWidget {
  const Lk06FreeRevealScreen({super.key});
  @override
  ConsumerState<Lk06FreeRevealScreen> createState() =>
      _Lk06FreeRevealScreenState();
}

class _Lk06FreeRevealScreenState extends ConsumerState<Lk06FreeRevealScreen> {
  late final DateTime _deadline = ref.read(likeRevealDeadlineProvider);
  Timer? _timer;
  int get _seconds =>
      (_deadline.difference(DateTime.now()).inMilliseconds / 1000).ceil().clamp(
        0,
        299,
      );

  @override
  void initState() {
    super.initState();
    if (_seconds > 0) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {});
        if (_seconds == 0) timer.cancel();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final seconds = _seconds;
    final countdown =
        '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
    return DiscoverPage(
      title: 'Free likes reveal',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Free reveal'),
          const DesignCopy('See who liked you for a short time each day.'),
          if (seconds > 0)
            LikeGrid(
              children: [
                for (final id in repo.likeReveal)
                  LikePhotoTile(
                    repo.discoverProfile(id),
                    onTap: () => openLikeDetail(context, id),
                  ),
              ],
            ),
          Column(
            spacing: 5,
            children: [
              Text(
                countdown,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 40,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  fontVariations: [FontVariation('wght', 800)],
                  letterSpacing: 0,
                  color: AppColors.hot,
                ),
              ),
              const DesignCopy(
                'Next free reveal in 24 hours',
                size: 13,
                align: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Secret Admirer',
        onPressed: () => context.push('/likes/lk-07'),
      ),
    );
  }
}
