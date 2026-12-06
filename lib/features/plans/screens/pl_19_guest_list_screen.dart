import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../../discover/discover_widgets.dart';
import '../plan_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/mock_repository.dart';

class Pl19GuestListScreen extends ConsumerStatefulWidget {
  const Pl19GuestListScreen({super.key});
  @override
  ConsumerState<Pl19GuestListScreen> createState() =>
      _Pl19GuestListScreenState();
}

class _Pl19GuestListScreenState extends ConsumerState<Pl19GuestListScreen> {
  final _likes = <String>{};
  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(mockRepositoryProvider);
    return PlansPage(
      title: 'Event guest list',
      body: ScreenColumn(
        children: [
          const DesignHeading('Who is going'),
          const Row(
            spacing: 8,
            children: [
              Expanded(child: _Count('46', 'interested')),
              Expanded(child: _Count('18', 'going')),
            ],
          ),
          for (final pair in const [
            ['person-0', 'person-2'],
            ['person-4', 'person-6'],
          ])
            Row(
              spacing: 8,
              children: [
                for (final id in pair)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: _likes.contains(id),
                      label: repo.discoverProfile(id).nameAndAge,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () => setState(() {
                          if (!_likes.remove(id)) _likes.add(id);
                        }),
                        child: ProfilePhoto(
                          profile: repo.discoverProfile(id),
                          height: 150,
                          portraitOpacity: .55,
                          radius: 18,
                          overlay: Align(
                            alignment: Alignment.bottomLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                spacing: 4,
                                children: [
                                  Expanded(
                                    child: Text(
                                      repo.discoverProfile(id).nameAndAge,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  if (_likes.contains(id))
                                    const Icon(
                                      Icons.favorite,
                                      size: 17,
                                      color: AppColors.hot,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          const DesignCopy(
            'Like someone before the event. Matches open after.',
            size: 13,
          ),
        ],
      ),
      footer: AppButton(
        'Invite matches to event',
        onPressed: () => context.push('/plans/pl-25'),
      ),
    );
  }
}

class _Count extends StatelessWidget {
  const _Count(this.number, this.label);
  final String number, label;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
    decoration: BoxDecoration(
      color: AppColors.surfaceStrong,
      borderRadius: BorderRadius.circular(18),
    ),
    child: ScreenColumn(
      gap: 0,
      children: [
        Text(
          number,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 24,
            height: 1.1,
            color: AppColors.hot,
          ),
        ),
        DesignCopy(label, size: 12, align: TextAlign.center, height: 1.25),
      ],
    ),
  );
}
