import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/design_widgets.dart';
import '../plan_widgets.dart';
import '../../../data/mock/plans_data.dart';

class Pl06EventsScreen extends StatefulWidget {
  const Pl06EventsScreen({super.key});
  @override
  State<Pl06EventsScreen> createState() => _Pl06EventsScreenState();
}

class _Pl06EventsScreenState extends State<Pl06EventsScreen> {
  bool _calendar = false;

  @override
  Widget build(BuildContext context) => PlansPage(
    title: "Events",
    body: ScreenColumn(
      children: [
        PlanChoices(
          const ['List', 'Calendar'],
          selected: {_calendar ? 'Calendar' : 'List'},
          onSelect: (value) => setState(() => _calendar = value == 'Calendar'),
        ),
        ScreenColumn(
          gap: 8,
          children: [
            for (final (title, detail, route, _)
                in (_calendar
                    ? [
                        nearbyPlanEvents[1],
                        nearbyPlanEvents[0],
                        nearbyPlanEvents[2],
                      ]
                    : nearbyPlanEvents))
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => context.push(route),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 83),
                  child: DesignPanel(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    child: ScreenColumn(
                      gap: 10,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0,
                          ),
                        ),
                        DesignCopy(
                          detail +
                              (route.endsWith('07')
                                  ? r' · A$[PRICE]'
                                  : route.endsWith('09')
                                  ? ' · Free'
                                  : ''),
                          size: 13,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        if (_calendar)
          ScreenColumn(
            gap: 8,
            children: [
              DesignRow(
                title: 'Guest check-in',
                subtitle: '',
                onTap: () => context.push('/plans/pl-20'),
              ),
              DesignRow(
                title: 'Date spot ideas',
                subtitle: '',
                onTap: () => context.push('/plans/pl-22'),
              ),
              DesignRow(
                title: 'Dinner preferences',
                subtitle: '',
                onTap: () => context.push('/plans/pl-13'),
              ),
              DesignRow(
                title: 'Event change',
                subtitle: '',
                onTap: () => context.push('/plans/pl-14'),
              ),
            ],
          ),
      ],
    ),
    footer: AppButton(
      "Event booking",
      onPressed: () => context.push('/plans/pl-07'),
    ),
  );
}
