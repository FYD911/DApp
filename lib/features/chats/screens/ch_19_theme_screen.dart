import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../../discover/discover_widgets.dart';
import '../chat_session.dart';
import '../chat_widgets.dart';

class Ch19ThemeScreen extends ConsumerWidget {
  const Ch19ThemeScreen({this.profileId, super.key});
  final String? profileId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref
        .watch(mockRepositoryProvider)
        .discoverProfile(profileId)
        .person
        .id;
    final selected = ref.watch(chatThemesProvider)[id] ?? 'Rose';
    return ChatPage(
      title: 'Chat theme',
      body: Column(
        spacing: 14,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DesignHeading('Chat theme'),
          for (final options in [
            chatPalette.entries.take(4),
            chatPalette.entries.skip(4),
          ])
            Row(
              spacing: 10,
              children: [
                for (final entry in options)
                  Expanded(
                    child: Semantics(
                      selected: selected == entry.key,
                      button: true,
                      label: entry.key,
                      child: Material(
                        color: entry.value,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: BorderSide(
                            color: selected == entry.key
                                ? AppColors.text
                                : entry.value == AppColors.dark
                                ? AppColors.outline
                                : Colors.transparent,
                            width: selected == entry.key ? 3 : 1,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => ref
                              .read(chatThemesProvider.notifier)
                              .update((themes) => {...themes, id: entry.key}),
                          child: SizedBox(
                            height: chatPalette.keys.take(4).contains(entry.key)
                                ? 70
                                : 66,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ChatBubble(
            text: 'Preview: hey!',
            mine: true,
            outgoingColor: selected == 'Rose' ? null : chatPalette[selected],
          ),
        ],
      ),
      footer: AppButton(
        'Done',
        onPressed: () =>
            context.canPop() ? context.pop() : context.go(MainTab.chats.path),
      ),
    );
  }
}
