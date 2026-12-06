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
                    '${time.$1.replaceFirst(', ', ' · ')} · ${time.$2}',
                    initial: 'A',
                  ),
                  _PlanLink(
                    'View plan',
                    onTap: () => context.push('/plans/pl-04'),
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
                  _PlanLink(
                    'Set availability',
                    onTap: () => context.push('/plans/pl-02'),
                  ),
                ],
              ),
            ),
          if (_filter == 'Past')
            ScreenColumn(
              gap: 8,
              children: [
                for (final (title, subtitle, route) in const [
                  (
                    'Post-date check-in',
                    'Keep a private record',
                    '/plans/pl-05',
                  ),
                  (
                    'Ticket wallet',
                    'Upcoming and past tickets',
                    '/plans/pl-15',
                  ),
                  ('Post-event connections', '', '/plans/pl-16'),
                ])
                  DesignRow(
                    title: title,
                    subtitle: subtitle,
                    onTap: () => context.push(route),
                  ),
              ],
            ),
          if (_filter == 'Pending')
            ScreenColumn(
              gap: 8,
              children: [
                for (final (title, route) in const [
                  ('Concierge introduction', '/plans/pl-10'),
                  ('Venue reservation status', '/plans/pl-11'),
                  ('Duo centre', '/plans/pl-17'),
                  ('Squad centre', '/plans/pl-18'),
                ])
                  DesignRow(
                    title: title,
                    subtitle: '',
                    onTap: () => context.push(route),
                  ),
              ],
            ),
          const DesignSectionLabel('Events near you'),
          ScreenColumn(
            gap: 8,
            children: [
              for (final (title, detail, route, _) in nearbyPlanEvents.take(
                _filter == 'Events' ? 3 : 2,
              ))
                DesignRow(
                  title: title,
                  subtitle: detail,
                  verticalPadding: 8,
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

class _PlanLink extends StatelessWidget {
  const _PlanLink(this.label, {required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 24),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
    ),
  );
}
