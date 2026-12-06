import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/mock/plans_data.dart';
import '../plan_session.dart';

class Pl01HomeScreen extends ConsumerStatefulWidget {
  const Pl01HomeScreen({super.key});
  @override
  ConsumerState<Pl01HomeScreen> createState() => _Pl01HomeScreenState();
}

class _Pl01HomeScreenState extends ConsumerState<Pl01HomeScreen> {
  String _filter = 'Upcoming';
  @override
  Widget build(BuildContext context) {
    final time = planTimes[ref.watch(proposedTimeProvider)];
    return PlansPage(
      title: 'Plans & Events',
      topLevel: true,
      headerTopPadding: 14,
      body: ScreenColumn(
        children: [
          PlanChoices(
            const ['Upcoming', 'Pending', 'Past', 'Events'],
            selected: {_filter},
            onSelect: (value) => setState(() => _filter = value),
          ),
          if (_filter == 'Upcoming')
            DesignPanel(
              strong: true,
              child: ScreenColumn(
                gap: 10,
                children: [
                  PlanPerson(
                    '${time.$3} with Ava',
                    '${time.$1} · ${time.$2}',
                    initial: 'A',
                  ),
                  AppButton(
                    'View plan',
                    onPressed: () => context.push('/plans/pl-04'),
                  ),
                ],
              ),
            ),
          if (_filter == 'Upcoming' || _filter == 'Pending')
            DesignPanel(
              child: ScreenColumn(
                gap: 10,
                children: [
                  const PlanPerson(
                    'Liam is ready to meet',
                    'Pick your times',
                    initial: 'L',
                  ),
                  AppButton(
                    'Set availability',
                    primary: false,
                    outlined: true,
                    onPressed: () => context.push('/plans/pl-02'),
                  ),
                ],
              ),
            ),
          if (_filter == 'Past')
            DesignRow(
              title: 'Post-date check-in',
              subtitle: 'Keep a private record',
              onTap: () => context.push('/plans/pl-05'),
            ),
          DesignCopy('Events near you', weight: FontWeight.w700),
          ScreenColumn(
            gap: 8,
            children: [
              for (final (title, detail, route, icon) in nearbyPlanEvents.take(
                _filter == 'Events' ? 3 : 2,
              ))
                DesignRow(
                  title: title,
                  subtitle: detail,
                  icon: icon,
                  onTap: () => context.push(route),
                ),
            ],
          ),
          if (_filter == 'Events')
            AppButton(
              'All events',
              primary: false,
              outlined: true,
              onPressed: () => context.push('/plans/pl-06'),
            ),
        ],
      ),
    );
  }
}
