import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';

class Ch04GameScreen extends StatefulWidget {
  const Ch04GameScreen({super.key});

  @override
  State<Ch04GameScreen> createState() => _Ch04GameScreenState();
}

class _Ch04GameScreenState extends State<Ch04GameScreen> {
  int _guess = 2;
  static const _answers = [
    'I have climbed Kilimanjaro',
    'I speak 3 languages',
    'I have never seen snow',
  ];

  @override
  Widget build(BuildContext context) => DiscoverPage(
    title: 'Game',
    body: Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignNotice('likes-plus', 'Game: Two truths and a lie'),
        DesignPanel(
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Ava wrote',
                style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0),
              ),
              RadioGroup<int>(
                groupValue: _guess,
                onChanged: (value) {
                  if (value != null) setState(() => _guess = value);
                },
                child: Column(
                  spacing: 8,
                  children: [
                    for (final (index, answer) in _answers.indexed)
                      DecoratedBox(
                        decoration: BoxDecoration(
                          color: index == _guess
                              ? AppColors.surfaceStrong
                              : AppColors.surface,
                          border: Border.all(
                            color: index == _guess
                                ? AppColors.hot
                                : AppColors.outline,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 56),
                          child: RadioListTile<int>(
                            value: index,
                            controlAffinity: ListTileControlAffinity.trailing,
                            fillColor: WidgetStateProperty.resolveWith(
                              (states) => states.contains(WidgetState.selected)
                                  ? AppColors.hot
                                  : AppColors.outline,
                            ),
                            title: Text(
                              answer,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const DesignCopy('Pick the lie. Your turn next.', size: 13),
      ],
    ),
    footer: AppButton(
      'Game invite',
      onPressed: () async {
        final invited = await confirmChatAction(
          context,
          'Game invite',
          'Invite Ava to another round?',
          'Send invite',
        );
        if (invited && context.mounted)
          showChatNotice(context, 'Game invite', 'Invite sent to Ava.');
      },
    ),
  );
}
