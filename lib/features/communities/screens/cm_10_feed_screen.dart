import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm10FeedScreen extends StatefulWidget {
  const Cm10FeedScreen({super.key});
  @override
  State<Cm10FeedScreen> createState() => _Cm10FeedScreenState();
}

class _Cm10FeedScreenState extends State<Cm10FeedScreen> {
  String _feed = 'Following';
  final _liked = <String>{};

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Feed",
    body: ScreenColumn(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final feed in const [
              'Following',
              'Nearby',
              'Global',
              'Videos',
            ])
              DesignPill(
                feed,
                selected: _feed == feed,
                accentSelection: false,
                onPressed: () {
                  if (feed == 'Videos') {
                    context.push('/communities/cm-12');
                  } else {
                    setState(() => _feed = feed);
                  }
                },
              ),
          ],
        ),
        for (final (name, message) in [
          if (_feed != 'Global')
            (
              'Noah',
              'Anyone up for Dandenongs this Saturday? 1000 Steps then coffee.',
            ),
          if (_feed != 'Nearby')
            (
              'Sofia',
              'Best book club in the inner north? Looking for a new one.',
            ),
        ])
          CommunityPostCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13.5),
            author: name,
            topic: '#hiking · 2h',
            message: message,
            likes: _liked.contains(name) ? '25' : '24',
            comments: '8 comments',
            onLike: () => setState(() {
              if (!_liked.remove(name)) _liked.add(name);
            }),
            onComments: () => context.push(
              '/communities/cm-11${name == 'Sofia' ? '?post=books' : ''}',
            ),
          ),
        AppButton(
          'New post',
          leading: const Icon(Icons.add, size: 18),
          onPressed: () => context.push('/communities/cm-03'),
        ),
      ],
    ),
    footer: AppButton(
      "Post detail and comments",
      onPressed: () => context.push('/communities/cm-11'),
    ),
  );
}
