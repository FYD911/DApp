import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../community_widgets.dart';

class Cm17FeedSettingsScreen extends StatefulWidget {
  const Cm17FeedSettingsScreen({super.key});
  @override
  State<Cm17FeedSettingsScreen> createState() => _Cm17FeedSettingsScreenState();
}

class _Cm17FeedSettingsScreenState extends State<Cm17FeedSettingsScreen> {
  final _preferences = {
    'Hide unverified people': true,
    'Auto-translate posts': true,
    'Autoplay videos': false,
  };
  String _audience = 'Followers';
  final _topics = {'#fitness', '#travel'};
  final _people = {'Ethan'};
  Future<void> _hidden(String title, Set<String> entries) async {
    final result = await showDialog<String>(
      context: context,
      builder: (sheet) => SimpleDialog(
        title: Text(title),
        children: [
          for (final entry in entries)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(sheet, entry),
              child: Text('Unhide $entry'),
            ),
          if (entries.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Nothing hidden.'),
            ),
        ],
      ),
    );
    if (mounted && result != null) setState(() => entries.remove(result));
  }

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: "Feed settings",
    body: ScreenColumn(
      children: [
        const DesignHeading('Feed settings'),
        ScreenColumn(
          gap: 8,
          children: [
            for (final entry in _preferences.entries)
              ChatToggle(
                verticalPadding: 8,
                minHeight: 52,
                greyOff: entry.key == 'Autoplay videos',
                entry.key,
                value: entry.value,
                onChanged: (value) =>
                    setState(() => _preferences[entry.key] = value),
              ),
            DesignRow(
              verticalPadding: 8,
              title: 'Hidden topics',
              subtitle: '${_topics.length}',
              onTap: () => _hidden('Hidden topics', _topics),
            ),
            DesignRow(
              verticalPadding: 8,
              title: 'Hidden people',
              subtitle: '${_people.length}',
              onTap: () => _hidden('Hidden people', _people),
            ),
            DesignRow(
              verticalPadding: 8,
              title: 'Who can see my posts',
              subtitle: _audience,
              onTap: () async {
                final audience = await showDialog<String>(
                  context: context,
                  builder: (sheet) => SimpleDialog(
                    title: const Text('Who can see my posts'),
                    children: [
                      for (final name in [
                        'Followers',
                        'Group members',
                        'Everyone',
                      ])
                        SimpleDialogOption(
                          onPressed: () => Navigator.pop(sheet, name),
                          child: Text(name),
                        ),
                    ],
                  ),
                );
                if (mounted && audience != null)
                  setState(() => _audience = audience);
              },
            ),
          ],
        ),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go('/discover/ds-01')),
  );
}
