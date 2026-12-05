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
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/discover/ds-01');
    expect(find.text('Ava, 27'), findsOneWidget);

    const tabs = {
      'Likes': '/likes',
      'Chat': '/chat',
      'Communities': '/communities',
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
    };
    for (final screen in headers.entries) {
      router.go('/discover/ds-${screen.key}');
      await tester.pumpAndSettle();
      expect(find.text(screen.value), findsWidgets);
      expect(tester.takeException(), isNull, reason: screen.value);
    }

    router.go('/discover/ds-03');
    await tester.pumpAndSettle();
    final likeButton = find.byTooltip('Like');
    await tester.ensureVisible(likeButton);
    await tester.tap(likeButton);
    await tester.pumpAndSettle();
    expect(container.read(discoverProvider).liked, contains('person-1'));
    expect(find.text('Zara, 29'), findsNothing);

    await tester.tap(find.text('Likes').last);
    await tester.pumpAndSettle();
    expect(find.text('Liked by you'), findsOneWidget);
  });

  test(
    'second look restores passes while retaining likes and hidden profiles',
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

      session.secondLook();
      final restored = container
          .read(discoverPoolProvider)
          .map((profile) => profile.person.id);
      expect(restored, contains(passed));
      expect(restored, isNot(contains(liked)));
      expect(restored, isNot(contains(hidden)));
    },
  );
}
