import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/design_widgets.dart';
import '../discover/discover_widgets.dart';

const plansHome = '/plans/pl-01';

class PlansPage extends DiscoverPage {
  const PlansPage({
    required super.title,
    required super.body,
    super.footer,
    super.topLevel,
    super.headerTopPadding,
    super.stackedFooter,
    super.footerBand = true,
    super.key,
  }) : super(footerLift: 2);
}

class PlanPerson extends StatelessWidget {
  const PlanPerson(
    this.name,
    this.detail, {
    required this.initial,
    this.size = 48,
    this.accentDetail = false,
    super.key,
  });
  final String name;
  final String detail;
  final String initial;
  final double size;
  final bool accentDetail;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 12,
    children: [
      DiscoverInitial(
        initial,
        size: size,
        fontSize: 19,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.hot, AppColors.rich],
        ),
      ),
      Expanded(
        child: ScreenColumn(
          gap: 2,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                letterSpacing: 0,
              ),
            ),
            if (accentDetail)
              Text(
                detail,
                style: const TextStyle(
                  fontSize: 13,
                  color: designPink,
                  letterSpacing: 0,
                ),
              )
            else
              DesignCopy(detail, size: 13),
          ],
        ),
      ),
    ],
  );
}

class PlanTimeline extends StatelessWidget {
  const PlanTimeline({
    required this.steps,
    required this.completed,
    this.stepPadding = 12,
    super.key,
  });
  final List<(String, String)> steps;
  final int completed;
  final double stepPadding;

  @override
  Widget build(BuildContext context) => ScreenColumn(
    gap: 0,
    children: [
      for (final (index, (title, detail)) in steps.indexed)
        IntrinsicHeight(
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
                      color: index > completed
                          ? AppColors.outline
                          : AppColors.surface,
                      border: Border.all(
                        color: index <= completed
                            ? AppColors.hot
                            : AppColors.outline,
                        width: 2,
                      ),
                      gradient: index < completed
                          ? AppColors.actionGradient
                          : null,
                      shape: BoxShape.circle,
                    ),
                    child: index < completed
                        ? const Icon(Icons.check, size: 15)
                        : Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: index == completed
                                  ? AppColors.hot
                                  : AppColors.muted,
                            ),
                          ),
                  ),
                  if (index < steps.length - 1)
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
                  padding: EdgeInsets.only(bottom: stepPadding),
                  child: ScreenColumn(
                    gap: 2,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0,
                        ),
                      ),
                      if (detail.isNotEmpty) DesignCopy(detail, size: 13),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

class PlanChoices extends StatelessWidget {
  const PlanChoices(
    this.options, {
    required this.selected,
    required this.onSelect,
    this.primaryChoice,
    this.fill = AppColors.surface,
    super.key,
  });
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onSelect;
  final String? primaryChoice;
  final Color fill;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final item in options)
        DesignPill(
          item,
          selected: selected.contains(item),
          accentSelection: false,
          fill: fill,
          primary: item == primaryChoice,
          onPressed: () => onSelect(item),
        ),
    ],
  );
}
