import '../../features/sheets/sheet_routes.dart';
import '../../features/host/screens/host_operations_screens.dart';
import '../../features/venue/screens/venue_partner_screen.dart';
import '../../features/notifications/screens/notification_screen.dart';
import '../../features/coaching/screens/coaching_insight_screens.dart';
import '../../features/host/screens/host_event_screens.dart';
import '../../features/coaching/screens/coaching_week_screens.dart';
import '../../features/helper/screens/helper_screens.dart';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/mock/onboarding_catalog.dart';
import '../../features/safety/screens/sf_01_home_screen.dart';
import '../../features/safety/screens/safety_support_screens.dart';
import '../../features/marriage/screens/marriage_family_screens.dart';
import '../../features/family/screens/family_guest_screens.dart';
import '../../features/marriage/screens/marriage_profile_screens.dart';
import '../../features/safety/screens/safety_report_screens.dart';
import '../../features/settings/screens/st_12_payment_screen.dart';
import '../../features/settings/screens/st_13_travel_screen.dart';
import '../../features/settings/screens/st_14_security_screen.dart';
import '../../features/settings/screens/st_15_preferences_screen.dart';
import '../../features/settings/screens/st_16_pause_delete_screen.dart';
import '../../features/settings/screens/st_17_mutual_friends_screen.dart';
import '../../features/settings/screens/st_18_app_lock_screen.dart';
import '../../features/settings/screens/st_19_language_screen.dart';
import '../../features/settings/screens/st_20_tutorials_screen.dart';
import '../../features/settings/screens/st_02_privacy_screen.dart';
import '../../features/settings/screens/st_03_zones_screen.dart';
import '../../features/settings/screens/st_04_notifications_screen.dart';
import '../../features/settings/screens/st_05_ai_screen.dart';
import '../../features/settings/screens/st_06_account_screen.dart';
import '../../features/settings/screens/st_07_subscription_screen.dart';
import '../../features/settings/screens/st_08_visibility_preview_screen.dart';
import '../../features/settings/screens/st_09_contact_exclusion_screen.dart';
import '../../features/settings/screens/st_10_discovery_screen.dart';
import '../../features/settings/screens/st_11_data_export_screen.dart';
import '../../features/settings/screens/st_01_home_screen.dart';
import '../../features/profile/screens/pr_22_lifestyle_photos_screen.dart';
import '../../features/profile/screens/pr_23_polls_screen.dart';
import '../../features/profile/screens/pr_24_video_prompts_screen.dart';
import '../../features/profile/screens/pr_25_friend_take_screen.dart';
import '../../features/profile/screens/pr_26_signals_screen.dart';
import '../../features/profile/screens/pr_27_date_ideas_screen.dart';
import '../../features/profile/screens/pr_28_personality_explorer_screen.dart';
import '../../features/profile/screens/pr_29_credit_quests_screen.dart';
import '../../features/profile/screens/pr_30_photo_insights_screen.dart';
import '../../features/profile/screens/pr_12_photo_prompts_screen.dart';
import '../../features/profile/screens/pr_13_identity_screen.dart';
import '../../features/profile/screens/pr_14_basics_screen.dart';
import '../../features/profile/screens/pr_15_music_screen.dart';
import '../../features/profile/screens/pr_16_sharing_screen.dart';
import '../../features/profile/screens/pr_17_badges_screen.dart';
import '../../features/profile/screens/pr_18_offers_screen.dart';
import '../../features/profile/screens/pr_19_student_screen.dart';
import '../../features/profile/screens/pr_20_year_review_screen.dart';
import '../../features/profile/screens/pr_21_challenges_screen.dart';
import '../../features/profile/screens/pr_02_zone_editor_screen.dart';
import '../../features/profile/screens/pr_03_voice_ai_screen.dart';
import '../../features/profile/screens/pr_04_personality_screen.dart';
import '../../features/profile/screens/pr_05_verification_screen.dart';
import '../../features/profile/screens/pr_06_premium_screen.dart';
import '../../features/profile/screens/pr_07_coach_booking_screen.dart';
import '../../features/profile/screens/pr_08_host_entry_screen.dart';
import '../../features/profile/screens/pr_09_answers_screen.dart';
import '../../features/profile/screens/pr_10_wallet_screen.dart';
import '../../features/profile/screens/pr_11_coach_session_screen.dart';
import '../../features/profile/screens/pr_01_home_screen.dart';
import '../../features/plans/screens/pl_19_guest_list_screen.dart';
import '../../features/plans/screens/pl_20_guest_check_in_screen.dart';
import '../../features/plans/screens/pl_21_referral_screen.dart';
import '../../features/plans/screens/pl_22_date_spots_screen.dart';
import '../../features/plans/screens/pl_23_partner_tickets_screen.dart';
import '../../features/plans/screens/pl_24_refund_screen.dart';
import '../../features/plans/screens/pl_25_event_invites_screen.dart';
import '../../features/plans/screens/pl_26_squad_discovery_screen.dart';
import '../../features/plans/screens/pl_27_squad_invite_screen.dart';
import '../../features/plans/screens/pl_09_live_round_screen.dart';
import '../../features/plans/screens/pl_10_concierge_screen.dart';
import '../../features/plans/screens/pl_11_reservation_screen.dart';
import '../../features/plans/screens/pl_12_share_preview_screen.dart';
import '../../features/plans/screens/pl_13_dinner_preferences_screen.dart';
import '../../features/plans/screens/pl_14_event_change_screen.dart';
import '../../features/plans/screens/pl_15_tickets_screen.dart';
import '../../features/plans/screens/pl_16_connections_screen.dart';
import '../../features/plans/screens/pl_17_duo_screen.dart';
import '../../features/plans/screens/pl_18_squad_screen.dart';
import '../../features/plans/screens/pl_01_home_screen.dart';
import '../../features/plans/screens/pl_02_availability_screen.dart';
import '../../features/plans/screens/pl_03_proposal_screen.dart';
import '../../features/plans/screens/pl_04_detail_screen.dart';
import '../../features/plans/screens/pl_05_check_in_screen.dart';
import '../../features/plans/screens/pl_06_events_screen.dart';
import '../../features/plans/screens/pl_07_booking_screen.dart';
import '../../features/plans/screens/pl_08_group_activity_screen.dart';
import '../../features/communities/screens/cm_17_feed_settings_screen.dart';
import '../../features/communities/screens/cm_18_activity_screen.dart';
import '../../features/communities/screens/cm_07_poll_results_screen.dart';
import '../../features/communities/screens/cm_08_host_application_screen.dart';
import '../../features/communities/screens/cm_09_join_requests_screen.dart';
import '../../features/communities/screens/cm_10_feed_screen.dart';
import '../../features/communities/screens/cm_11_post_detail_screen.dart';
import '../../features/communities/screens/cm_12_video_feed_screen.dart';
import '../../features/communities/screens/cm_13_feed_builder_screen.dart';
import '../../features/communities/screens/cm_14_topic_screen.dart';
import '../../features/communities/screens/cm_15_followers_screen.dart';
import '../../features/communities/screens/cm_16_saved_posts_screen.dart';
import '../../features/likes/screens/lk_01_likes_screen.dart';
import '../../features/likes/screens/lk_02_detail_screen.dart';
import '../../features/likes/screens/lk_03_sent_screen.dart';
import '../../features/likes/screens/lk_04_connections_screen.dart';
import '../../features/likes/screens/lk_05_filters_screen.dart';
import '../../features/likes/screens/lk_06_free_reveal_screen.dart';
import '../../features/likes/screens/lk_07_secret_admirer_screen.dart';
import '../../features/likes/screens/lk_08_maybe_screen.dart';
import '../../features/likes/screens/lk_09_hidden_screen.dart';
import '../../features/chats/screens/ch_01_inbox_screen.dart';
import '../../features/chats/screens/ch_02_thread_screen.dart';
import '../../features/chats/screens/ch_03_call_screen.dart';
import '../../features/chats/screens/ch_04_game_screen.dart';
import '../../features/chats/screens/ch_05_chaperone_screen.dart';
import '../../features/chats/screens/ch_06_match_options_screen.dart';
import '../../features/chats/screens/ch_07_match_screen.dart';
import '../../features/chats/screens/ch_08_media_screen.dart';
import '../../features/chats/screens/ch_09_group_call_screen.dart';
import '../../features/chats/screens/ch_10_settings_screen.dart';
import '../../features/chats/screens/ch_11_expired_screen.dart';
import '../../features/chats/screens/ch_12_coach_screen.dart';
import '../../features/chats/screens/ch_13_warning_screen.dart';
import '../../features/chats/screens/ch_14_search_screen.dart';
import '../../features/chats/screens/ch_15_archive_screen.dart';
import '../../features/chats/screens/ch_16_team_inbox_screen.dart';
import '../../features/chats/screens/ch_17_unmatched_screen.dart';
import '../../features/chats/screens/ch_18_export_screen.dart';
import '../../features/chats/screens/ch_19_theme_screen.dart';
import '../../features/chats/screens/ch_20_new_group_screen.dart';
import '../../features/chats/screens/ch_21_reply_queue_screen.dart';
import '../../features/communities/screens/cm_01_home_screen.dart';
import '../../features/communities/screens/cm_02_group_screen.dart';
import '../../features/communities/screens/cm_03_composer_screen.dart';
import '../../features/communities/screens/cm_04_stories_screen.dart';
import '../../features/communities/screens/cm_05_group_chat_screen.dart';
import '../../features/communities/screens/cm_06_voice_screen.dart';
import '../../features/discover/discover_widgets.dart';
import '../../features/discover/screens/ds_01_discover_screen.dart';
import '../../features/discover/screens/ds_02_mutual_pick_screen.dart';
import '../../features/discover/screens/ds_03_swipe_screen.dart';
import '../../features/discover/screens/ds_04_profile_screen.dart';
import '../../features/discover/screens/ds_05_filters_screen.dart';
import '../../features/discover/screens/ds_06_empty_pool_screen.dart';
import '../../features/discover/screens/ds_07_compatibility_screen.dart';
import '../../features/discover/screens/ds_08_slow_mode_screen.dart';
import '../../features/discover/screens/ds_09_priority_screen.dart';
import '../../features/discover/screens/ds_10_double_date_screen.dart';
import '../../features/discover/screens/ds_11_spaces_screen.dart';
import '../../features/discover/screens/ds_12_space_stack_screen.dart';
import '../../features/discover/screens/ds_13_out_of_likes_screen.dart';
import '../../features/discover/screens/ds_14_second_look_screen.dart';
import '../../features/discover/screens/ds_15_boost_screen.dart';
import '../../features/discover/screens/ds_16_type_feedback_screen.dart';
import '../../features/discover/screens/ds_17_reset_feed_screen.dart';
import '../../features/discover/screens/ds_18_crossed_paths_screen.dart';
import '../../features/discover/screens/ds_19_interest_modes_screen.dart';
import '../../features/discover/screens/ds_20_explore_more_screen.dart';
import '../../features/discover/screens/ds_21_recently_passed_screen.dart';
import '../../features/discover/screens/ds_22_today_screen.dart';
import '../../features/discover/screens/ds_23_standouts_screen.dart';
import '../../features/discover/screens/ds_24_passing_thoughts_screen.dart';
import '../../features/discover/screens/ds_25_add_thought_screen.dart';
import '../../features/discover/screens/ds_26_ai_search_screen.dart';
import '../../features/discover/screens/ds_27_profile_views_screen.dart';
import '../../features/discover/screens/ds_28_spotlight_screen.dart';
import '../../features/discover/screens/ds_29_instant_match_screen.dart';
import '../../features/discover/screens/ds_30_instant_match_confirmed_screen.dart';
import '../../features/onboarding/onboarding_page.dart';
import '../../features/onboarding/screens/on_01_welcome_screen.dart';
import '../../features/onboarding/screens/on_02_waitlist_screen.dart';
import '../../features/onboarding/screens/on_03_invite_screen.dart';
import '../../features/onboarding/screens/on_04_signup_screen.dart';
import '../../features/onboarding/screens/on_05_otp_screen.dart';
import '../../features/onboarding/screens/on_06_login_screen.dart';
import '../../features/onboarding/screens/on_07_age_check_screen.dart';
import '../../features/onboarding/screens/on_08_selfie_screen.dart';
import '../../features/onboarding/screens/on_09_zones_screen.dart';
import '../../features/onboarding/screens/on_10_voice_interview_screen.dart';
import '../../features/onboarding/screens/on_11_draft_review_screen.dart';
import '../../features/onboarding/screens/on_12_photos_screen.dart';
import '../../features/onboarding/screens/on_13_personality_screen.dart';
import '../../features/onboarding/screens/on_14_preferences_screen.dart';
import '../../features/onboarding/screens/on_15_preview_screen.dart';
import '../../features/onboarding/screens/on_16_build_choice_screen.dart';
import '../../features/onboarding/screens/on_17_voice_consent_screen.dart';
import '../../features/onboarding/screens/on_18_typed_profile_screen.dart';
import '../../features/onboarding/screens/on_19_selfie_review_screen.dart';
import '../../features/onboarding/screens/on_20_house_rules_screen.dart';
import '../../features/onboarding/screens/on_21_human_check_screen.dart';
import '../../features/onboarding/screens/on_22_device_check_screen.dart';
import '../../features/onboarding/screens/on_23_passkey_screen.dart';
import '../../features/onboarding/screens/on_24_terms_screen.dart';
import '../../features/onboarding/screens/on_25_privacy_screen.dart';
import '../../features/onboarding/screens/on_26_identity_screen.dart';
import '../../features/onboarding/screens/on_27_basics_screen.dart';
import '../../features/onboarding/screens/on_28_device_approval_screen.dart';
import '../../features/onboarding/screens/on_29_welcome_back_screen.dart';
import '../../features/onboarding/screens/on_30_outage_screen.dart';
import '../../features/onboarding/screens/on_31_invite_friends_screen.dart';
import '../../features/onboarding/screens/on_32_duplicate_account_screen.dart';
import '../../features/onboarding/screens/on_33_required_details_screen.dart';
import '../../features/onboarding/screens/on_34_personality_result_screen.dart';
import '../../features/onboarding/screens/on_35_dating_background_screen.dart';
import '../../features/onboarding/screens/on_36_phone_confirmation_screen.dart';
import '../../features/onboarding/splash_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashPage()),
      ...designSheetRoutes(),
      for (final entry in onboardingScreens.entries)
        GoRoute(
          path: onboardingPath(entry.key),
          builder: (_, state) => switch (entry.key) {
            'ON-01' => const On01WelcomeScreen(),
            'ON-02' => const On02WaitlistScreen(),
            'ON-03' => const On03InviteScreen(),
            'ON-04' => const On04SignupScreen(),
            'ON-05' => const On05OtpScreen(),
            'ON-06' => const On06LoginScreen(),
            'ON-07' => const On07AgeCheckScreen(),
            'ON-08' => const On08SelfieScreen(),
            'ON-09' => const On09ZonesScreen(),
            'ON-10' => const On10VoiceInterviewScreen(),
            'ON-11' => const On11DraftReviewScreen(),
            'ON-12' => const On12PhotosScreen(),
            'ON-13' => const On13PersonalityScreen(),
            'ON-14' => const On14PreferencesScreen(),
            'ON-15' => const On15PreviewScreen(),
            'ON-16' => const On16BuildChoiceScreen(),
            'ON-17' => const On17VoiceConsentScreen(),
            'ON-18' => const On18TypedProfileScreen(),
            'ON-19' => const On19SelfieReviewScreen(),
            'ON-20' => const On20HouseRulesScreen(),
            'ON-21' => const On21HumanCheckScreen(),
            'ON-22' => const On22DeviceCheckScreen(),
            'ON-23' => const On23PasskeyScreen(),
            'ON-24' => const On24TermsScreen(),
            'ON-25' => const On25PrivacyScreen(),
            'ON-26' => const On26IdentityScreen(),
            'ON-27' => const On27BasicsScreen(),
            'ON-28' => const On28DeviceApprovalScreen(),
            'ON-29' => const On29WelcomeBackScreen(),
            'ON-30' => const On30OutageScreen(),
            'ON-31' => const On31InviteFriendsScreen(),
            'ON-32' => const On32DuplicateAccountScreen(),
            'ON-33' => const On33RequiredDetailsScreen(),
            'ON-34' => const On34PersonalityResultScreen(),
            'ON-35' => const On35DatingBackgroundScreen(),
            'ON-36' => const On36PhoneConfirmationScreen(),
            _ => OnboardingPage(
              key: state.pageKey,
              id: entry.key,
              screen: entry.value,
            ),
          },
        ),
      GoRoute(path: '/likes', redirect: (_, _) => MainTab.likes.path),
      GoRoute(path: '/chat', redirect: (_, _) => MainTab.chats.path),
      GoRoute(path: '/chats', redirect: (_, _) => MainTab.chats.path),
      ShellRoute(
        builder: (_, state, child) =>
            MainTabShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: discoverHome,
            builder: (_, _) => const Ds01DiscoverScreen(),
          ),
          GoRoute(
            path: '/discover/ds-02',
            builder: (_, _) => const Ds02MutualPickScreen(),
          ),
          GoRoute(
            path: '/discover/ds-03',
            builder: (_, _) => const Ds03SwipeScreen(),
          ),
          GoRoute(
            path: '/discover/ds-04',
            builder: (_, state) => Ds04ProfileScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/discover/ds-05',
            builder: (_, state) => Ds05FiltersScreen(
              openSearch: state.uri.queryParameters['search'] == '1',
              showSlowMode: state.uri.queryParameters['slow'] == '1',
            ),
          ),
          GoRoute(
            path: '/discover/ds-06',
            builder: (_, _) => const Ds06EmptyPoolScreen(),
          ),
          GoRoute(
            path: '/discover/ds-07',
            builder: (_, state) => Ds07CompatibilityScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/discover/ds-08',
            builder: (_, _) => const Ds08SlowModeScreen(),
          ),
          GoRoute(
            path: '/discover/ds-09',
            builder: (_, state) => Ds09PriorityScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/discover/ds-10',
            builder: (_, _) => const Ds10DoubleDateScreen(),
          ),
          GoRoute(
            path: '/discover/ds-11',
            builder: (_, _) => const Ds11SpacesScreen(),
          ),
          GoRoute(
            path: '/discover/ds-12',
            builder: (_, state) => Ds12SpaceStackScreen(
              spaceId: state.uri.queryParameters['space'],
            ),
          ),
          GoRoute(
            path: '/discover/ds-13',
            builder: (_, _) => const Ds13OutOfLikesScreen(),
          ),
          GoRoute(
            path: '/discover/ds-14',
            builder: (_, _) => const Ds14SecondLookScreen(),
          ),
          GoRoute(
            path: '/discover/ds-15',
            builder: (_, _) => const Ds15BoostScreen(),
          ),
          GoRoute(
            path: '/discover/ds-16',
            builder: (_, _) => const Ds16TypeFeedbackScreen(),
          ),
          GoRoute(
            path: '/discover/ds-17',
            builder: (_, _) => const Ds17ResetFeedScreen(),
          ),
          GoRoute(
            path: '/discover/ds-18',
            builder: (_, _) => const Ds18CrossedPathsScreen(),
          ),
          GoRoute(
            path: '/discover/ds-19',
            builder: (_, _) => const Ds19InterestModesScreen(),
          ),
          GoRoute(
            path: '/discover/ds-20',
            builder: (_, _) => const Ds20ExploreMoreScreen(),
          ),
          GoRoute(
            path: '/discover/ds-21',
            builder: (_, _) => const Ds21RecentlyPassedScreen(),
          ),
          GoRoute(
            path: '/discover/ds-22',
            builder: (_, _) => const Ds22TodayScreen(),
          ),
          GoRoute(
            path: '/discover/ds-23',
            builder: (_, _) => const Ds23StandoutsScreen(),
          ),
          GoRoute(
            path: '/discover/ds-24',
            builder: (_, _) => const Ds24PassingThoughtsScreen(),
          ),
          GoRoute(
            path: '/discover/ds-25',
            builder: (_, _) => const Ds25AddThoughtScreen(),
          ),
          GoRoute(
            path: '/discover/ds-26',
            builder: (_, _) => const Ds26AiSearchScreen(),
          ),
          GoRoute(
            path: '/discover/ds-27',
            builder: (_, _) => const Ds27ProfileViewsScreen(),
          ),
          GoRoute(
            path: '/discover/ds-28',
            builder: (_, _) => const Ds28SpotlightScreen(),
          ),
          GoRoute(
            path: '/discover/ds-29',
            builder: (_, _) => const Ds29InstantMatchScreen(),
          ),
          GoRoute(
            path: '/discover/ds-30',
            builder: (_, _) => const Ds30InstantMatchConfirmedScreen(),
          ),
          GoRoute(
            path: MainTab.likes.path,
            builder: (_, _) => const Lk01LikesScreen(),
          ),
          GoRoute(
            path: '/likes/lk-02',
            builder: (_, state) => Lk02DetailScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/likes/lk-03',
            builder: (_, _) => const Lk03SentScreen(),
          ),
          GoRoute(
            path: '/likes/lk-04',
            builder: (_, _) => const Lk04ConnectionsScreen(),
          ),
          GoRoute(
            path: '/likes/lk-05',
            builder: (_, _) => const Lk05FiltersScreen(),
          ),
          GoRoute(
            path: '/likes/lk-06',
            builder: (_, _) => const Lk06FreeRevealScreen(),
          ),
          GoRoute(
            path: '/likes/lk-07',
            builder: (_, _) => const Lk07SecretAdmirerScreen(),
          ),
          GoRoute(
            path: '/likes/lk-08',
            builder: (_, _) => const Lk08MaybeScreen(),
          ),
          GoRoute(
            path: '/likes/lk-09',
            builder: (_, _) => const Lk09HiddenScreen(),
          ),
          GoRoute(
            path: MainTab.chats.path,
            builder: (_, state) => Ch01InboxScreen(
              showQueue: state.uri.queryParameters['queue'] == '1',
            ),
          ),
          GoRoute(
            path: '/chats/ch-02',
            builder: (_, state) => Ch02ThreadScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/chats/ch-03',
            builder: (_, state) =>
                Ch03CallScreen(profileId: state.uri.queryParameters['profile']),
          ),
          GoRoute(
            path: '/chats/ch-04',
            builder: (_, _) => const Ch04GameScreen(),
          ),
          GoRoute(
            path: '/chats/ch-05',
            builder: (_, _) => const Ch05ChaperoneScreen(),
          ),
          GoRoute(
            path: '/chats/ch-06',
            builder: (_, state) => Ch06MatchOptionsScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/chats/ch-07',
            builder: (_, _) => const Ch07MatchScreen(),
          ),
          GoRoute(
            path: '/chats/ch-08',
            builder: (_, state) => Ch08MediaScreen(
              image: state.extra is Uint8List ? state.extra as Uint8List : null,
            ),
          ),
          GoRoute(
            path: '/chats/ch-09',
            builder: (_, _) => const Ch09GroupCallScreen(),
          ),
          GoRoute(
            path: '/chats/ch-10',
            builder: (_, state) => Ch10SettingsScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/chats/ch-11',
            builder: (_, _) => const Ch11ExpiredScreen(),
          ),
          GoRoute(
            path: '/chats/ch-12',
            builder: (_, state) => Ch12CoachScreen(
              returnDraft: state.uri.queryParameters['draft'] == '1',
            ),
          ),
          GoRoute(
            path: '/chats/ch-13',
            builder: (_, state) => Ch13WarningScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/chats/ch-14',
            builder: (_, _) => const Ch14SearchScreen(),
          ),
          GoRoute(
            path: '/chats/ch-15',
            builder: (_, _) => const Ch15ArchiveScreen(),
          ),
          GoRoute(
            path: '/chats/ch-16',
            builder: (_, _) => const Ch16TeamInboxScreen(),
          ),
          GoRoute(
            path: '/chats/ch-17',
            builder: (_, _) => const Ch17UnmatchedScreen(),
          ),
          GoRoute(
            path: '/chats/ch-18',
            builder: (_, _) => const Ch18ExportScreen(),
          ),
          GoRoute(
            path: '/chats/ch-19',
            builder: (_, state) => Ch19ThemeScreen(
              profileId: state.uri.queryParameters['profile'],
            ),
          ),
          GoRoute(
            path: '/chats/ch-20',
            builder: (_, _) => const Ch20NewGroupScreen(),
          ),
          GoRoute(
            path: '/chats/ch-21',
            builder: (_, _) => const Ch21ReplyQueueScreen(),
          ),
          GoRoute(
            path: '/communities/cm-01',
            builder: (_, _) => const Cm01HomeScreen(),
          ),
          GoRoute(
            path: '/communities/cm-02',
            builder: (_, state) => Cm02GroupScreen(
              group:
                  int.tryParse(state.uri.queryParameters['group'] ?? '') ?? 0,
            ),
          ),
          GoRoute(
            path: '/communities/cm-03',
            builder: (_, _) => const Cm03ComposerScreen(),
          ),
          GoRoute(
            path: '/communities/cm-04',
            builder: (_, _) => const Cm04StoriesScreen(),
          ),
          GoRoute(
            path: '/communities/cm-05',
            builder: (_, _) => const Cm05GroupChatScreen(),
          ),
          GoRoute(
            path: '/communities/cm-06',
            builder: (_, _) => const Cm06VoiceScreen(),
          ),
          GoRoute(
            path: '/communities/cm-07',
            builder: (_, _) => const Cm07PollResultsScreen(),
          ),
          GoRoute(
            path: '/communities/cm-08',
            builder: (_, _) => const Cm08HostApplicationScreen(),
          ),
          GoRoute(
            path: '/communities/cm-09',
            builder: (_, _) => const Cm09JoinRequestsScreen(),
          ),
          GoRoute(
            path: '/communities/cm-10',
            builder: (_, _) => const Cm10FeedScreen(),
          ),
          GoRoute(
            path: '/communities/cm-11',
            builder: (_, _) => const Cm11PostDetailScreen(),
          ),
          GoRoute(
            path: '/communities/cm-12',
            builder: (_, _) => const Cm12VideoFeedScreen(),
          ),
          GoRoute(
            path: '/communities/cm-13',
            builder: (_, _) => const Cm13FeedBuilderScreen(),
          ),
          GoRoute(
            path: '/communities/cm-14',
            builder: (_, _) => const Cm14TopicScreen(),
          ),
          GoRoute(
            path: '/communities/cm-15',
            builder: (_, _) => const Cm15FollowersScreen(),
          ),
          GoRoute(
            path: '/communities/cm-16',
            builder: (_, _) => const Cm16SavedPostsScreen(),
          ),
          GoRoute(
            path: '/communities/cm-17',
            builder: (_, _) => const Cm17FeedSettingsScreen(),
          ),
          GoRoute(
            path: '/communities/cm-18',
            builder: (_, _) => const Cm18ActivityScreen(),
          ),
          GoRoute(
            path: '/plans/pl-01',
            builder: (_, _) => const Pl01HomeScreen(),
          ),
          GoRoute(
            path: '/plans/pl-02',
            builder: (_, _) => const Pl02AvailabilityScreen(),
          ),
          GoRoute(
            path: '/plans/pl-03',
            builder: (_, _) => const Pl03ProposalScreen(),
          ),
          GoRoute(
            path: '/plans/pl-04',
            builder: (_, _) => const Pl04DetailScreen(),
          ),
          GoRoute(
            path: '/plans/pl-05',
            builder: (_, _) => const Pl05CheckInScreen(),
          ),
          GoRoute(
            path: '/plans/pl-06',
            builder: (_, _) => const Pl06EventsScreen(),
          ),
          GoRoute(
            path: '/plans/pl-07',
            builder: (_, _) => const Pl07BookingScreen(),
          ),
          GoRoute(
            path: '/plans/pl-08',
            builder: (_, _) => const Pl08GroupActivityScreen(),
          ),
          GoRoute(path: '/plans', redirect: (_, _) => MainTab.plans.path),
          GoRoute(
            path: '/plans/pl-09',
            builder: (_, _) => const Pl09LiveRoundScreen(),
          ),
          GoRoute(
            path: '/plans/pl-10',
            builder: (_, _) => const Pl10ConciergeScreen(),
          ),
          GoRoute(
            path: '/plans/pl-11',
            builder: (_, _) => const Pl11ReservationScreen(),
          ),
          GoRoute(
            path: '/plans/pl-12',
            builder: (_, _) => const Pl12SharePreviewScreen(),
          ),
          GoRoute(
            path: '/plans/pl-13',
            builder: (_, _) => const Pl13DinnerPreferencesScreen(),
          ),
          GoRoute(
            path: '/plans/pl-14',
            builder: (_, _) => const Pl14EventChangeScreen(),
          ),
          GoRoute(
            path: '/plans/pl-15',
            builder: (_, _) => const Pl15TicketsScreen(),
          ),
          GoRoute(
            path: '/plans/pl-16',
            builder: (_, _) => const Pl16ConnectionsScreen(),
          ),
          GoRoute(
            path: '/plans/pl-17',
            builder: (_, _) => const Pl17DuoScreen(),
          ),
          GoRoute(
            path: '/plans/pl-18',
            builder: (_, _) => const Pl18SquadScreen(),
          ),
          GoRoute(path: '/profile', redirect: (_, _) => MainTab.profile.path),
          GoRoute(
            path: '/plans/pl-19',
            builder: (_, _) => const Pl19GuestListScreen(),
          ),
          GoRoute(
            path: '/plans/pl-20',
            builder: (_, _) => const Pl20GuestCheckInScreen(),
          ),
          GoRoute(
            path: '/plans/pl-21',
            builder: (_, _) => const Pl21ReferralScreen(),
          ),
          GoRoute(
            path: '/plans/pl-22',
            builder: (_, _) => const Pl22DateSpotsScreen(),
          ),
          GoRoute(
            path: '/plans/pl-23',
            builder: (_, _) => const Pl23PartnerTicketsScreen(),
          ),
          GoRoute(
            path: '/plans/pl-24',
            builder: (_, _) => const Pl24RefundScreen(),
          ),
          GoRoute(
            path: '/plans/pl-25',
            builder: (_, _) => const Pl25EventInvitesScreen(),
          ),
          GoRoute(
            path: '/plans/pl-26',
            builder: (_, _) => const Pl26SquadDiscoveryScreen(),
          ),
          GoRoute(
            path: '/plans/pl-27',
            builder: (_, _) => const Pl27SquadInviteScreen(),
          ),
          GoRoute(
            path: '/profile/pr-01',
            builder: (_, _) => const Pr01HomeScreen(),
          ),
          GoRoute(
            path: '/profile/pr-02',
            builder: (_, _) => const Pr02ZoneEditorScreen(),
          ),
          GoRoute(
            path: '/profile/pr-03',
            builder: (_, _) => const Pr03VoiceAiScreen(),
          ),
          GoRoute(
            path: '/profile/pr-04',
            builder: (_, _) => const Pr04PersonalityScreen(),
          ),
          GoRoute(
            path: '/profile/pr-05',
            builder: (_, _) => const Pr05VerificationScreen(),
          ),
          GoRoute(
            path: '/profile/pr-06',
            builder: (_, _) => const Pr06PremiumScreen(),
          ),
          GoRoute(
            path: '/profile/pr-07',
            builder: (_, _) => const Pr07CoachBookingScreen(),
          ),
          GoRoute(
            path: '/profile/pr-08',
            builder: (_, _) => const Pr08HostEntryScreen(),
          ),
          GoRoute(
            path: '/profile/pr-09',
            builder: (_, _) => const Pr09AnswersScreen(),
          ),
          GoRoute(
            path: '/profile/pr-10',
            builder: (_, _) => const Pr10WalletScreen(),
          ),
          GoRoute(
            path: '/profile/pr-11',
            builder: (_, _) => const Pr11CoachSessionScreen(),
          ),
          GoRoute(
            path: '/profile/pr-12',
            builder: (_, _) => const Pr12PhotoPromptsScreen(),
          ),
          GoRoute(
            path: '/profile/pr-13',
            builder: (_, _) => const Pr13IdentityScreen(),
          ),
          GoRoute(
            path: '/profile/pr-14',
            builder: (_, _) => const Pr14BasicsScreen(),
          ),
          GoRoute(
            path: '/profile/pr-15',
            builder: (_, _) => const Pr15MusicScreen(),
          ),
          GoRoute(
            path: '/profile/pr-16',
            builder: (_, _) => const Pr16SharingScreen(),
          ),
          GoRoute(
            path: '/profile/pr-17',
            builder: (_, _) => const Pr17BadgesScreen(),
          ),
          GoRoute(
            path: '/profile/pr-18',
            builder: (_, _) => const Pr18OffersScreen(),
          ),
          GoRoute(
            path: '/profile/pr-19',
            builder: (_, _) => const Pr19StudentScreen(),
          ),
          GoRoute(
            path: '/profile/pr-20',
            builder: (_, _) => const Pr20YearReviewScreen(),
          ),
          GoRoute(
            path: '/profile/pr-21',
            builder: (_, _) => const Pr21ChallengesScreen(),
          ),
          GoRoute(
            path: '/profile/pr-22',
            builder: (_, _) => const Pr22LifestylePhotosScreen(),
          ),
          GoRoute(
            path: '/profile/pr-23',
            builder: (_, _) => const Pr23PollsScreen(),
          ),
          GoRoute(
            path: '/profile/pr-24',
            builder: (_, _) => const Pr24VideoPromptsScreen(),
          ),
          GoRoute(
            path: '/profile/pr-25',
            builder: (_, _) => const Pr25FriendTakeScreen(),
          ),
          GoRoute(
            path: '/profile/pr-26',
            builder: (_, _) => const Pr26SignalsScreen(),
          ),
          GoRoute(
            path: '/profile/pr-27',
            builder: (_, _) => const Pr27DateIdeasScreen(),
          ),
          GoRoute(
            path: '/profile/pr-28',
            builder: (_, _) => const Pr28PersonalityExplorerScreen(),
          ),
          GoRoute(
            path: '/profile/pr-29',
            builder: (_, _) => const Pr29CreditQuestsScreen(),
          ),
          GoRoute(
            path: '/profile/pr-30',
            builder: (_, _) => const Pr30PhotoInsightsScreen(),
          ),
          GoRoute(
            path: '/settings/st-01',
            builder: (_, _) => const St01HomeScreen(),
          ),
          GoRoute(
            path: '/settings/st-02',
            builder: (_, _) => const St02PrivacyScreen(),
          ),
          GoRoute(
            path: '/settings/st-03',
            builder: (_, _) => const St03ZonesScreen(),
          ),
          GoRoute(
            path: '/settings/st-04',
            builder: (_, _) => const St04NotificationsScreen(),
          ),
          GoRoute(
            path: '/settings/st-05',
            builder: (_, _) => const St05AiScreen(),
          ),
          GoRoute(
            path: '/settings/st-06',
            builder: (_, _) => const St06AccountScreen(),
          ),
          GoRoute(
            path: '/settings/st-07',
            builder: (_, _) => const St07SubscriptionScreen(),
          ),
          GoRoute(
            path: '/settings/st-08',
            builder: (_, _) => const St08VisibilityPreviewScreen(),
          ),
          GoRoute(
            path: '/settings/st-09',
            builder: (_, _) => const St09ContactExclusionScreen(),
          ),
          GoRoute(
            path: '/settings/st-10',
            builder: (_, _) => const St10DiscoveryScreen(),
          ),
          GoRoute(
            path: '/settings/st-11',
            builder: (_, _) => const St11DataExportScreen(),
          ),
          GoRoute(
            path: '/settings/st-12',
            builder: (_, _) => const St12PaymentScreen(),
          ),
          GoRoute(
            path: '/settings/st-13',
            builder: (_, _) => const St13TravelScreen(),
          ),
          GoRoute(
            path: '/settings/st-14',
            builder: (_, _) => const St14SecurityScreen(),
          ),
          GoRoute(
            path: '/settings/st-15',
            builder: (_, _) => const St15PreferencesScreen(),
          ),
          GoRoute(
            path: '/settings/st-16',
            builder: (_, _) => const St16PauseDeleteScreen(),
          ),
          GoRoute(
            path: '/settings/st-17',
            builder: (_, _) => const St17MutualFriendsScreen(),
          ),
          GoRoute(
            path: '/settings/st-18',
            builder: (_, _) => const St18AppLockScreen(),
          ),
          GoRoute(
            path: '/settings/st-19',
            builder: (_, _) => const St19LanguageScreen(),
          ),
          GoRoute(
            path: '/settings/st-20',
            builder: (_, _) => const St20TutorialsScreen(),
          ),
          GoRoute(
            path: '/safety/sf-01',
            builder: (_, _) => const Sf01HomeScreen(),
          ),
          GoRoute(
            path: '/safety/sf-02',
            builder: (context, _) => safetyReport(context),
          ),
          GoRoute(
            path: '/safety/sf-03',
            builder: (context, _) => safetyBlocked(context),
          ),
          GoRoute(
            path: '/safety/sf-04',
            builder: (context, _) => safetyReportStatus(context),
          ),
          GoRoute(
            path: '/safety/sf-05',
            builder: (context, _) => safetyContacts(context),
          ),
          GoRoute(
            path: '/safety/sf-06',
            builder: (context, _) => safetyReverification(context),
          ),
          GoRoute(
            path: '/safety/sf-07',
            builder: (context, _) => safetyAccountLimits(context),
          ),
          GoRoute(
            path: '/safety/sf-08',
            builder: (context, _) => safetyHelp(context),
          ),
          GoRoute(
            path: '/safety/sf-09',
            builder: (context, _) => safetyClosedConnection(context),
          ),
          GoRoute(
            path: '/safety/sf-10',
            builder: (context, _) => safetyFaceData(context),
          ),
          GoRoute(
            path: '/safety/sf-11',
            builder: (context, _) => safetyQuiz(context),
          ),
          GoRoute(
            path: '/safety/sf-12',
            builder: (context, _) => safetyEmergencyPartner(context),
          ),
          GoRoute(
            path: '/safety/sf-13',
            builder: (context, _) => safetyTravelerAlert(context),
          ),
          GoRoute(
            path: '/safety/sf-14',
            builder: (context, _) => safetyPolicyWarning(context),
          ),
          GoRoute(
            path: '/safety/sf-15',
            builder: (context, _) => safetyHiddenWords(context),
          ),
          GoRoute(
            path: '/safety/sf-16',
            builder: (context, _) => safetyRemovedContent(context),
          ),
          GoRoute(
            path: '/safety/sf-17',
            builder: (context, _) => safetySupportChat(context),
          ),
          GoRoute(
            path: '/marriage/mr-01',
            builder: (context, _) => marriageProfile(context),
          ),
          GoRoute(
            path: '/marriage/mr-02',
            builder: (context, _) => marriagePhotoPrivacy(context),
          ),
          GoRoute(
            path: '/marriage/mr-03',
            builder: (context, _) => marriageNextStep(context),
          ),
          GoRoute(
            path: '/marriage/mr-04',
            builder: (context, _) => marriageFamilySetup(context),
          ),
          GoRoute(
            path: '/marriage/mr-05',
            builder: (context, _) => marriagePreferences(context),
          ),
          GoRoute(
            path: '/marriage/mr-06',
            builder: (context, _) => marriageHelperInvite(context),
          ),
          GoRoute(
            path: '/marriage/mr-07',
            builder: (context, _) => marriageSuggestions(context),
          ),
          GoRoute(
            path: '/marriage/mr-08',
            builder: (context, _) => marriageShortlist(context),
          ),
          GoRoute(
            path: '/marriage/mr-09',
            builder: (context, _) => marriageFamilyCall(context),
          ),
          GoRoute(
            path: '/marriage/mr-10',
            builder: (context, _) => marriageChaperone(context),
          ),
          GoRoute(
            path: '/marriage/mr-11',
            builder: (context, _) => marriageTimedReveal(context),
          ),
          GoRoute(
            path: '/family/fg-01',
            builder: (context, _) => familyGuestInvite(context),
          ),
          GoRoute(
            path: '/family/fg-02',
            builder: (context, _) => familyIntroduction(context),
          ),
          GoRoute(
            path: '/family/fg-03',
            builder: (context, _) => familyChaperoneView(context),
          ),
          GoRoute(
            path: '/coaching/co-09',
            builder: (context, _) => coachingRepair(context),
          ),
          GoRoute(
            path: '/coaching/co-10',
            builder: (context, _) => coachingComplete(context),
          ),
          GoRoute(
            path: '/coaching/co-11',
            builder: (context, _) => coachingBlueprint(context),
          ),
          GoRoute(
            path: '/coaching/co-12',
            builder: (context, _) => const CoachingWeeklyInsights(),
          ),
          GoRoute(
            path: '/coaching/co-13',
            builder: (context, _) => coachingSkillReader(context),
          ),
          GoRoute(
            path: '/coaching/co-14',
            builder: (context, _) => coachingNudge(context),
          ),
          GoRoute(
            path: '/coaching/co-15',
            builder: (context, _) => coachingGuides(context),
          ),
          GoRoute(
            path: '/host/ht-01',
            builder: (context, _) => hostDashboard(context),
          ),
          GoRoute(
            path: '/host/ht-02',
            builder: (context, _) => hostEditEvent(context),
          ),
          GoRoute(
            path: '/host/ht-03',
            builder: (context, _) => hostCheckIn(context),
          ),
          GoRoute(
            path: '/host/ht-04',
            builder: (context, _) => hostModeration(context),
          ),
          GoRoute(
            path: '/host/ht-05',
            builder: (context, _) => hostVoiceRoom(context),
          ),
          GoRoute(
            path: '/host/ht-06',
            builder: (context, _) => hostEventChanges(context),
          ),
          GoRoute(
            path: '/host/ht-07',
            builder: (context, _) => hostPayouts(context),
          ),
          GoRoute(
            path: '/host/ht-08',
            builder: (context, _) => hostGroupSetup(context),
          ),
          GoRoute(
            path: '/host/ht-09',
            builder: (context, _) => hostOrganisation(context),
          ),
          GoRoute(
            path: '/host/ht-10',
            builder: (context, _) => hostRefunds(context),
          ),
          GoRoute(
            path: '/venue/vp-01',
            builder: (context, _) => const VenuePartnerScreen(updates: false),
          ),
          GoRoute(
            path: '/venue/vp-02',
            builder: (context, _) => const VenuePartnerScreen(updates: true),
          ),
          GoRoute(
            path: '/notifications/nt-01',
            builder: (context, _) => notificationCentre(context),
          ),
          GoRoute(path: '/coaching', redirect: (_, _) => coachingHome),
          GoRoute(
            path: '/helper/hp-01',
            builder: (context, _) => helperInvite(context),
          ),
          GoRoute(
            path: '/helper/hp-02',
            builder: (context, _) => helperEdits(context),
          ),
          GoRoute(
            path: '/coaching/co-01',
            builder: (context, _) => coachingHub(context),
          ),
          GoRoute(
            path: '/coaching/co-02',
            builder: (context, _) => coachingRoadmap(context),
          ),
          GoRoute(
            path: '/coaching/co-03',
            builder: (context, _) => const CoachingValues(),
          ),
          GoRoute(
            path: '/coaching/co-04',
            builder: (context, _) => coachingQuiz(context),
          ),
          GoRoute(
            path: '/coaching/co-05',
            builder: (context, _) => coachingReflection(context),
          ),
          GoRoute(
            path: '/coaching/co-06',
            builder: (context, _) => coachingSkillDeck(context),
          ),
          GoRoute(
            path: '/coaching/co-07',
            builder: (context, _) => coachingTasks(context),
          ),
          GoRoute(
            path: '/coaching/co-08',
            builder: (context, _) => coachingPrompts(context),
          ),
        ],
      ),
      GoRoute(
        path: '/onboarding/complete',
        builder: (_, _) => const OnboardingCompletePage(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

String onboardingPath(String destination) =>
    '/onboarding/${destination.toLowerCase()}';
