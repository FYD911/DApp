import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../chats/chat_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Pl17DuoScreen extends ConsumerStatefulWidget {
  const Pl17DuoScreen({super.key});
  @override
  ConsumerState<Pl17DuoScreen> createState() => _Pl17DuoScreenState();
}

class _Pl17DuoScreenState extends ConsumerState<Pl17DuoScreen> {
  bool _together = true;
  String? _invited;
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return PlansPage(
      title: 'Duo centre',
      footerBand: false,
      body: ScreenColumn(
        children: [
          DesignHeading(_together ? 'Duo with Mia' : 'Duo ended'),
          if (_together)
            Row(
              spacing: 8,
              children: [
                for (final id in ['person-1', 'person-5'])
                  Expanded(
                    child: ProfilePhoto(
                      profile: repo.discoverProfile(id),
                      height: 180,
                      radius: 20,
                      portraitOpacity: .55,
                    ),
                  ),
              ],
            ),
          ScreenColumn(
            gap: 8,
            children: [
              if (_together)
                DesignRow(
                  title: 'Likes for our pair',
                  subtitle: '3 new',
                  onTap: () => context.push('/likes/lk-01'),
                ),
              DesignRow(
                title: 'Invite another friend',
                subtitle: _invited ?? '',
                onTap: () async {
                  final name = await editDesignText(
                    context,
                    title: 'Invite another friend',
                    initialValue: '',
                  );
                  if (mounted && name != null && name.isNotEmpty)
                    setState(() => _invited = 'Invited $name');
                },
              ),
              if (_together)
                DesignRow(
                  title: 'Leave duo',
                  subtitle: '',
                  onTap: () async {
                    if (await confirmChatAction(
                          context,
                          'Leave duo?',
                          'End this demo pair with Mia?',
                          'Leave',
                        ) &&
                        mounted)
                      setState(() => _together = false);
                  },
                ),
            ],
          ),
        ],
      ),
      footer: AppButton(
        'Pair or group introductions',
        onPressed: () => context.push('/discover/ds-10'),
      ),
    );
  }
}
