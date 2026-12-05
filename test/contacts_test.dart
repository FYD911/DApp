import 'package:dating_to_marry/app.dart';
import 'package:dating_to_marry/core/router/app_router.dart';
import 'package:dating_to_marry/core/theme/app_colors.dart';
import 'package:dating_to_marry/features/likes/likes_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'contact roots show active tabs and pushed routes hide navigation',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );

      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const DatingToMarryApp(),
        ),
      );
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();

      final router = container.read(routerProvider);
      const routes = {
        '/likes/lk-01': 'Likes',
        '/likes/lk-02': 'Like detail',
        '/likes/lk-03': 'Sent and pending',
        '/likes/lk-04': 'Connections',
        '/likes/lk-05': 'Likes filters and sort',
        '/likes/lk-06': 'Free likes reveal',
        '/likes/lk-07': 'Secret Admirer',
        '/likes/lk-08': 'Maybe list',
        '/likes/lk-09': 'Hidden likes',
        '/chats/ch-01': 'Chats',
        '/chats/ch-02': 'Chat',
        '/chats/ch-03': 'Call',
      };
      for (final entry in routes.entries) {
        router.go(entry.key);
        await tester.pumpAndSettle();
        expect(find.text(entry.value), findsWidgets);
        final nav = tester
            .widget<Scaffold>(find.byType(Scaffold))
            .bottomNavigationBar;
        if (entry.key.endsWith('-01')) {
          expect(nav, isNotNull);
          expect(
            tester.widget<Text>(find.text(entry.value).last).style?.color,
            AppColors.hot,
          );
          expect(find.byTooltip('Back'), findsNothing);
        } else {
          expect(nav, isNull);
          expect(find.byTooltip('Back'), findsOneWidget);
        }
        expect(tester.takeException(), isNull, reason: entry.key);
      }

      router.go('/likes/lk-01');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ava, 27'));
      await tester.pumpAndSettle();
      final report = find.text('Report this like');
      await tester.ensureVisible(report);
      await tester.tap(report);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Report and hide'));
      await tester.pumpAndSettle();
      expect(
        container.read(hiddenLikesProvider)['person-0'],
        'Hidden: reported',
      );
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      router.go('/chats/ch-01');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ava, 27'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'See you at the market!');
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Send'));
      await tester.pumpAndSettle();
      expect(find.text('See you at the market!'), findsOneWidget);
      final call = find.text('Call');
      await tester.ensureVisible(call);
      await tester.tap(call);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Mute'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Unmute'), findsOneWidget);
      await tester.tap(find.byTooltip('End call'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Send'), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('You: See you at the market!'), findsOneWidget);

      for (final path in [
        '/discover/ds-09',
        '/discover/ds-25',
        '/discover/ds-26',
      ]) {
        router.go(path);
        await tester.pumpAndSettle();
        final field = find.byType(TextField);
        expect(tester.getSize(field).height, 109);
        final style = tester.widget<TextField>(field).style!;
        expect(style.fontWeight, FontWeight.w600);
        expect(style.color, AppColors.text);
      }
    },
  );
}
