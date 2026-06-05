import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/onboarding/presentation/screens/onboarding_screens.dart';
import '../../features/home/presentation/screens/home_screens.dart';
import '../../features/review/presentation/screens/review_screens.dart';
import '../../features/lessons/presentation/screens/lessons_screens.dart';
import '../../features/reader/presentation/screens/reader_screens.dart';
import '../../features/writing/presentation/screens/writing_screens.dart';
import '../../features/grammar/presentation/screens/grammar_screens.dart';
import '../../features/knowledge_graph/presentation/screens/knowledge_graph_screens.dart';
import '../../features/mining/presentation/screens/mining_screens.dart';
import '../../features/stats/presentation/screens/stats_screens.dart';
import '../../features/shop/presentation/screens/shop_screens.dart';
import '../../features/social/presentation/screens/social_screens.dart';
import '../../features/settings/presentation/screens/settings_screens.dart';
import '../../features/monetization/presentation/screens/redemption_screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Standard Riverpod Provider for GoRouter (no build_runner needed for this one)
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/onboarding/welcome',
    routes: [
      // === ONBOARDING ===
      GoRoute(path: '/onboarding/welcome', builder: (context, state) => const WelcomeScreen()),
      GoRoute(path: '/onboarding/name', builder: (context, state) => const NameScreen()),
      GoRoute(path: '/onboarding/age', builder: (context, state) => const AgeScreen()),
      GoRoute(path: '/onboarding/goal', builder: (context, state) => const GoalScreen()),
      GoRoute(path: '/onboarding/experience', builder: (context, state) => const ExperienceScreen()),
      GoRoute(path: '/onboarding/commitment', builder: (context, state) => const CommitmentScreen()),
      GoRoute(path: '/onboarding/personalizing', builder: (context, state) => const PersonalizingScreen()),
      GoRoute(path: '/onboarding/paywall', builder: (context, state) => const PaywallScreen()),
      GoRoute(path: '/onboarding/success', builder: (context, state) => const Scaffold(body: Center(child: Text('Premium Unlocked Successfully!')))),
      
      // === HOME ===
      GoRoute(path: '/home', builder: (context, state) => const DashboardScreen()),

      // === REVIEW ===
      GoRoute(path: '/review/start', builder: (context, state) => const SessionStartScreen()),
      GoRoute(path: '/review/card-front', builder: (context, state) => const CardFrontScreen()),
      GoRoute(path: '/review/card-revealed', builder: (context, state) => const CardRevealedScreen()),
      GoRoute(path: '/review/vocab', builder: (context, state) => const VocabCardScreen()),
      GoRoute(path: '/review/again-feedback', builder: (context, state) => const AgainFeedbackScreen()),
      GoRoute(path: '/review/pause-sheet', builder: (context, state) => const PauseSheetScreen()),
      GoRoute(path: '/review/out-of-hearts', builder: (context, state) => const OutOfHeartsScreen()),
      GoRoute(path: '/review/complete', builder: (context, state) => const SessionCompleteScreen()),

      // === LESSONS ===
      GoRoute(path: '/lessons/journey', builder: (context, state) => const JourneyMapScreen()),
      GoRoute(path: '/lessons/detail', builder: (context, state) => const LevelDetailScreen()),
      GoRoute(path: '/lessons/intro', builder: (context, state) => const LessonIntroScreen()),
      GoRoute(path: '/lessons/teaching', builder: (context, state) => const TeachingScreen()),
      GoRoute(path: '/lessons/quiz', builder: (context, state) => const QuizScreen()),
      GoRoute(path: '/lessons/level-up', builder: (context, state) => const LevelUpScreen()),

      // === READER ===
      GoRoute(path: '/reader/library', builder: (context, state) => const LibraryScreen()),
      GoRoute(path: '/reader/reading', builder: (context, state) => const ReadingScreen()),
      GoRoute(path: '/reader/debrief', builder: (context, state) => const DebriefScreen()),

      // === WRITING ===
      GoRoute(path: '/writing/home', builder: (context, state) => const WritingHomeScreen()),
      GoRoute(path: '/writing/watch', builder: (context, state) => const WatchStrokeScreen()),
      GoRoute(path: '/writing/guided', builder: (context, state) => const GuidedTraceScreen()),
      GoRoute(path: '/writing/recall', builder: (context, state) => const FreeRecallScreen()),
      GoRoute(path: '/writing/check', builder: (context, state) => const StrokeCheckScreen()),
      GoRoute(path: '/writing/complete', builder: (context, state) => const WritingCompleteScreen()),

      // === GRAMMAR ===
      GoRoute(path: '/grammar/index', builder: (context, state) => const GrammarIndexScreen()),
      GoRoute(path: '/grammar/detail', builder: (context, state) => const PointDetailScreen()),
      GoRoute(path: '/grammar/compare', builder: (context, state) => const NuanceCompareScreen()),
      GoRoute(path: '/grammar/cloze', builder: (context, state) => const ClozePracticeScreen()),

      // === KNOWLEDGE GRAPH ===
      GoRoute(path: '/kg/home', builder: (context, state) => const KgHomeScreen()),
      GoRoute(path: '/kg/node', builder: (context, state) => const NodeDetailScreen()),
      GoRoute(path: '/kg/cluster', builder: (context, state) => const ClusterScreen()),
      GoRoute(path: '/kg/search', builder: (context, state) => const KgSearchScreen()),
      GoRoute(path: '/kg/path', builder: (context, state) => const PathScreen()),
      GoRoute(path: '/kg/first-run', builder: (context, state) => const GraphFirstRunScreen()),

      // === MINING ===
      GoRoute(path: '/mining/home',       builder: (context, state) => const MiningHomeScreen()),
      GoRoute(path: '/mining/input',      builder: (context, state) => const MineInputScreen()),
      GoRoute(path: '/mining/extracting', builder: (context, state) => const MineExtractingScreen()),
      GoRoute(path: '/mining/preview',    builder: (context, state) => const MinePreviewScreen()),
      GoRoute(path: '/mining/done',       builder: (context, state) => const MineDoneScreen()),
      GoRoute(path: '/mining/quota',      builder: (context, state) => const MineQuotaExceededScreen()),

      // === STATS ===
      GoRoute(path: '/stats/dashboard', builder: (context, state) => const StatsDashboardScreen()),
      GoRoute(path: '/stats/cards', builder: (context, state) => const StatsCardsTable()),
      GoRoute(path: '/stats/retention', builder: (context, state) => const StatsRetention()),
      GoRoute(path: '/stats/leeches', builder: (context, state) => const StatsLeeches()),

      // === SHOP ===
      GoRoute(path: '/shop/storefront', builder: (context, state) => const StorefrontScreen()),
      GoRoute(path: '/shop/get-gems', builder: (context, state) => const GetGemsScreen()),
      GoRoute(path: '/shop/item', builder: (context, state) => const ItemDetailScreen()),
      GoRoute(path: '/shop/cosmetics', builder: (context, state) => const CosmeticsScreen()),

      // === SOCIAL ===
      GoRoute(path: '/social/hub', builder: (context, state) => const SocialHubScreen()),
      GoRoute(path: '/social/leaderboard', builder: (context, state) => const LeaderboardScreen()),
      GoRoute(path: '/social/friends', builder: (context, state) => const FriendsListScreen()),
      GoRoute(path: '/social/profile', builder: (context, state) => const FriendProfileScreen()),

      // === SETTINGS ===
      GoRoute(path: '/settings/hub', builder: (context, state) => const SettingsHubScreen()),
      GoRoute(path: '/settings/profile', builder: (context, state) => const ProfileScreen()),
      GoRoute(path: '/settings/subscription', builder: (context, state) => const SubscriptionScreen()),
      GoRoute(path: '/settings/privacy', builder: (context, state) => const PrivacyScreen()),
      GoRoute(path: '/settings/review-prefs', builder: (context, state) => const ReviewPrefsScreen()),
      GoRoute(path: '/settings/notifications', builder: (context, state) => const NotificationsScreen()),
      GoRoute(path: '/settings/appearance', builder: (context, state) => const AppearanceScreen()),
      GoRoute(path: '/settings/about', builder: (context, state) => const AboutScreen()),

      // === DEEP LINK OVERRIDE ===
      GoRoute(
        path: '/redeem',
        builder: (context, state) {
          final token = state.uri.queryParameters['token'];
          return RedemptionScreen(token: token);
        },
      ),
    ],
  );
});
