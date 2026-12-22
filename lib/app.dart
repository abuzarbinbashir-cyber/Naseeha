import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'config/routes.dart';
import 'config/theme.dart';
import 'l10n/app_localizations.dart';
import 'models/admin_config.dart';
import 'models/article_model.dart';
import 'models/course_model.dart';
import 'models/library_book_model.dart';
import 'providers/article_provider.dart';
import 'providers/assessment_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/chat_provider.dart';
import 'providers/checkin_provider.dart';
import 'providers/course_provider.dart';
import 'providers/language_provider.dart';
import 'providers/library_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/admin_edit_screen.dart';
import 'screens/admin_screen.dart';
import 'screens/admin_table_screen.dart';
import 'screens/article_screen.dart';
import 'screens/articles_screen.dart';
import 'screens/assessment_question_screen.dart';
import 'screens/assessment_result_screen.dart';
import 'screens/book_detail_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/configuration_screen.dart';
import 'screens/couple_check_in_screen.dart';
import 'screens/delete_account_screen.dart';
import 'screens/course_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/hadith_screen.dart';
import 'screens/home_screen.dart';
import 'screens/lesson_screen.dart';
import 'screens/login_screen.dart';
import 'screens/nikah_readiness_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quran_screen.dart';
import 'screens/read_before_marriage_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/journey_screens.dart';
import 'services/ai_chat_service.dart';
import 'services/article_service.dart';
import 'services/assessment_service.dart';
import 'services/auth_service.dart';
import 'services/checkin_service.dart';
import 'services/course_service.dart';
import 'services/library_service.dart';
import 'widgets/main_shell.dart';

class NaseehaApp extends StatefulWidget {
  const NaseehaApp({super.key, required this.supabaseConfigured});

  final bool supabaseConfigured;

  @override
  State<NaseehaApp> createState() => _NaseehaAppState();
}

class _NaseehaAppState extends State<NaseehaApp> {
  AuthProvider? _authProvider;
  AuthService? _authService;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    if (widget.supabaseConfigured) {
      _authService = AuthService();
      _authProvider = AuthProvider(_authService!);
    }

