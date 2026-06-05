import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/models/content_models.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/onboarding_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/campaign/screens/campaign_screen.dart';
import '../features/campaign/screens/world_screen.dart';
import '../features/chat/screens/chat_screen.dart';
import '../features/glossary/screens/glossary_screen.dart';
import '../features/glossary/screens/spaced_review_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/home/screens/main_shell.dart';
import '../features/lab/screens/lab_experiment_screen.dart';
import '../features/lab/screens/lab_screen.dart';
import '../features/library/screens/article_screen.dart';
import '../features/library/screens/certificate_screen.dart';
import '../features/library/screens/learning_paths_screen.dart';
import '../features/library/screens/library_screen.dart';
import '../features/library/screens/personas_screen.dart';
import '../features/library/screens/quiz_screen.dart';
import '../features/minigames/screens/binary_blitz_screen.dart';
import '../features/minigames/screens/defend_network_screen.dart';
import '../features/minigames/screens/sql_spotter_screen.dart';
import '../features/minigames/screens/minigames_hub_screen.dart';
import '../features/minigames/screens/password_simulator_screen.dart';
import '../features/minigames/screens/phishing_simulator_screen.dart';
import '../features/notes/screens/notes_screen.dart';
import '../features/onboarding/screens/tutorial_screen.dart';
import '../features/pet/screens/evolution_screen.dart';
import '../features/pet/screens/pet_customization_screen.dart';
import '../features/pet/screens/pet_letter_screen.dart';
import '../features/pet/screens/pet_name_screen.dart';
import '../features/pet/screens/pet_selection_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/settings/screens/settings_screen.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootKey,
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
    GoRoute(
        path: '/onboarding',
        builder: (_, _) => const OnboardingScreen()),
    GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
    GoRoute(path: '/register', builder: (_, _) => const RegisterScreen()),
    GoRoute(
        path: '/pet-selection',
        builder: (_, _) => const PetSelectionScreen()),
    GoRoute(path: '/pet-name', builder: (_, _) => const PetNameScreen()),
    GoRoute(
        path: '/evolution',
        builder: (ctx, st) {
          final extra = (st.extra as Map?) ?? {};
          return EvolutionScreen(
            fromStage: (extra['from'] as int?) ?? 1,
            toStage: (extra['to'] as int?) ?? 2,
            petTipo: (extra['petTipo'] as String?) ?? 'lumis',
          );
        }),
    GoRoute(
        path: '/article/:id',
        builder: (ctx, st) =>
            ArticleScreen(articleId: st.pathParameters['id']!)),
    GoRoute(
        path: '/quiz',
        builder: (ctx, st) {
          final preguntas =
              (st.extra as List?)?.cast<QuizPregunta>() ?? const [];
          return QuizScreen(preguntas: preguntas);
        }),
    GoRoute(
        path: '/glossary', builder: (_, _) => const GlossaryScreen()),
    GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
    GoRoute(path: '/chat', builder: (_, _) => const ChatScreen()),
    GoRoute(
        path: '/paths',
        builder: (_, _) => Scaffold(
              appBar: AppBar(title: const Text('Learning Paths')),
              body: const LearningPathsScreen(),
            )),
    GoRoute(
        path: '/personas',
        builder: (_, _) => Scaffold(
              appBar: AppBar(title: const Text('Pioneros')),
              body: const PersonasScreen(),
            )),
    GoRoute(
        path: '/lab-experiment/:id',
        builder: (ctx, st) => LabExperimentScreen(
              experimentId: st.pathParameters['id']!,
              name: st.uri.queryParameters['name'] ?? 'Experimento',
            )),
    GoRoute(path: '/notes', builder: (_, _) => const NotesScreen()),
    GoRoute(
        path: '/campaign', builder: (_, _) => const CampaignScreen()),
    GoRoute(
        path: '/campaign/world/:id',
        builder: (ctx, st) =>
            WorldScreen(worldId: st.pathParameters['id']!)),
    GoRoute(
        path: '/defend-network',
        builder: (_, _) => const DefendNetworkScreen()),
    GoRoute(
        path: '/certificate/:pathId',
        builder: (ctx, st) =>
            CertificateScreen(pathId: st.pathParameters['pathId']!)),
    GoRoute(
        path: '/pet-letter/:motivo',
        builder: (ctx, st) =>
            PetLetterScreen(motivo: st.pathParameters['motivo']!)),
    GoRoute(
        path: '/glossary/review',
        builder: (_, _) => const SpacedReviewScreen()),
    GoRoute(
        path: '/minigames/phishing',
        builder: (_, _) => const PhishingSimulatorScreen()),
    GoRoute(
        path: '/minigames/password',
        builder: (_, _) => const PasswordSimulatorScreen()),
    GoRoute(
        path: '/minigames/binary',
        builder: (_, _) => const BinaryBlitzScreen()),
    GoRoute(
        path: '/minigames/sql',
        builder: (_, _) => const SqlSpotterScreen()),
    GoRoute(
        path: '/pet-customize',
        builder: (_, _) => const PetCustomizationScreen()),
    GoRoute(path: '/tutorial', builder: (_, _) => const TutorialScreen()),
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: _rootKey,
      builder: (ctx, state, shell) => MainShell(navigationShell: shell),
      branches: [
        StatefulShellBranch(navigatorKey: _shellKey, routes: [
          GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
              path: '/library', builder: (_, _) => const LibraryScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/lab', builder: (_, _) => const LabScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
              path: '/challenges',
              builder: (_, _) => const MinigamesHubScreen()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(
              path: '/profile', builder: (_, _) => const ProfileScreen()),
        ]),
      ],
    ),
  ],
);
