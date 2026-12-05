import 'package:dating_to_marry/app.dart';
import 'package:dating_to_marry/core/router/app_router.dart';
import 'package:dating_to_marry/core/widgets/design_widgets.dart';
import 'package:dating_to_marry/data/mock/onboarding_catalog.dart';
import 'package:dating_to_marry/data/models/onboarding_models.dart';
import 'package:dating_to_marry/data/repositories/mock_repository.dart';
import 'package:dating_to_marry/features/onboarding/onboarding_validation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void _reduceMotion(WidgetTester tester) {
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all 36 onboarding routes are linked from welcome', () {
    final visited = <String>{};
    void walk(String id) {
      final screen = onboardingScreens[id];
      if (screen == null || !visited.add(id)) return;
      walk(screen.next);
      screen.alternatives.values.forEach(walk);
    }

    walk('ON-01');
    expect(visited, unorderedEquals(onboardingScreens.keys));
    expect(visited.length, 36);
  });

  test('birth date, OTP and phone checks reject invalid input', () {
    final repo = MockRepository();
    final today = DateTime(2026, 12, 5);
    String? check(AnswerKind kind, String value) => validateAnswer(
      OnboardingField('test', 'Test', kind),
      value,
      repo,
      today: today,
    );

    expect(check(AnswerKind.birthDate, '31/02/1996'), isNotNull);
    expect(check(AnswerKind.birthDate, '06/12/2008'), isNotNull);
    expect(check(AnswerKind.birthDate, '05/12/2008'), isNull);
    expect(check(AnswerKind.otp, '123456'), isNotNull);
    expect(check(AnswerKind.otp, '481526'), isNull);
    expect(check(AnswerKind.phone, '123------'), isNotNull);
    expect(check(AnswerKind.phone, '+61 412 345 678'), isNull);
    expect(repo.profiles.length, 20);
  });

  testWidgets('signup validates phone and OTP, then reaches the human check', (
    tester,
  ) async {
    _reduceMotion(tester);
    await tester.pumpWidget(const ProviderScope(child: DatingToMarryApp()));
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'Melbourne');
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue with phone'));
    await tester.pumpAndSettle();
    expect(find.text('Complete phone number to continue.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField), '+61 412 345 678');
    await tester.tap(find.text('Continue with phone'));
    await tester.pumpAndSettle();
    expect(
      find.text('We sent a 6-digit code to +61 412 345 678.'),
      findsOneWidget,
    );
    expect(find.text('Verify code'), findsNothing);
    await tester.enterText(find.byKey(const ValueKey('otp-0')), '123456');
    await tester.pumpAndSettle();
    expect(find.text('That code does not match. Use 481526.'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('otp-0')), '481526');
    await tester.pumpAndSettle();
    expect(find.text('Quick human check'), findsOneWidget);
  });

  testWidgets(
    'every onboarding screen renders an action without an exception',
    (tester) async {
      _reduceMotion(tester);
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
      for (final entry in onboardingScreens.entries) {
        router.go(onboardingPath(entry.key));
        await tester.pumpAndSettle();
        expect(
          find.text(switch (entry.key) {
            'ON-07' => "When's your birthday?",
            'ON-10' => 'AI voice interview',
            'ON-18' => 'Typed profile builder',
            _ => entry.value.title,
          }),
          findsOneWidget,
          reason: entry.key,
        );
        expect(
          find.text(switch (entry.key) {
            'ON-02' => 'Invite redeem',
            'ON-03' => 'Done',
            'ON-05' => "Didn't get the code?",
            'ON-07' => 'Birth date confirm',
            'ON-08' => 'Check pending or failed',
            'ON-09' => 'House rules',
            'ON-10' => 'Profile draft review',
            'ON-11' => 'Identity',
            'ON-12' => 'Personality quiz',
            'ON-13' => 'Personality result',
            'ON-14' => 'Invite friends',
            'ON-15' => 'Done',
            'ON-16' => 'Voice consent',
            'ON-17' => 'AI voice interview',
            'ON-18' => 'Coach booking',
            'ON-19' => 'Updated terms',
            'ON-20' => 'Profile build choice',
            'ON-21' => 'Device check',
            'ON-22' => 'Age check',
            'ON-23' => 'New-device approval',
            'ON-24' => 'Privacy and consent centre',
            'ON-25' || 'ON-27' => 'Done',
            'ON-26' => 'Basics and lifestyle',
            'ON-28' => 'Duplicate account',
            'ON-29' => 'Required details gate',
            'ON-30' => 'Show: Offline',
            'ON-31' => 'Preview and publish',
            'ON-32' => 'Still your number?',
            'ON-33' => 'Service outage',
            'ON-34' => 'Dating background',
            'ON-35' => 'Preferences',
            'ON-36' => 'Done',
            'ON-06' => 'Passkey setup',
            _ => entry.value.action,
          }),
          findsOneWidget,
          reason: entry.key,
        );
        expect(tester.takeException(), isNull, reason: entry.key);
      }
    },
  );

  testWidgets('typed signup is publishable with a complete local profile', (
    tester,
  ) async {
    _reduceMotion(tester);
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

    Future<void> tap(String label) async {
      final target = find.text(label).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    Future<void> type(String label, String value) async {
      final field =
          find
              .ancestor(
                of: find.text(label),
                matching: find.byType(DesignField),
              )
              .evaluate()
              .isNotEmpty
          ? find.descendant(
              of: find.ancestor(
                of: find.text(label),
                matching: find.byType(DesignField),
              ),
              matching: find.byType(TextFormField),
            )
          : find.widgetWithText(TextFormField, label);
      await tester.ensureVisible(field);
      await tester.enterText(field, value);
    }

    await type('Your city', 'Melbourne');
    await tap('Get started');
    await type('Phone number', '+61 412 345 678');
    await tap('Continue with phone');
    await tester.enterText(find.byKey(const ValueKey('otp-0')), '481526');
    await tester.pumpAndSettle();
    await type('What is 3 + 4?', '7');
    await tap('Device check');
    await tap('Age check');
    await type('Day', '31');
    await type('Month', '02');
    await type('Year', '1997');
    await tap('Birth date confirm');
    expect(find.text('Enter a valid date of birth.'), findsOneWidget);
    await type('Day', '14');
    await type('Month', '03');
    await tap('Birth date confirm');
    await tap('Confirm');
    await tap('Check demo selfie');
    await tap('Privacy and consent centre');
    await tap('Accept updated terms');
    await tap('Marketing emails');
    await tap('Done');
    expect(container.read(onboardingProvider)['marketing'], 'yes');
    await tap('Serious & Marriage');
    await tap('House rules');
    await tap('Profile build choice');
    await tap('I agree to the house rules');
    await tap('Typed profile builder');
    await type('About me', 'Weekend market regular.');
    await type('Looking for', 'A serious relationship.');
    await type('My perfect Sunday', 'Coffee and a long walk.');
    await tap('Continue');
    await tap('Woman');
    await type('Pronouns', 'she/her');
    await tap('Basics and lifestyle');
    expect(container.read(onboardingProvider)['orientation'], 'Straight');
    await tap('Done');
    expect(container.read(onboardingProvider)['height'], '168 cm');
    await tap('Personality quiz');
    expect(find.text('Choose 6 to 9 sample photos.'), findsOneWidget);
    for (final (index, name) in [(5, 'Noah'), (6, 'Mia')]) {
      final slot = find.bySemanticsLabel('Add photo $index');
      await tester.ensureVisible(slot);
      await tester.tap(slot);
      await tester.pumpAndSettle();
      await tap(name);
    }
    await tap('Personality quiz');
    await tap('Help the host');
    await tap('Personality result');
    await tap('Dating background');
    await tap('Never');
    await tap('Preferences');
    await tap('Distance');
    await tap('Within 50 km');
    await tap('Flexible');
    await tap('Save');
    await tap('Invite friends');
    await tap('Preview and publish');
    await tap('Done');

    expect(find.text('Your profile is live'), findsOneWidget);
    final answers = container.read(onboardingProvider);
    expect(answers['bio'], 'Weekend market regular.');
    expect(answers['zones'], 'Dating');
    expect(answers['photos']!.split('|'), hasLength(6));
    expect(answers['published'], 'yes');
    expect(answers['publishedZones'], 'Dating');
    expect(answers['pref-distance'], 'Within 50 km');
    expect(answers['pref-distance-mode'], 'Strict');
  });

  testWidgets(
    'OTP advances, backspaces across cells, and accepts the completed code',
    (tester) async {
      _reduceMotion(tester);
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
      container.read(routerProvider).go(onboardingPath('ON-05'));
      await tester.pumpAndSettle();
      Finder digit(int index) => find.byKey(ValueKey('otp-$index'));
      expect(find.byType(TextField), findsNWidgets(6));

      await tester.enterText(digit(0), '4');
      await tester.pump();
      expect(tester.widget<TextField>(digit(1)).focusNode!.hasFocus, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
      await tester.pump();
      expect(tester.widget<TextField>(digit(0)).focusNode!.hasFocus, isTrue);
      expect(tester.widget<TextField>(digit(0)).controller!.text, '\u200b');

      await tester.enterText(digit(0), '4');
      await tester.pump();
      // A mobile keyboard deletes the invisible character in the empty next box.
      tester.testTextInput.updateEditingValue(const TextEditingValue());
      await tester.pump();
      expect(tester.widget<TextField>(digit(0)).focusNode!.hasFocus, isTrue);
      for (final (index, value) in '481526'.split('').indexed) {
        await tester.enterText(digit(index), value);
        await tester.pump();
      }
      await tester.pumpAndSettle();
      expect(find.text('Quick human check'), findsOneWidget);
    },
  );

  testWidgets('voice controls and draft card actions update session state', (
    tester,
  ) async {
    _reduceMotion(tester);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const DatingToMarryApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    container.read(routerProvider).go(onboardingPath('ON-10'));
    await tester.pumpAndSettle();

    Future<void> tap(Finder target) async {
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tap(find.text('Pause'));
    expect(find.text('Paused'), findsOneWidget);
    await tap(find.text('Resume'));
    expect(find.text('Listening…'), findsOneWidget);
    await tap(find.text('Type instead'));
    await tester.enterText(find.byType(TextField), 'Coffee by the bay.');
    await tap(find.text('Save'));
    await tap(find.text('Profile draft review'));
    expect(find.text('Coffee by the bay.'), findsOneWidget);

    await tap(find.text('Reject').first);
    await tap(find.text('Identity'));
    expect(
      find.text('Complete each draft card before continuing.'),
      findsOneWidget,
    );
    await tap(find.text('Regenerate').first);
    await tap(find.text('Edit').first);
    await tester.enterText(
      find.byType(TextField),
      'Live music and long walks.',
    );
    await tap(find.text('Save'));
    await tap(find.text('Identity'));
    expect(
      container.read(onboardingProvider)['bio'],
      'Live music and long walks.',
    );
    expect(container.read(onboardingProvider)['sunday'], 'Coffee by the bay.');
  });

  testWidgets('waves drift and an invalid OTP shakes the boxes', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const DatingToMarryApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(milliseconds: 600));
    container.read(routerProvider).go(onboardingPath('ON-05'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    final wave = find
        .descendant(
          of: find.byType(DesignBackdrop),
          matching: find.byType(Transform),
        )
        .first;
    final first = tester.widget<Transform>(wave).transform.getTranslation();
    await tester.pump(const Duration(seconds: 1));
    final second = tester.widget<Transform>(wave).transform.getTranslation();
    expect(second, isNot(first));

    final box = find.byKey(const ValueKey('otp-0'));
    final before = tester.getTopLeft(box).dx;
    await tester.enterText(box, '123456');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    expect(tester.getTopLeft(box).dx, isNot(before));
    expect(find.text('That code does not match. Use 481526.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('profile choices enforce consent and save a demo coach booking', (
    tester,
  ) async {
    _reduceMotion(tester);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const DatingToMarryApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    container.read(routerProvider).go(onboardingPath('ON-16'));
    await tester.pumpAndSettle();

    Future<void> tap(String text) async {
      final target = find.text(text).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tap('Human coach');
    await tap('Coach booking');
    await tap('Tuesday at 6 pm');
    await tap('OK');
    expect(
      container.read(onboardingProvider)['coachBooking'],
      'Tuesday at 6 pm',
    );
    await tap('Voice consent');
    await tap('AI voice interview');
    expect(find.text('Agree to voice processing to continue.'), findsOneWidget);
    await tap('I agree to voice processing');
    await tap('AI voice interview');
    expect(container.read(onboardingProvider)['voice'], 'yes');
    expect(find.text('Listening…'), findsOneWidget);
  });

  testWidgets(
    'page headings and card labels use different Jakarta typography',
    (tester) async {
      _reduceMotion(tester);
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const DatingToMarryApp(),
        ),
      );
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();

      final router = container.read(routerProvider);
      for (final (id, label) in [
        ('ON-13', 'Talk deeply with one or two'),
        ('ON-14', 'Dealbreakers'),
        ('ON-16', 'Talk to our AI'),
        ('ON-17', 'Audio is deleted'),
      ]) {
        router.go(onboardingPath(id));
        await tester.pumpAndSettle();
        final text = tester.widget<Text>(find.text(label));
        expect(text.style!.letterSpacing, 0, reason: label);
        expect(text.style!.fontVariations!.single.value, 600, reason: label);
        final heading = tester.widget<Text>(
          find
              .descendant(
                of: find.byType(DesignHeading),
                matching: find.byType(Text),
              )
              .first,
        );
        expect(heading.style!.letterSpacing, -.9, reason: id);
        expect(heading.style!.fontVariations!.single.value, 730, reason: id);
      }
    },
  );

  testWidgets('selfie review and passkey choices stay in demo state', (
    tester,
  ) async {
    _reduceMotion(tester);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const DatingToMarryApp(),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    Future<void> tap(String label) async {
      final target = find.text(label).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    final router = container.read(routerProvider);
    router.go(onboardingPath('ON-19'));
    await tester.pumpAndSettle();
    await tap('Ask for a person to review');
    await tap('Save demo request');
    expect(find.text('Demo review request saved.'), findsOneWidget);
    expect(container.read(onboardingProvider)['selfieReview'], 'pending');

    await tap('Updated terms');
    await tap('Read the full terms');
    expect(find.text('Updated demo terms'), findsOneWidget);
    await tap('Close');
    expect(container.read(onboardingProvider)['terms'], isNull);
    await tap('Privacy and consent centre');
    await tap('Accept updated terms');
    expect(container.read(onboardingProvider)['terms'], 'yes');

    router.go(onboardingPath('ON-23'));
    await tester.pumpAndSettle();
    await tap('New-device approval');
    await tap('Skip passkey');
    expect(container.read(onboardingProvider)['passkey'], 'skipped');
    expect(find.text('New phone detected'), findsOneWidget);
  });
}
