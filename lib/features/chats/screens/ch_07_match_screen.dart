import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';
import '../chat_session.dart';

class Ch07MatchScreen extends ConsumerWidget {
  const Ch07MatchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(mockRepositoryProvider);
    return ChatPage(
      footerLift: 5,
      title: '',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Center(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = math.min(
                    140.0,
                    (constraints.maxWidth - 12) / 2,
                  );
                  return SizedBox(
                    width: width * 2 - 18,
                    height: 170,
                    child: Stack(
                      children: [
                        for (final (index, id) in [
                          'person-2',
                          'person-0',
                        ].indexed)
                          Positioned(
                            left: index == 0 ? 0 : width - 18,
                            width: width,
                            child: Transform.rotate(
                              angle: (index == 0 ? -8 : 8) * math.pi / 180,
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x40e0314b),
                                      blurRadius: 30,
                                      offset: Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: ProfilePhoto(
                                  profile: repo.discoverProfile(id),
                                  height: 162,
                                  radius: 20,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const Text(
            "It's a match",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 34,
              color: AppColors.hot,
              fontWeight: FontWeight.w800,
              fontVariations: [FontVariation('wght', 800)],
              letterSpacing: 0,
            ),
          ),
          const DesignCopy(
            'You and Ava liked each other. You both love hiking and Sunday markets.',
            align: TextAlign.center,
          ),
          const DesignPanel(
            strong: true,
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DesignCopy(
                  "Ava's Opening Move",
                  size: 13,
                  weight: FontWeight.w700,
                ),
                Text(
                  'What was the best meal you had this year?',
                  style: TextStyle(fontSize: 16, letterSpacing: 0),
                ),
              ],
            ),
          ),
        ],
      ),
      footer: Column(
        spacing: 6,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppButton(
            'Say hello',
            minHeight: 52,
            leading: const DesignIcon('chat-bubble-white', 20),
            onPressed: () => openChatThread(context, 'person-0'),
          ),
          AppButton(
            'Keep browsing',
            minHeight: 52,
            primary: false,
            onPressed: () => context.go(discoverHome),
          ),
        ],
      ),
    );
  }
}
