import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../../data/repositories/mock_repository.dart';
import '../discover_extras_state.dart';
import '../discover_widgets.dart';

class Ds27ProfileViewsScreen extends ConsumerStatefulWidget {
  const Ds27ProfileViewsScreen({super.key});
  @override
  ConsumerState<Ds27ProfileViewsScreen> createState() =>
      _Ds27ProfileViewsScreenState();
}

class _Ds27ProfileViewsScreenState
    extends ConsumerState<Ds27ProfileViewsScreen> {
  bool _incoming = true;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    final views = _incoming ? repo.incomingViews : repo.outgoingViews;
    final hidden = ref.watch(hideViewsProvider);
    return DiscoverPage(
      title: 'Profile views',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          Wrap(
            spacing: 8,
            children: [
              DesignPill(
                'Viewed me',
                selected: _incoming,
                onPressed: () => setState(() => _incoming = true),
              ),
              DesignPill(
                'I viewed',
                selected: !_incoming,
                onPressed: () => setState(() => _incoming = false),
              ),
            ],
          ),
          if (hidden)
            const DesignCopy('Profile views are hidden.')
          else
            Column(
              spacing: 8,
              children: [
                for (final (id, detail, time) in views)
                  Builder(
                    builder: (context) {
                      final profile = repo.discoverProfile(id);
                      return DesignRow(
                        title: profile.nameAndAge,
                        minHeight: 66,
                        subtitle: detail,
                        leading: DiscoverInitial(profile.person.name[0]),
                        trailing: DesignCopy(time, size: 13),
                        onTap: () => openDiscoverProfile(context, profile),
                      );
                    },
                  ),
              ],
            ),
          Semantics(
            toggled: hidden,
            child: DesignRow(
              title: 'Hide my views',
              subtitle: 'You will not see others either',
              trailing: DesignSwitch(enabled: hidden),
              onTap: () => ref.read(hideViewsProvider.notifier).state = !hidden,
            ),
          ),
        ],
      ),
      footer: AppButton(
        'Crossed paths',
        onPressed: () => context.push('/discover/ds-18'),
      ),
    );
  }
}
