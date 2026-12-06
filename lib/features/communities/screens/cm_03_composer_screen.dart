import 'package:flutter/material.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../community_widgets.dart';

class Cm03ComposerScreen extends StatefulWidget {
  const Cm03ComposerScreen({super.key});

  @override
  State<Cm03ComposerScreen> createState() => _Cm03ComposerScreenState();
}

class _Cm03ComposerScreenState extends State<Cm03ComposerScreen> {
  final _text = TextEditingController(
    text: 'Anyone up for the 1000 Steps on Saturday?',
  );
  String _format = 'Post';
  String _topic = '#hiking';
  String _audience = 'Followers';

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<String?> _choose(String title, List<String> values) =>
      showDialog<String>(
        context: context,
        builder: (context) => SimpleDialog(
          title: Text(title),
          children: [
            for (final item in values)
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, item),
                child: Text(item),
              ),
          ],
        ),
      );

  Future<void> _mention() async {
    final name = await _choose('Mention search', ['Noah', 'Liam', 'Omar']);
    if (!mounted || name == null) return;
    final current = _text.text;
    final start = _text.selection.isValid
        ? _text.selection.start
        : current.length;
    final end = _text.selection.isValid ? _text.selection.end : start;
    final wordStart = start > 0 && current[start - 1] == '@'
        ? start - 1
        : start;
    final insertion = '@$name ';
    _text.value = TextEditingValue(
      text: current.replaceRange(wordStart, end, insertion),
      selection: TextSelection.collapsed(offset: wordStart + insertion.length),
    );
  }

  @override
  Widget build(BuildContext context) => CommunityPage(
    title: 'Post or story composer',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final option in const ['Post', 'Photo', 'Poll', 'Story'])
              DesignPill(
                option,
                selected: _format == option,
                accentSelection: false,
                onPressed: () => setState(() => _format = option),
              ),
          ],
        ),
        DesignField(
          label: 'Write something',
          hint: '',
          controller: _text,
          lines: 4,
          fixedHeight: 103,
          textStyle: const TextStyle(
            fontSize: 16,
            height: 1.25,
            letterSpacing: 0,
          ),
        ),
        Column(
          spacing: 8,
          children: [
            DesignRow(
              title: 'Topic',
              subtitle: _topic,
              onTap: () async {
                final topic = await _choose('Topic', [
                  '#hiking',
                  '#books',
                  '#food',
                ]);
                if (mounted && topic != null) setState(() => _topic = topic);
              },
            ),
            DesignRow(
              title: 'Who can see',
              subtitle: _audience,
              onTap: () async {
                final audience = await _choose('Who can see', [
                  'Followers',
                  'Group members',
                  'Everyone',
                ]);
                if (mounted && audience != null)
                  setState(() => _audience = audience);
              },
            ),
          ],
        ),
        const DesignCopy('Type @ to mention someone.', size: 13),
      ],
    ),
    footer: AppButton('Mention search', onPressed: _mention),
  );
}
