import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/mock/contacts_data.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';

class Ch12CoachScreen extends StatefulWidget {
  const Ch12CoachScreen({this.returnDraft = false, super.key});

  final bool returnDraft;

  @override
  State<Ch12CoachScreen> createState() => _Ch12CoachScreenState();
}

class _Ch12CoachScreenState extends State<Ch12CoachScreen> {
  String _category = 'Openers';

  @override
  Widget build(BuildContext context) => ChatPage(
    title: 'AI coach panel',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignHeading('AI coach'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final category in demoCoachIdeas.keys)
              DesignPill(
                category,
                selected: _category == category,
                onPressed: () => setState(() => _category = category),
              ),
          ],
        ),
        Column(
          spacing: 8,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final draft in demoCoachIdeas[_category]!)
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () async {
                  final result = await openDesignSheet(
                    context,
                    25,
                    note: draft,
                  );
                  if (!mounted || result?.confirmed != true) return;
                  final text = result!.note;
                  final edited = switch (result.choice) {
                    'Warmer' => 'Hey! ${text.trim()}',
                    'Shorter' =>
                      text.contains(':') ? text.split(':').last.trim() : text,
                    'Funnier' => '${text.trim()} 🙂',
                    _ => text,
                  };
                  if (widget.returnDraft && context.canPop()) {
                    context.pop(edited);
                  } else {
                    showChatNotice(context, 'Draft preview', edited);
                  }
                },
                child: DesignPanel(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 17.5,
                  ),
                  child: Text(
                    draft,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const DesignCopy(
          'AI only sees what you ask about. You edit before sending.',
          size: 13,
        ),
      ],
    ),
    footer: AppButton(
      'Done',
      onPressed: () {
        if (widget.returnDraft && context.canPop()) {
          context.pop();
        } else {
          context.go(MainTab.chats.path);
        }
      },
    ),
  );
}
