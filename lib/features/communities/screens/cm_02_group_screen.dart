import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/community_data.dart';
import '../../chats/chat_widgets.dart';
import '../community_widgets.dart';

class Cm02GroupScreen extends StatefulWidget {
  const Cm02GroupScreen({this.group = 0, super.key});

  final int group;

  @override
  State<Cm02GroupScreen> createState() => _Cm02GroupScreenState();
}

class _Cm02GroupScreenState extends State<Cm02GroupScreen> {
  String _tab = 'Feed';
  bool _liked = false;
  bool _accepted = false;

  @override
  Widget build(BuildContext context) {
    final (name, members, host, _, _) =
        communityGroups[widget.group.clamp(0, communityGroups.length - 1)];
    return CommunityPage(
      title: 'Group page',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment(-.47, -1),
                end: Alignment(.47, 1),
                colors: [
                  AppColors.rich,
                  AppColors.surfaceStrong,
                  AppColors.deepPurple,
                ],
                stops: [0, .45, 1],
              ),
            ),
          ),
          DesignHeading(name),
          DesignCopy('${members.split(' · ').first} · Host: $host'),
          Wrap(
            spacing: 8,
            children: [
              for (final label in const ['Feed', 'Events', 'Rules'])
                DesignPill(
                  label,
                  selected: _tab == label,
                  accentSelection: false,
                  onPressed: () => setState(() => _tab = label),
                ),
            ],
          ),
          switch (_tab) {
            'Events' => Column(
              spacing: 8,
              children: [
                DesignRow(
                  title: 'Community feed',
                  subtitle: '',
                  onTap: () => context.push('/communities/cm-10'),
                ),
                DesignRow(
                  title: 'Apply to host',
                  subtitle: '',
                  onTap: () => context.push('/communities/cm-08'),
                ),
                DesignRow(
                  title: 'Join requests',
                  subtitle: '',
                  onTap: () => context.push('/communities/cm-09'),
                ),
                DesignRow(
                  title: 'Sunday hikers',
                  subtitle: 'Group chat',
                  onTap: () => context.push('/communities/cm-05'),
                ),
                DesignRow(
                  title: 'First dates',
                  subtitle: 'Voice room',
                  onTap: () => context.push('/communities/cm-06'),
                ),
              ],
            ),
            'Rules' => ScreenColumn(
              gap: 8,
              children: [
                const DesignPanel(
                  child: DesignCopy(
                    'Respect other members and protect their privacy.',
                  ),
                ),
                DesignRow(
                  title: 'Followers and requests',
                  subtitle: '',
                  onTap: () => context.push('/communities/cm-15'),
                ),
                DesignRow(
                  title: 'Saved posts and my posts',
                  subtitle: '',
                  onTap: () => context.push('/communities/cm-16'),
                ),
              ],
            ),
            _ => CommunityPostCard(
              author: 'Noah',
              topic: widget.group == 0
                  ? '#hiking · 2h'
                  : 'Group discussion · 2h',
              message: widget.group == 0
                  ? 'Dandenongs this Saturday, 8 am. Who is in?'
                  : 'What should we plan for our next get-together?',
              likes: _liked ? '25' : '24',
              comments: '8',
              onLike: () => setState(() => _liked = !_liked),
              onComments: () => context.push('/communities/cm-05'),
            ),
          },
        ],
      ),
      footer: AppButton(
        _accepted ? 'Group rules accepted' : 'Group rules accept',
        onPressed: () async {
          if (_accepted) {
            setState(() => _tab = 'Rules');
            return;
          }
          final accepted = await confirmChatAction(
            context,
            'Group rules',
            'Respect other members and protect their privacy.',
            'Accept rules',
          );
          if (mounted && accepted) setState(() => _accepted = true);
        },
      ),
    );
  }
}
