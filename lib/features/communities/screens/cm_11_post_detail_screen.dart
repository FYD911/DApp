import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../community_widgets.dart';

class Cm11PostDetailScreen extends StatefulWidget {
  const Cm11PostDetailScreen({super.key});
  @override
  State<Cm11PostDetailScreen> createState() => _Cm11PostDetailScreenState();
}

class _Cm11PostDetailScreenState extends State<Cm11PostDetailScreen> {
  bool _loved = false;
  bool _saved = false;
  Future<void> _award() => showChatNotice(
    context,
    'Award a post',
    'Your award was added in this demo.',
  );

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Post detail and comments",
    body: ScreenColumn(
      children: [
        CommunityPostCard(
          author:
              GoRouterState.of(context).uri.queryParameters['post'] == 'books'
              ? 'Sofia'
              : 'Noah',
          topic: '#hiking · 2h',
          message:
              GoRouterState.of(context).uri.queryParameters['post'] == 'books'
              ? 'Best book club in the inner north? Looking for a new one.'
              : 'Dandenongs this Saturday, 8 am. Who is in?',
          likes: _loved ? '25' : '24',
          comments: '8',
          onLike: () => setState(() => _loved = !_loved),
        ),
        const ScreenColumn(
          gap: 8,
          children: [
            DesignPanel(
              child: ScreenColumn(
                gap: 4,
                children: [
                  Text('Mia', style: TextStyle(fontWeight: FontWeight.w700)),
                  Text('Me! Can I bring a friend?'),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 13),
              child: DesignPanel(
                child: ScreenColumn(
                  gap: 4,
                  children: [
                    Text(
                      'Ethan',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text('Yes, the more the merrier.'),
                  ],
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DesignPill(
                'Love',
                selected: _loved,
                onPressed: () => setState(() => _loved = !_loved),
              ),
              DesignPill('Award', onPressed: _award),
              DesignPill(
                'Save',
                selected: _saved,
                onPressed: () => setState(() => _saved = !_saved),
              ),
              DesignPill(
                'Share',
                onPressed: () => showChatNotice(
                  context,
                  'Share',
                  'Community post link ready to share.',
                ),
              ),
              DesignPill(
                'Report',
                onPressed: () async {
                  if (await confirmChatAction(
                        context,
                        'Report post',
                        'Send this post for review?',
                        'Report',
                      ) &&
                      context.mounted) {
                    showChatNotice(
                      context,
                      'Report received',
                      'Thanks for letting us know.',
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ],
    ),
    footer: AppButton('Award a post', onPressed: _award),
  );
}
