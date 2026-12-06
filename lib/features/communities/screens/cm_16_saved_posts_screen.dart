import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm16SavedPostsScreen extends StatefulWidget {
  const Cm16SavedPostsScreen({super.key});
  @override
  State<Cm16SavedPostsScreen> createState() => _Cm16SavedPostsScreenState();
}

class _Cm16SavedPostsScreenState extends State<Cm16SavedPostsScreen> {
  bool _mine = false;

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Saved posts and my posts",
    body: ScreenColumn(
      children: [
        Wrap(
          spacing: 8,
          children: [
            DesignPill(
              'Saved',
              selected: !_mine,
              accentSelection: false,
              onPressed: () => setState(() => _mine = false),
            ),
            DesignPill(
              'My posts',
              selected: _mine,
              accentSelection: false,
              onPressed: () => setState(() => _mine = true),
            ),
          ],
        ),
        if (!_mine)
          CommunityPostCard(
            author: 'Sofia',
            topic: '#books · 1d',
            message: 'Best book club in the inner north?',
            likes: '11',
            comments: '14',
            onComments: () => context.push('/communities/cm-11?post=books'),
          )
        else
          const DesignCopy('Your posts will appear here.'),
      ],
    ),
    footer: AppButton(
      "Feed activity",
      onPressed: () => context.push('/communities/cm-18'),
    ),
  );
}
