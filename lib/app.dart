import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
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
import 'screens/course_screen.dart';
import 'screens/delete_account_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/hadith_screen.dart';
import 'screens/home_screen.dart';
import 'screens/journey_screens.dart';
import 'screens/lesson_screen.dart';
import 'screens/login_screen.dart';
import 'screens/nikah_readiness_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quran_screen.dart';
import 'screens/read_before_marriage_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/splash_screen.dart';
import 'services/ai_chat_service.dart';
import 'services/article_service.dart';
import 'services/assessment_service.dart';
import 'services/auth_service.dart';
import 'services/checkin_service.dart';
import 'services/course_service.dart';
import 'services/library_service.dart';
import 'widgets/main_shell.dart';

enum _TransitionStyle { fadeScale, directionalSlide, sheetRise }

/// Builds calm, RTL-aware page transitions for GoRouter routes.
CustomTransitionPage<void> _calmPage(
  GoRouterState state,
  Widget child, {
  _TransitionStyle style = _TransitionStyle.directionalSlide,
}) {
  final duration = switch (style) {
    _TransitionStyle.fadeScale => const Duration(milliseconds: 360),
    _TransitionStyle.directionalSlide => const Duration(milliseconds: 320),
    _TransitionStyle.sheetRise => const Duration(milliseconds: 290),
  };

  final reverseDuration = switch (style) {
    _TransitionStyle.fadeScale => const Duration(milliseconds: 260),
    _TransitionStyle.directionalSlide => const Duration(milliseconds: 250),
    _TransitionStyle.sheetRise => const Duration(milliseconds: 230),
  };

  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: duration,
    reverseTransitionDuration: reverseDuration,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final directionSign = isRtl ? -1.0 : 1.0;

      if (style == _TransitionStyle.fadeScale) {
        final fade = CurvedAnimation(
          parent: animation,
          curve: NaseehaTheme.easeCalm,
          reverseCurve: Curves.easeInCubic,
        );
        final scale = Tween<double>(begin: 0.985, end: 1.0)
            .chain(CurveTween(curve: NaseehaTheme.easeCalm))
            .animate(animation);

        return FadeTransition(
          opacity: fade,
          child: ScaleTransition(
            scale: scale,
            child: child,
          ),
        );
      }

      if (style == _TransitionStyle.sheetRise) {
        final fade = Tween<double>(begin: 0.0, end: 1.0)
            .chain(
              CurveTween(
                curve: const Interval(0.0, 0.8, curve: Curves.easeOutCubic),
              ),
            )
            .animate(animation);
        final slide = Tween<Offset>(
          begin: const Offset(0, 0.05),
          end: Offset.zero,
        ).chain(CurveTween(curve: NaseehaTheme.easeCalm)).animate(animation);

        return FadeTransition(
          opacity: fade,
          child: SlideTransition(
            position: slide,
            child: child,
          ),
        );
      }

      // Default: calm directional slide + subtle depth nudge for the outgoing page.
      final enterFade = Tween<double>(begin: 0.0, end: 1.0)
          .chain(
            CurveTween(
              curve: const Interval(0.0, 0.85, curve: Curves.easeOutCubic),
            ),
          )
          .animate(animation);

      final enterSlide = Tween<Offset>(
        begin: Offset(0.055 * directionSign, 0),
        end: Offset.zero,
      ).chain(CurveTween(curve: NaseehaTheme.easeCalm)).animate(animation);

      final exitSlide = Tween<Offset>(
        begin: Offset.zero,
        end: Offset(-0.025 * directionSign, 0),
      ).chain(CurveTween(curve: NaseehaTheme.easeCalm)).animate(secondaryAnimation);

      final exitFade = Tween<double>(begin: 1.0, end: 0.94)
          .chain(CurveTween(curve: NaseehaTheme.easeCalm))
          .animate(secondaryAnimation);

      return SlideTransition(
        position: exitSlide,
        child: FadeTransition(
          opacity: exitFade,
          child: FadeTransition(
            opacity: enterFade,
            child: SlideTransition(
              position: enterSlide,
              child: child,
            ),
          ),
        ),
      );
    },
  );
}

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
                  pageBuilder: (context, state) => const NoTransitionPage<void>(
                    child: HomeScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.nikahReadiness,
                  pageBuilder: (context, state) => const NoTransitionPage<void>(
                    child: ReadinessIntroScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.hadith,
                  pageBuilder: (context, state) => const NoTransitionPage<void>(
                    child: HadithScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.articles,
                  pageBuilder: (context, state) => const NoTransitionPage<void>(
                    child: ArticlesScreen(),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: Routes.chat,
                  pageBuilder: (context, state) => const NoTransitionPage<void>(
                    child: ChatScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),

        // ----- Screens that open on top (no bottom bar) -----
        GoRoute(
          path: Routes.configuration,
          pageBuilder: (context, state) => _calmPage(
            state,
            const ConfigurationScreen(),
            style: _TransitionStyle.fadeScale,
          ),
        ),
        GoRoute(
          path: Routes.splash,
          pageBuilder: (context, state) => _calmPage(
            state,
            const SplashScreen(),
            style: _TransitionStyle.fadeScale,
          ),
        ),
        GoRoute(
          path: Routes.welcome,
          pageBuilder: (context, state) => _calmPage(
            state,
            const OnboardingScreen(),
            style: _TransitionStyle.fadeScale,
          ),
        ),
        GoRoute(
          path: Routes.login,
          pageBuilder: (context, state) => _calmPage(
            state,
            const LoginScreen(),
          ),
        ),
        GoRoute(
          path: Routes.signup,
          pageBuilder: (context, state) => _calmPage(
            state,
            const SignupScreen(),
          ),
        ),
        // Old readiness address now goes to the readiness tab.
        GoRoute(
          path: Routes.assessment,
          redirect: (context, state) => Routes.nikahReadiness,
        ),
        GoRoute(
          path: Routes.assessmentQuestion,
          pageBuilder: (context, state) => _calmPage(
            state,
            const ReadinessQuestionScreen(),
          ),
        ),
        GoRoute(
          path: Routes.assessmentResult,
          pageBuilder: (context, state) => _calmPage(
            state,
            const ReadinessResultScreen(),
          ),
        ),
        GoRoute(
          path: Routes.quran,
          pageBuilder: (context, state) => _calmPage(
            state,
            const QuranScreen(),
          ),
        ),
        GoRoute(
          path: Routes.readBeforeMarriage,
          pageBuilder: (context, state) => _calmPage(
            state,
            const ReadBeforeMarriageScreen(),
          ),
        ),
        GoRoute(
          path: Routes.bookDetail,
          pageBuilder: (context, state) {
            final extra = state.extra;
            return _calmPage(
              state,
              BookDetailScreen(book: extra is LibraryBook ? extra : null),
            );
          },
        ),
        GoRoute(
          path: Routes.emergency,
          pageBuilder: (context, state) => _calmPage(
            state,
            const EmergencyScreen(),
            style: _TransitionStyle.sheetRise,
          ),
        ),
        GoRoute(
          path: Routes.admin,
          pageBuilder: (context, state) => _calmPage(
            state,
            const AdminScreen(),
          ),
        ),
        GoRoute(
          path: Routes.adminTable,
          pageBuilder: (context, state) {
            final extra = state.extra;
            return _calmPage(
              state,
              extra is AdminTableConfig
                  ? AdminTableScreen(config: extra)
                  : const AdminScreen(),
            );
          },
        ),
        GoRoute(
          path: Routes.adminEdit,
          pageBuilder: (context, state) {
            final extra = state.extra;
            return _calmPage(
              state,
              extra is AdminEditArgs
                  ? AdminEditScreen(args: extra)
                  : const AdminScreen(),
            );
          },
        ),
        GoRoute(
          path: Routes.deleteAccount,
          pageBuilder: (context, state) => _calmPage(
            state,
            const DeleteAccountScreen(),
          ),
        ),
        GoRoute(
          path: Routes.settings,
          pageBuilder: (context, state) => _calmPage(
            state,
            const SettingsScreen(),
          ),
        ),
        GoRoute(
          path: Routes.articleDetail,
          pageBuilder: (context, state) {
            final extra = state.extra;
            return _calmPage(
              state,
              ArticleReaderScreen(
                article: extra is ArticleModel ? extra : null,
              ),
            );
          },
        ),
        GoRoute(
          path: Routes.course,
          pageBuilder: (context, state) => _calmPage(
            state,
            const CourseHomeScreen(),
          ),
        ),
        GoRoute(
          path: Routes.lesson,
          pageBuilder: (context, state) {
            final extra = state.extra;
            return _calmPage(
              state,
              LessonDetailScreen(lesson: extra is LessonModel ? extra : null),
            );
          },
        ),
        GoRoute(
          path: Routes.checkIn,
          pageBuilder: (context, state) => _calmPage(
            state,
            const DailyCheckInScreen(),
          ),
        ),
        GoRoute(
          path: Routes.socialDetox,
          pageBuilder: (context, state) => _calmPage(
            state,
            const SocialDetoxScreen(),
          ),
        ),
        GoRoute(
          path: Routes.community,
          pageBuilder: (context, state) => _calmPage(
            state,
            const CommunityScreen(),
          ),
        ),
        GoRoute(
          path: Routes.profile,
          pageBuilder: (context, state) => _calmPage(
            state,
            const MyProfileScreen(),
          ),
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
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)!.appTitle,
            theme: NaseehaTheme.light,
            darkTheme: NaseehaTheme.dark,
            themeMode: theme.themeMode,
            themeAnimationDuration: theme.themeAnimationDuration,
            themeAnimationCurve: theme.themeAnimationCurve,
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
