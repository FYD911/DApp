import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';
import '../profile_session.dart';

class Pr02ZoneEditorScreen extends ConsumerStatefulWidget {
  const Pr02ZoneEditorScreen({super.key});
  @override
  ConsumerState<Pr02ZoneEditorScreen> createState() =>
      _Pr02ZoneEditorScreenState();
}

class _Pr02ZoneEditorScreenState extends ConsumerState<Pr02ZoneEditorScreen> {
  String? _zone;
  bool _order = false;

  @override
  Widget build(BuildContext context) {
    final zone =
        _zone ??
        GoRouterState.of(context).uri.queryParameters['zone'] ??
        'Dating';
    final repo = ref.watch(mockRepositoryProvider);
    final values = ref.watch(profileTextProvider);

    return ProfilePage(
      title: 'Edit zone card',
      body: ScreenColumn(
        children: [
          ProfilePicker(
            const ['Dating', 'Marriage', 'Friendship'],
            selected: zone,
            onSelect: (value) => setState(() => _zone = value),
          ),
          Row(
            spacing: 8,
            children: [
              for (final id in const ['person-1', 'person-3', 'person-5'])
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => context.push('/profile/pr-12?photo=$id'),
                    child: ProfilePhoto(
                      profile: repo.discoverProfile(id),
                      height: 120,
                      radius: 14,
                      portraitOpacity: .55,
                    ),
                  ),
                ),
            ],
          ),
          ScreenColumn(
            gap: 10,
            children: [
              for (final (label, fallback) in const [
                ('About me', 'Weekend market regular…'),
                ('Prompts', '3 of 3'),
                ('Opening Moves', '2 questions'),
                ('Favourite interest', 'Hiking'),
              ])
                ProfileValueRow(
                  label,
                  values['$zone:$label'] ?? fallback,
                  onTap: () async {
                    final key = '$zone:$label';
                    final value = await editDesignText(
                      context,
                      title: label,
                      initialValue: values[key] ?? fallback,
                    );
                    if (mounted && value != null)
                      ref
                          .read(profileTextProvider.notifier)
                          .update((values) => {...values, key: value});
                  },
                ),
              ChatToggle(
                'Change order for each viewer',
                value: _order,
                onChanged: (value) => setState(() => _order = value),
              ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Photo prompts',
        onPressed: () => context.push('/profile/pr-12'),
      ),
    );
  }
}
