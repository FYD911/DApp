import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';

const communityHome = '/communities/cm-01';

class CommunityPage extends DiscoverPage {
  const CommunityPage({
    required super.title,
    required super.body,
    required Widget super.footer,
    super.key,
  }) : super(footerBand: true, footerLift: 2);
}

class CommunityInitial extends StatelessWidget {
  const CommunityInitial(
    this.name, {
    this.size = 44,
    this.fontSize = 17,
    super.key,
  });
  final String name;
  final double size;
  final double fontSize;

  @override
  Widget build(BuildContext context) => DiscoverInitial(
    name[0],
    size: size,
    fontSize: fontSize,
    gradient: LinearGradient(
      begin: const Alignment(-.47, -1),
      end: const Alignment(.47, 1),
      colors: switch (name) {
        'Zara' || 'Aisha' || 'Chloe' => const [
          AppColors.deepPurple,
          AppColors.maroon,
          AppColors.rich,
        ],
        'Liam' || 'Ethan' => const [
          AppColors.maroon,
          AppColors.rich,
          AppColors.deepPurple,
        ],
        _ => const [AppColors.rich, AppColors.maroon, AppColors.deepPurple],
      },
      stops: const [0, .50, 1],
    ),
  );
}

class CommunityPostCard extends StatelessWidget {
  const CommunityPostCard({
    required this.author,
    required this.topic,
    required this.message,
    required this.likes,
    required this.comments,
    this.padding = const EdgeInsets.all(16),
    this.onLike,
    this.onComments,
    super.key,
  });

  final String author;
  final String topic;
  final String message;
  final String likes;
  final EdgeInsetsGeometry padding;
  final String comments;
  final VoidCallback? onLike;
  final VoidCallback? onComments;

  @override
  Widget build(BuildContext context) => DesignPanel(
    padding: padding,
    child: Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: 10,
          children: [
            CommunityInitial(author, size: 40, fontSize: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    author,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    ),
                  ),
                  DesignCopy(topic, size: 12.5),
                ],
              ),
            ),
          ],
        ),
        Text(
          message,
          style: const TextStyle(fontSize: 15, height: 1.5, letterSpacing: 0),
        ),
        Row(
          spacing: 14,
          children: [
            InkWell(
              onTap: onLike,
              child: Row(
                spacing: 4,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 18,
                    color: AppColors.muted,
                  ),
                  DesignCopy(likes, size: 13),
                ],
              ),
            ),
            InkWell(
              onTap: onComments,
              child: Row(
                spacing: 4,
                children: [
                  const DesignIcon('chat-bubble-muted', 18),
                  DesignCopy(comments, size: 13),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
