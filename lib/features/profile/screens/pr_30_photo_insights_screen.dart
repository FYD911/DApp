import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../profile_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Pr30PhotoInsightsScreen extends ConsumerStatefulWidget {
  const Pr30PhotoInsightsScreen({super.key});
  @override
  ConsumerState<Pr30PhotoInsightsScreen> createState() =>
      _Pr30PhotoInsightsScreenState();
}

class _Pr30PhotoInsightsScreenState
    extends ConsumerState<Pr30PhotoInsightsScreen> {
  String _zone = 'Dating';
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return ProfilePage(
      title: 'Photo insights',
      body: ScreenColumn(
        children: [
          const DesignHeading('Photo insights'),
          ProfilePicker(
            const ['Dating', 'Marriage'],
            selected: _zone,
            onSelect: (value) => setState(() => _zone = value),
          ),
          Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (id, label) in [
                (_zone == 'Dating' ? 'person-3' : 'person-1', 'Photo 2 (hike)'),
                (_zone == 'Dating' ? 'person-1' : 'person-3', 'Photo 1'),
                ('person-5', 'Photo 3'),
              ])
                Expanded(
                  child: ScreenColumn(
                    gap: 4,
                    children: [
                      ProfilePhoto(
                        profile: repo.discoverProfile(id),
                        height: 130,
                        radius: 16,
                        portraitOpacity: .55,
                      ),
                      DesignCopy(label, size: 12, align: TextAlign.center),
                      if (label.startsWith('Photo 2'))
                        const DesignCopy(
                          'Most liked',
                          size: 12,
                          align: TextAlign.center,
                        ),
                    ],
                  ),
                ),
            ],
          ),
          const DesignNotice('discover-today', 'Try your hiking photo first.'),
        ],
      ),
      footer: AppButton(
        'Voice intro and AI rebuild',
        onPressed: () => context.push('/profile/pr-03'),
      ),
    );
  }
}
