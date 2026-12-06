import 'sheet_batch_4.dart';
import 'sheet_batch_5.dart';
import 'sheet_batch_6.dart';
import 'sheet_batch_3.dart';
import 'sheet_batch_2.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../discover/discover_widgets.dart';
import 'design_sheet.dart';
import 'sheet_batch_1.dart';
import 'sheet_navigation.dart';
import 'sheet_spec.dart';

const _sheets = <int, SheetSpec>{
  ...sheetBatch1,
  ...sheetBatch2,
  ...sheetBatch3,
  ...sheetBatch4,
  ...sheetBatch5,
  ...sheetBatch6,
};

List<GoRoute> designSheetRoutes() => [
  for (final entry in _sheets.entries)
    GoRoute(
      path: '/sheets/sh-${entry.key.toString().padLeft(2, '0')}',
      pageBuilder: (context, state) {
        final launch = state.extra is SheetLaunch
            ? state.extra as SheetLaunch
            : null;
        final spec = entry.value;
        return CustomTransitionPage<SheetResult>(
          key: state.pageKey,
          opaque: launch == null,
          barrierDismissible: launch != null,
          barrierLabel: 'Dismiss sheet',
          barrierColor: launch == null
              ? null
              : AppColors.dark.withAlpha(spec.scrimAlpha),
          transitionDuration: const Duration(milliseconds: 200),
          reverseTransitionDuration: const Duration(milliseconds: 160),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
          child: DesignSheet(
            spec: spec,
            launch: launch,
            background: launch == null
                ? Builder(
                    builder: (context) =>
                        _background(context, state, spec.background),
                  )
                : null,
          ),
        );
      },
    ),
];

Widget _background(BuildContext context, GoRouterState state, String path) {
  final routes = GoRouter.of(context).configuration.routes;

  for (final route in routes) {
    if (route is GoRoute && route.path == path && route.builder != null) {
      return route.builder!(context, state);
    }
    if (route is ShellRoute) {
      for (final child in route.routes.whereType<GoRoute>()) {
        if (child.path == path && child.builder != null) {
          return MainTabShell(
            location: path,
            child: child.builder!(context, state),
          );
        }
      }
    }
  }
  return const ColoredBox(color: AppColors.dark);
}
