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
import 'package:google_fonts/google_fonts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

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
    await tester.enterText(find.byKey(const ValueKey('otp-0')), '123456');
    await tester.tap(find.text('Verify code'));
    await tester.pumpAndSettle();
    expect(find.text('That code does not match. Use 481526.'), findsOneWidget);

    await tester.enterText(find.byKey(const ValueKey('otp-0')), '481526');
    await tester.tap(find.text('Verify code'));
    await tester.pumpAndSettle();
    expect(find.text('Quick human check'), findsOneWidget);
  });

  testWidgets(
    'every onboarding screen renders an action without an exception',
    (tester) async {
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
        expect(find.text(entry.value.title), findsOneWidget, reason: entry.key);
        expect(
          find.text(switch (entry.key) {
            'ON-02' => 'Invite redeem',
            'ON-03' => 'Done',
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
    await tap('Verify code');
    await type('What is 3 + 4?', '7');
    await tap('Check answer');
    await tap('Run demo check');
    await type('Birth date', '14/03/1997');
    await tap('Continue');
    await tap('Confirm');
    await tap('Check demo selfie');
    await tap('I have read and accept the updated terms');
    await tap('Accept updated terms');
    await tap('Save privacy choices');
    await tap('Dating');
    await tap('Continue');
    await tap('I agree to the house rules');
    await tap('Continue');
    await tap('Type my profile');
    await type('About me', 'Weekend market regular.');
    await type('Looking for', 'A serious relationship.');
    await type('My perfect Sunday', 'Coffee and a long walk.');
    await tap('Continue');
    await tap('Woman');
    await tap('Straight');
    await type('Pronouns', 'she/her');
    await tap('Save identity');
    await tap('Early bird');
    await tap('Open to it');
    await tap('Continue');
    await tap('Continue');
    expect(find.text('Choose 6 to 9 sample photos.'), findsOneWidget);
    for (var i = 1; i <= 6; i++) {
      await tap('Photo $i');
    }
    await tap('Continue');
    await tap('Help the host');
    await tap('See my result');
    await tap('Continue');
    await tap('No');
    await tap('Continue');
    await tap('Flexible');
    await tap('25 km');
    await tap('Continue');
    await tap('Preview my cards');
    await tap('Publish profile');

    expect(find.text('Your profile is live'), findsOneWidget);
    final answers = container.read(onboardingProvider);
    expect(answers['bio'], 'Weekend market regular.');
    expect(answers['zones'], 'Dating');
    expect(answers['photos']!.split('|'), hasLength(6));
    expect(answers['published'], 'yes');
  });

  testWidgets(
    'OTP advances, backspaces across cells, and accepts the completed code',
    (tester) async {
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
      await tester.tap(find.text('Verify code'));
      await tester.pumpAndSettle();
      expect(find.text('Quick human check'), findsOneWidget);
    },
  );
}
