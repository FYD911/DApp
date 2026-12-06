import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../community_widgets.dart';

class Cm15FollowersScreen extends StatefulWidget {
  const Cm15FollowersScreen({super.key});
  @override
  State<Cm15FollowersScreen> createState() => _Cm15FollowersScreenState();
}

class _Cm15FollowersScreenState extends State<Cm15FollowersScreen> {
  final _approved = <String>{};
  bool _requests = true;
  bool _auto = false;

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Followers and requests",
    body: ScreenColumn(
      children: [
        Wrap(
          spacing: 8,
          children: [
            DesignPill(
              'Followers',
              selected: !_requests,
              accentSelection: false,
              onPressed: () => setState(() => _requests = false),
            ),
            DesignPill(
              'Requests',
              selected: _requests,
              accentSelection: false,
              onPressed: () => setState(() => _requests = true),
            ),
          ],
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (name, age) in const [('Mia', 28), ('Chloe', 27)])
              if (_approved.contains(name) != _requests)
                DesignRow(
                  title: '$name, $age',
                  subtitle: _requests ? 'Wants to follow you' : 'Following you',
                  leading: CommunityInitial(name),
                  trailing: DesignCopy(
                    _requests ? 'Approve' : 'Approved',
                    size: 13,
                  ),
                  onTap: _requests
                      ? () => setState(() => _approved.add(name))
                      : null,
                ),
          ],
        ),
        ChatToggle(
          'Approve follow requests automatically',
          greyOff: true,
          value: _auto,
          onChanged: (value) => setState(() => _auto = value),
        ),
      ],
    ),
    footer: AppButton(
      "Feed settings",
      onPressed: () => context.push('/communities/cm-17'),
    ),
  );
}
