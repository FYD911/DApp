import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../profile_widgets.dart';

class Pr15MusicScreen extends StatefulWidget {
  const Pr15MusicScreen({super.key});
  @override
  State<Pr15MusicScreen> createState() => _Pr15MusicScreenState();
}

class _Pr15MusicScreenState extends State<Pr15MusicScreen> {
  bool _show = true;
  final _tracks = {
    'My anthem': 'Golden Hour',
    'Top artist 1': '',
    'Top artist 2': '',
    'Top artist 3': '',
  };

  Future<void> _edit(String label) async {
    final value = await editDesignText(
      context,
      title: label,
      initialValue: _tracks[label]!,
    );
    if (mounted && value != null) setState(() => _tracks[label] = value);
  }

  @override
  Widget build(BuildContext context) => ProfilePage(
    title: "Music and integrations",
    body: ScreenColumn(
      children: [
        const DesignHeading('Music'),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _edit('My anthem'),
          child: DesignPanel(
            strong: true,
            child: ScreenColumn(
              gap: 10,
              children: [
                const DesignCopy(
                  'My anthem',
                  size: 13,
                  height: 16 / 13,
                  weight: FontWeight.w700,
                ),
                Text(
                  _tracks['My anthem']!,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.55,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final entry in _tracks.entries.skip(1))
              DesignPill(
                entry.value.isEmpty ? entry.key : entry.value,
                onPressed: () => _edit(entry.key),
              ),
          ],
        ),
        ChatToggle(
          'Show on profile',
          value: _show,
          onChanged: (value) => setState(() => _show = value),
        ),
      ],
    ),
    footer: AppButton(
      "Badges",
      onPressed: () => context.push('/profile/pr-17'),
    ),
  );
}
