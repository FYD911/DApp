import 'package:dating_to_marry/features/sheets/design_sheet.dart';
import 'package:dating_to_marry/app.dart';
import 'package:dating_to_marry/core/router/app_router.dart';
import 'package:dating_to_marry/core/theme/app_colors.dart';
import 'package:dating_to_marry/features/chats/chat_session.dart';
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
        '/chats/ch-04': 'Game',
        '/chats/ch-05': 'Chaperone',
        '/chats/ch-06': 'Match options',
        '/chats/ch-07': "It's a match",
        '/chats/ch-08': 'Media preview',
        '/chats/ch-09': 'Group call',
        '/chats/ch-10': 'Conversation settings',
        '/chats/ch-11': 'Expired match',
        '/chats/ch-12': 'AI coach panel',
        '/chats/ch-13': 'Protective warning',
        '/chats/ch-14': 'Match search',
        '/chats/ch-15': 'Archived chats',
        '/chats/ch-16': 'Team inbox',
        '/chats/ch-17': 'Unmatched',
        '/chats/ch-18': 'Chat export',
        '/chats/ch-19': 'Chat theme',
        '/chats/ch-20': 'New group chat',
        '/chats/ch-21': 'Reply queue',
        '/communities/cm-01': 'Communities home',
        '/communities/cm-02': 'Group page',
        '/communities/cm-03': 'Post or story composer',
        '/communities/cm-04': 'Stories viewer',
        '/communities/cm-05': 'Group chat',
        '/communities/cm-06': 'Voice room',
        '/communities/cm-07': 'Poll results',
        '/communities/cm-08': 'Host application',
        '/communities/cm-09': 'Join requests',
        '/communities/cm-10': 'Feed',
        '/communities/cm-11': 'Post detail and comments',
        '/communities/cm-12': 'Video feed',
        '/communities/cm-13': 'Custom feed builder',
        '/communities/cm-14': 'Topic page',
        '/communities/cm-15': 'Followers and requests',
        '/communities/cm-16': 'Saved posts and my posts',
        '/communities/cm-17': 'Feed settings',
        '/communities/cm-18': 'Feed activity',
        '/plans/pl-01': 'Plans & Events',
        '/plans/pl-02': 'Availability',
        '/plans/pl-03': 'Proposal',
        '/plans/pl-04': 'Plan detail',
        '/plans/pl-05': 'Post-date check-in',
        '/plans/pl-06': 'Events',
        '/plans/pl-07': 'Event booking',
        '/plans/pl-08': 'Group activity',
        '/plans/pl-09': 'Live voice round',
        '/plans/pl-10': 'Concierge introduction',
        '/plans/pl-11': 'Venue reservation status',
        '/plans/pl-12': 'Share and export preview',
        '/plans/pl-13': 'Dinner preferences',
        '/plans/pl-14': 'Event change',
        '/plans/pl-15': 'Ticket wallet',
        '/plans/pl-16': 'Post-event connections',
        '/plans/pl-17': 'Duo centre',
        '/plans/pl-18': 'Squad centre',
        '/plans/pl-19': 'Event guest list',
        '/plans/pl-20': 'Guest check-in',
        '/plans/pl-21': 'Event referral claim',
        '/plans/pl-22': 'Date spot ideas',
        '/plans/pl-23': 'Partner ticket listings',
        '/plans/pl-24': 'Refund request',
        '/plans/pl-25': 'Invite matches to event',
        '/plans/pl-26': 'Squad discover deck',
        '/plans/pl-27': 'Squad invite landing',
        '/profile/pr-01': 'Profile',
        '/profile/pr-02': 'Edit zone card',
        '/profile/pr-03': 'Voice intro and AI rebuild',
        '/profile/pr-04': 'Personality and deep test',
        '/profile/pr-05': 'Verification',
        '/profile/pr-06': 'Premium',
        '/profile/pr-07': 'Coach booking',
        '/profile/pr-08': 'Host dashboard entry',
        '/profile/pr-09': 'My answers',
        '/profile/pr-10': 'Wallet',
        '/profile/pr-11': 'Coach session',
        '/profile/pr-12': 'Photo prompts',
        '/profile/pr-13': 'Identity editor',
        '/profile/pr-14': 'Basics and lifestyle editor',
        '/profile/pr-15': 'Music and integrations',
        '/profile/pr-16': 'Profile link and sharing',
        '/profile/pr-17': 'Badges',
        '/profile/pr-18': 'Offers and free trial',
        '/profile/pr-19': 'Student verification',
        '/profile/pr-20': 'Year in review',
        '/profile/pr-21': 'Challenges and streaks',
        "/profile/pr-22": "Lifestyle photos and voice stories",
        "/profile/pr-23": "Prompt polls",
        "/profile/pr-24": "Video prompts",
        "/profile/pr-25": "Friend's Take",
        "/profile/pr-26": "Signals",
        "/profile/pr-27": "Date ideas",
        "/profile/pr-28": "Personality explorer",
        "/profile/pr-29": "Credit quests",
        "/profile/pr-30": "Photo insights",
        '/settings/st-01': 'Settings',
        '/settings/st-02': 'Privacy and visibility',
        '/settings/st-03': 'Zones',
        '/settings/st-04': 'Notifications',
        '/settings/st-05': 'AI settings',
        '/settings/st-06': 'Account',
        '/settings/st-07': 'Subscription',
        '/settings/st-08': 'Visibility preview',
        '/settings/st-09': 'Contact exclusion',
        '/settings/st-10': 'Discovery settings',
        '/settings/st-11': 'Export and deletion status',
        '/settings/st-12': 'Payment methods',
        '/settings/st-13': 'Travel and global mode',
        '/settings/st-14': 'Login and security',
        '/settings/st-15': 'App preferences',
        '/settings/st-16': 'Pause or delete',
        '/settings/st-17': 'Friends in common',
        '/settings/st-18': 'App lock',
        '/settings/st-19': 'Language',
        '/settings/st-20': 'Tutorials',
        '/safety/sf-01': 'Safety Centre',
        '/safety/sf-02': 'Report',
        '/safety/sf-03': 'Blocked list',
        '/safety/sf-04': 'Report status and appeals',
        '/safety/sf-05': 'Trusted contacts',
        '/safety/sf-06': 'Re-verification',
        '/safety/sf-07': 'Account limits',
        '/safety/sf-08': 'Help and support',
        '/safety/sf-09': 'Report closed connection',
        '/safety/sf-10': 'Biometric data',
        '/safety/sf-11': 'Safety quiz',
        '/safety/sf-12': 'Emergency partner',
        '/safety/sf-13': 'Traveler alert',
        '/safety/sf-14': 'Policy warning',
        '/safety/sf-15': 'Hidden words',
        '/safety/sf-16': 'Content removed',
        '/safety/sf-17': 'Support chat',
        '/marriage/mr-01': 'Marriage profile',
        '/marriage/mr-02': 'Photo privacy',
        '/marriage/mr-03': 'Next step request',
        '/marriage/mr-04': 'Family introduction setup',
        '/marriage/mr-05': 'Marriage preferences',
        '/marriage/mr-06': 'Profile helper invite',
        '/marriage/mr-07': 'Helper suggestions',
        '/marriage/mr-08': 'Shortlist',
        '/marriage/mr-09': 'Family call',
        '/marriage/mr-10': 'Chaperone approval',
        '/marriage/mr-11': 'Timed photo reveal',
        '/family/fg-01': 'Guest invite',
        '/family/fg-02': 'Family introduction',
        '/helper/hp-01': 'Helper invite',
        '/helper/hp-02': 'Suggest edits',
        '/coaching/co-01': 'Coaching',
        '/coaching/co-02': 'Week roadmap',
        '/coaching/co-03': 'Values and strengths picker',
        '/coaching/co-04': 'Coaching quiz',
        '/coaching/co-05': 'Reflection',
        '/coaching/co-06': 'Skill card deck',
        '/coaching/co-07': 'Action task tracker',
        '/coaching/co-08': 'Conversation prompts',
        '/coaching/co-09': 'Repair phrases',
        '/coaching/co-10': 'Week complete',
        '/coaching/co-11': 'Connection Blueprint',
        '/coaching/co-12': 'Weekly insights',
        '/coaching/co-13': 'Skill card reader',
        '/coaching/co-14': 'Weekly nudge',
        '/coaching/co-15': 'Expert guides',
        '/host/ht-01': 'Host dashboard',
        '/host/ht-02': 'Create or edit event',
        '/host/ht-03': 'Check-in and rounds',
        '/host/ht-04': 'Group moderation',
        '/host/ht-05': 'Voice room controls',
        '/host/ht-06': 'Event changes',
        '/host/ht-07': 'Payouts',
        '/host/ht-08': 'Group setup and members',
        '/host/ht-09': 'Organisation profile',
        '/host/ht-10': 'Refund requests',
        '/venue/vp-01': 'Reservation requests',
        '/venue/vp-02': 'Venue updates',
        '/notifications/nt-01': 'Notifications',
        '/family/fg-03': 'Chaperone view',
      };
      for (final entry in routes.entries) {
        router.go(entry.key);
        await tester.pumpAndSettle();
        expect(find.text(entry.value), findsWidgets);
        final nav = tester
            .widget<Scaffold>(find.byType(Scaffold))
            .bottomNavigationBar;
        if (entry.key == '/likes/lk-01' ||
            entry.key == '/chats/ch-01' ||
            entry.key == '/coaching/co-01' ||
            entry.key == '/plans/pl-01' ||
            entry.key == '/profile/pr-01') {
          expect(nav, isNotNull);
          expect(tester.getTopLeft(find.byWidget(nav!)).dy, 764);
          expect(find.bySemanticsLabel('Back'), findsNothing);
          expect(
            tester
                .widget<Text>(
                  find
                      .text(entry.key == '/plans/pl-01' ? 'Plans' : entry.value)
                      .last,
                )
                .style
                ?.color,
            AppColors.hot,
          );
          expect(find.byTooltip('Back'), findsNothing);
        } else {
          expect(nav, isNull);
          expect(find.byTooltip('Back'), findsOneWidget);
          final footerBand = find.byWidgetPredicate(
            (widget) => widget is ColoredBox && widget.color == AppColors.dark,
          );
          if (entry.key.startsWith('/chats/') ||
              entry.key.startsWith('/communities/') ||
              entry.key == '/profile/pr-27' ||
              entry.key == '/profile/pr-10' ||
              entry.key == '/profile/pr-16' ||
              entry.key == '/settings/st-02' ||
              entry.key == '/settings/st-03' ||
              (entry.key.startsWith('/plans/') &&
                  !const [
                    '/plans/pl-08',
                    '/plans/pl-17',
                    '/plans/pl-18',
                    '/plans/pl-26',
                    '/plans/pl-27',
                  ].contains(entry.key))) {
            expect(footerBand, findsOneWidget);
            expect(tester.getSize(footerBand).width, 390);
            expect(tester.getBottomLeft(footerBand).dy, 844);
            if (entry.key == '/chats/ch-03') {
              expect(tester.getTopLeft(footerBand).dy, 766);
            }
          } else {
            expect(footerBand, findsNothing);
          }
        }
        expect(find.text('Opens pop-ups (prototype note)'), findsNothing);
        expect(
          find.text(entry.key.split('/').last.toUpperCase()),
          findsNothing,
        );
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
      await tester.tap(find.text('Decline'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Send'), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('You: See you at the market!'), findsOneWidget);

      await tester.tap(find.text('Search'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Chloe');
      await tester.pumpAndSettle();
      expect(find.text('Ava, 27'), findsNothing);
      expect(find.text('Chloe, 27'), findsOneWidget);
      await tester.tap(find.text('Archived chats'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unarchive').first);
      await tester.pumpAndSettle();
      expect(
        container.read(demoArchivedThreadsProvider),
        isNot(contains('person-5')),
      );
      expect(find.text('Sofia, 25'), findsOneWidget);
      await tester.tap(find.text('Reply queue'));
      await tester.pumpAndSettle();
      expect(find.text('Reply queue: 6 of 8'), findsOneWidget);
      expect(find.text('Ava, 27'), findsNothing);

      for (var index = 1; index <= 30; index++) {
        final id = index.toString().padLeft(2, '0');
        router.go('/sheets/sh-$id');
        await tester.pumpAndSettle();
        expect(find.byType(DesignSheet), findsOneWidget, reason: 'SH-$id');
        expect(tester.takeException(), isNull, reason: 'SH-$id');
      }

      router.go('/chats/ch-20');
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Weekend hikes');
      await tester.tap(find.text('Group chat'));
      await tester.pumpAndSettle();
      expect(find.text('Weekend hikes · 3 members'), findsOneWidget);

      router.go('/communities/cm-01');
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'books');
      await tester.pumpAndSettle();
      expect(find.text('Melbourne Hikers'), findsNothing);
      await tester.tap(find.text('Inner North Book Club'));
      await tester.pumpAndSettle();
      expect(find.text('380 members · Host: Noah'), findsOneWidget);

      router.go('/plans/pl-03');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sun 8 Dec, 11:00'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Plan detail'));
      await tester.pumpAndSettle();
      expect(find.text('Albert Park Lake'), findsOneWidget);

      router.go('/plans/pl-07');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Booking confirmed or waitlisted'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('See ticket'));
      await tester.pumpAndSettle();
      expect(find.text('Ticket wallet'), findsOneWidget);
      expect(
        find.bySemanticsLabel('Demo ticket QR code for seat 4'),
        findsOneWidget,
      );

      router.go('/profile/pr-13');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Pronouns'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'they/them');
      await tester.tap(find.text('Hidden').last);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('they/them'), findsOneWidget);
      expect(find.text('Hidden'), findsNWidgets(2));

      router.go('/plans/pl-20');
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).at(0), 'Zara');
      await tester.enterText(find.byType(TextField).at(1), 'DTM-4421');
      await tester.tap(find.text('Event referral claim'));
      await tester.pumpAndSettle();
      expect(find.text('MIA-FITZ-12'), findsOneWidget);

      router.go('/settings/st-03');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Friendship'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Join'));
      await tester.pumpAndSettle();
      expect(find.text('Active'), findsNWidgets(3));

      router.go('/safety/sf-01');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Report someone'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextField),
        'Local report for this test',
      );
      await tester.tap(find.widgetWithText(TextButton, 'Block confirm'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Block'));
      await tester.pumpAndSettle();
      router.go('/safety/sf-04');
      await tester.pumpAndSettle();
      expect(find.text('Local report for this test'), findsOneWidget);

      for (final (path, designHeight) in [
        ('/discover/ds-09', 110),
        ('/discover/ds-25', 109),
        ('/discover/ds-26', 109),
      ]) {
        router.go(path);
        await tester.pumpAndSettle();
        final field = find.byType(TextField);
        expect(tester.getSize(field).height, designHeight);
        final style = tester.widget<TextField>(field).style!;
        expect(style.fontWeight, FontWeight.w600);
        expect(style.color, AppColors.text);
      }
    },
  );
}
