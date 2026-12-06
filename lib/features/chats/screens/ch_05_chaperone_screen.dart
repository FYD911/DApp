import '../../sheets/sheet_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../chat_widgets.dart';

class Ch05ChaperoneScreen extends StatefulWidget {
  const Ch05ChaperoneScreen({super.key});

  @override
  State<Ch05ChaperoneScreen> createState() => _Ch05ChaperoneScreenState();
}

class _Ch05ChaperoneScreenState extends State<Ch05ChaperoneScreen> {
  String? _name = 'Mum (Rubina)';

  @override
  Widget build(BuildContext context) {
    final name = _name;
    final status = name == null
        ? 'Chaperone is off.'
        : 'Chaperone on: $name can read this chat until 20 Dec.';
    return ChatPage(
      title: 'Chaperone',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DesignNotice('rules-safe', status),
          const Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ChatBubble(text: 'Assalam o alaikum, nice to meet you.'),
              ChatBubble(text: 'Walaikum assalam, likewise!', mine: true),
            ],
          ),
          Column(
            spacing: 8,
            children: [
              DesignRow(
                title: 'Change chaperone',
                subtitle: '',
                onTap: () async {
                  final next = await editDesignText(
                    context,
                    title: 'Change chaperone',
                    initialValue: name ?? '',
                  );
                  if (mounted && next != null && next.isNotEmpty)
                    setState(() => _name = next);
                },
              ),
              if (name != null)
                DesignRow(
                  title: 'End chaperone early',
                  subtitle: '',
                  onTap: () async {
                    final confirmed = await confirmChatAction(
                      context,
                      'End chaperone early',
                      'Remove access for $name?',
                      'End access',
                    );
                    if (mounted && confirmed) setState(() => _name = null);
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Chaperone view',
        onPressed: () async {
          final result = await openDesignSheet(context, 19);
          if (mounted && result?.confirmed == true)
            context.push('/family/fg-03');
        },
      ),
    );
  }
}
