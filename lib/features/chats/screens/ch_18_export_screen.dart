import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../chat_widgets.dart';

class Ch18ExportScreen extends StatelessWidget {
  const Ch18ExportScreen({super.key});

  @override
  Widget build(BuildContext context) => ChatPage(
    title: 'Chat export',
    body: const Column(
      spacing: 14,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScreenColumn(
          gap: 10,
          children: [
            ChatHero(
              icon: 'chat-send-accent',
              title: 'Export this chat',
              subtitle:
                  'You both must ask. We email a link that works for 24 hours.',
            ),
            Column(
              children: [
                _ExportStep(1, 'You asked', detail: 'Today 11:02'),
                _ExportStep(2, 'Ava asks too', detail: 'Waiting'),
                _ExportStep(3, 'Email link sent'),
              ],
            ),
          ],
        ),
        DesignCopy('Deleted messages are left out.', size: 13),
      ],
    ),
    footer: AppButton('Done', onPressed: () => context.go(MainTab.chats.path)),
  );
}

class _ExportStep extends StatelessWidget {
  const _ExportStep(this.number, this.label, {this.detail});
  final int number;
  final String label;
  final String? detail;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Column(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: number == 3 ? AppColors.outline : AppColors.surface,
                gradient: number == 1 ? AppColors.actionGradient : null,
                border: Border.all(
                  color: number == 3 ? AppColors.outline : AppColors.hot,
                  width: 2,
                ),
                shape: BoxShape.circle,
              ),
              child: number == 1
                  ? const Icon(Icons.check, size: 16)
                  : Text(
                      '$number',
                      style: TextStyle(
                        color: number == 2 ? AppColors.hot : AppColors.muted,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
            if (number != 3)
              const Expanded(
                child: SizedBox(
                  width: 2,
                  child: ColoredBox(color: AppColors.outline),
                ),
              ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
                if (detail != null) DesignCopy(detail!, size: 13),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
