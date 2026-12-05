import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/discover_models.dart';
import '../discover/discover_widgets.dart';

void openLikeDetail(BuildContext context, String id) => context.push(
  Uri(path: '/likes/lk-02', queryParameters: {'profile': id}).toString(),
);

class LikePhotoTile extends StatelessWidget {
  const LikePhotoTile(
    this.profile, {
    required this.onTap,
    this.height = 200,
    this.showName = true,
    super.key,
  });

  final DiscoverProfile profile;
  final VoidCallback onTap;
  final double height;
  final bool showName;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: ProfilePhoto(
        profile: profile,
        height: height,
        radius: 20,
        cropPortrait: true,
        overlay: showName
            ? Align(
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
              )
            : null,
      ),
    ),
  );
}

class LikeGrid extends StatelessWidget {
  const LikeGrid({required this.children, this.columns = 2, super.key});
  final List<Widget> children;
  final int columns;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final child in children)
          SizedBox(
            width: (constraints.maxWidth - 10 * (columns - 1)) / columns,
            child: child,
          ),
      ],
    ),
  );
}
