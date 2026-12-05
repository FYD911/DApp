import 'package:dating_to_marry/app.dart';
import 'package:dating_to_marry/core/router/app_router.dart';
import 'package:dating_to_marry/features/discover/discover_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('phone confirmation opens Discover and all tabs are reachable', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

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
    router.go('/onboarding/on-36');
    await tester.pumpAndSettle();
    expect(tester.getRect(find.widgetWithText(TextButton, 'Done')).bottom, 822);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/discover/ds-01');
    expect(find.text('Ava, 27'), findsOneWidget);

    const tabs = {
      'Likes': '/likes',
      'Chats': '/chat',
      'Coaching': '/coaching',
      'Plans': '/plans',
      'Profile': '/profile',
      'Discover': '/discover/ds-01',
    };
    for (final tab in tabs.entries) {
      await tester.tap(find.text(tab.key).last);
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, tab.value);
    }

    const headers = {
      '02': 'Mutual Pick',
      '03': 'Browse and swipe',
      '04': 'Profile',
      '05': 'Filters',
      '06': 'Empty pool',
      '07': 'Compatibility map',
      '08': 'Slow Mode',
      '09': 'Priority interest',
      '10': 'Pair or group introductions',
      '11': 'Explore spaces',
      '12': 'Space card stack',
      '13': 'Out of likes',
      '14': 'Second look',
      '15': 'Boost status and results',
      '16': 'Your Type and feedback',
      '17': 'Reset feed',
      '18': 'Crossed paths',
    };
    for (final screen in headers.entries) {
      router.go('/discover/ds-${screen.key}');
      await tester.pumpAndSettle();
      expect(find.text(screen.value), findsWidgets);
      expect(find.text('Chats'), findsNothing, reason: screen.value);
      expect(find.byTooltip('Back'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: screen.value);
    }

    router.go('/discover/ds-05');
    await tester.pumpAndSettle();
    expect(find.text('1,240 people'), findsOneWidget);
    expect(
      tester.getRect(find.widgetWithText(TextButton, 'AI search')).bottom,
      828,
    );

    router.go('/discover/ds-11');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Coffee date'));
    await tester.pumpAndSettle();
    expect(find.text('Space card stack'), findsOneWidget);
    expect(find.text('Coffee date space · 1.2k people'), findsOneWidget);
    await tester.tap(find.text('Join or leave a space'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Join space'));
    await tester.pumpAndSettle();
    expect(
      container.read(discoverProvider).joinedSpaces,
      contains('coffee-date'),
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    router.go('/discover/ds-09');
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(TextFormField)).height, closeTo(108, 4));
    await tester.tap(find.text('Priority interest confirm'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Send a Rose'));
    await tester.pumpAndSettle();
    expect(container.read(discoverProvider).roseRecipient, 'person-2');
    expect(find.text('You’ve used your free Rose this week.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    router.go('/discover/ds-06');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Second look'));
    await tester.pumpAndSettle();
    expect(find.text('Omar, 32'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Out of likes'));
    await tester.pumpAndSettle();
    expect(find.text('You are out of likes'), findsOneWidget);
    expect(find.text('Chats'), findsNothing);

    router.go('/discover/ds-03');
    await tester.pumpAndSettle();
    final likeButton = find.byTooltip('Like');
    await tester.ensureVisible(likeButton);
    await tester.tap(likeButton);
    await tester.pumpAndSettle();
    expect(container.read(discoverProvider).liked, contains('person-1'));
    expect(find.text('Zara, 29'), findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Likes').last);
    await tester.pumpAndSettle();
    expect(find.text('Liked by you'), findsOneWidget);
  });

  test(
    'feed reset clears passes, retains likes and hidden profiles, and has a cooldown',
    () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final session = container.read(discoverProvider.notifier);
      final original = container.read(discoverPoolProvider);
      final passed = original[0].person.id;
      final liked = original[1].person.id;
      final hidden = original[2].person.id;

      session.pass(passed);
      session.like(liked);
      session.hide(hidden);
      expect(
        container
            .read(discoverPoolProvider)
            .map((profile) => profile.person.id),
        isNot(contains(passed)),
      );

      final now = DateTime.utc(2026, 12, 5);
      expect(session.resetFeed(now), isTrue);
      final restored = container
          .read(discoverPoolProvider)
          .map((profile) => profile.person.id);
      expect(restored, contains(passed));
      expect(restored, isNot(contains(liked)));
      expect(restored, isNot(contains(hidden)));
      session.pass(passed);
      expect(session.resetFeed(now.add(const Duration(days: 29))), isFalse);
      expect(container.read(discoverProvider).passed, contains(passed));
      expect(session.resetFeed(now.add(const Duration(days: 30))), isTrue);
    },
  );
}