    _router = GoRouter(
      initialLocation: Routes.splash,
      refreshListenable: _authProvider,
      redirect: (context, state) {
        final location = state.matchedLocation;
        if (!widget.supabaseConfigured) {
          return location == Routes.configuration ? null : Routes.configuration;
        }

        final auth = _authProvider!;
        if (auth.isLoading) {
          return location == Routes.splash ? null : Routes.splash;
        }
        if (location == Routes.splash) {
          return auth.user == null ? Routes.welcome : Routes.home;
        }

        if (location.startsWith(Routes.admin) &&
            auth.user?.appMetadata['role'] != 'admin') {
          return Routes.home;
        }

        const publicRoutes = {Routes.welcome, Routes.login, Routes.signup};
        if (auth.user == null && !publicRoutes.contains(location)) {
          return Routes.welcome;
        }
        if (auth.user != null && publicRoutes.contains(location)) {
          return Routes.home;
        }
        return null;
      },
      routes: [
        // ----- The five main tabs (they share one bottom bar) -----
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) =>
              MainShell(navigationShell: navigationShell),
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.home,
                  builder: (context, state) => const HomeScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.nikahReadiness,
                  builder: (context, state) => const ReadinessIntroScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.hadith,
                  builder: (context, state) => const HadithScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.articles,
                  builder: (context, state) => const ArticlesScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.chat,
                  builder: (context, state) => const ChatScreen(),
                ),
              ],
            ),
          ],
        ),

        // ----- Screens that open on top (no bottom bar) -----
        GoRoute(
          path: Routes.configuration,
          builder: (context, state) => const ConfigurationScreen(),
        ),
        GoRoute(
          path: Routes.splash,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: Routes.welcome,
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: Routes.login,
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: Routes.signup,
          builder: (context, state) => const SignupScreen(),
        ),
        // Old readiness address now goes to the readiness tab.
        GoRoute(
          path: Routes.assessment,
          redirect: (context, state) => Routes.nikahReadiness,
        ),
        GoRoute(
          path: Routes.assessmentQuestion,
          builder: (context, state) => const ReadinessQuestionScreen(),
        ),
        GoRoute(
          path: Routes.assessmentResult,
          builder: (context, state) => const ReadinessResultScreen(),
        ),
        GoRoute(
          path: Routes.quran,
          builder: (context, state) => const QuranScreen(),
        ),
        GoRoute(
          path: Routes.readBeforeMarriage,
          builder: (context, state) => const ReadBeforeMarriageScreen(),
        ),
        GoRoute(
          path: Routes.bookDetail,
          builder: (context, state) {
            final extra = state.extra;
            return BookDetailScreen(book: extra is LibraryBook ? extra : null);
          },
        ),
        GoRoute(
          path: Routes.emergency,
          builder: (context, state) => const EmergencyScreen(),
        ),
        GoRoute(
          path: Routes.admin,
          builder: (context, state) => const AdminScreen(),
        ),
        GoRoute(
          path: Routes.adminTable,
          builder: (context, state) {
            final extra = state.extra;
            return extra is AdminTableConfig
                ? AdminTableScreen(config: extra)
                : const AdminScreen();
          },
        ),
        GoRoute(
          path: Routes.adminEdit,
          builder: (context, state) {
            final extra = state.extra;
            return extra is AdminEditArgs
                ? AdminEditScreen(args: extra)
                : const AdminScreen();
          },
        ),
        GoRoute(
          path: Routes.deleteAccount,
          builder: (context, state) => const DeleteAccountScreen(),
        ),
        GoRoute(
          path: Routes.settings,
          builder: (context, state) => const SettingsScreen(),
        ),
        GoRoute(
          path: Routes.articleDetail,
          builder: (context, state) {
            final extra = state.extra;
            return ArticleReaderScreen(
              article: extra is ArticleModel ? extra : null,
            );
          },
        ),
        GoRoute(
          path: Routes.course,
          builder: (context, state) => const CourseHomeScreen(),
        ),
        GoRoute(
          path: Routes.lesson,
          builder: (context, state) {
            final extra = state.extra;
            return LessonDetailScreen(lesson: extra is LessonModel ? extra : null);
          },
        ),
        GoRoute(
          path: Routes.checkIn,
          builder: (context, state) => const DailyCheckInScreen(),
        ),
        GoRoute(
          path: Routes.socialDetox,
          builder: (context, state) => const SocialDetoxScreen(),
        ),
        GoRoute(
          path: Routes.community,
          builder: (context, state) => const CommunityScreen(),
        ),
        GoRoute(
          path: Routes.profile,
          builder: (context, state) => const MyProfileScreen(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _authProvider?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => LanguageProvider(authService: _authService),
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        if (_authProvider != null)
          ChangeNotifierProvider<AuthProvider>.value(value: _authProvider!),
        if (widget.supabaseConfigured) ...[
          ChangeNotifierProvider<AssessmentProvider>(
            create: (_) => AssessmentProvider(AssessmentService()),
          ),
          ChangeNotifierProvider<LibraryProvider>(
            create: (_) => LibraryProvider(LibraryService()),
          ),
          ChangeNotifierProvider<ArticleProvider>(
            create: (_) => ArticleProvider(ArticleService()),
          ),
          ChangeNotifierProvider<CourseProvider>(
            create: (_) => CourseProvider(CourseService()),
          ),
          ChangeNotifierProvider<CheckInProvider>(
            create: (_) => CheckInProvider(CheckInService()),
          ),
          ChangeNotifierProvider<ChatProvider>(
            create: (_) => ChatProvider(AiChatService()),
          ),
        ],
      ],
      child: Consumer2<LanguageProvider, ThemeProvider>(
        builder: (context, language, theme, _) {
          return MaterialApp.router(
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)!.appTitle,
            theme: NaseehaTheme.light,
            darkTheme: NaseehaTheme.dark,
            themeMode: theme.themeMode,
            locale: language.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            routerConfig: _router,
          );
        },
      ),
    );
  }
}

class MyApp extends NaseehaApp {
  const MyApp({super.key, super.supabaseConfigured = false});
}