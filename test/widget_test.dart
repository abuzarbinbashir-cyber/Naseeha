import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:naseeha/app.dart';
import 'package:naseeha/l10n/app_localizations.dart';
import 'package:naseeha/providers/language_provider.dart';
import 'package:naseeha/providers/theme_provider.dart';
import 'package:naseeha/screens/configuration_screen.dart';
import 'package:naseeha/screens/onboarding_screen.dart';
import 'package:naseeha/widgets/naseeha_app_bar.dart';

void main() {
  testWidgets('page app bar navigates back and home', (
    WidgetTester tester,
  ) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => context.push('/detail'),
                child: const Text('Open detail'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/detail',
          builder: (context, state) =>
              const Scaffold(appBar: NaseehaAppBar(title: Text('Detail'))),
        ),
      ],
      initialLocation: '/home',
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
    await tester.tap(find.text('Open detail'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text('Open detail'), findsOneWidget);

    await tester.tap(find.text('Open detail'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Open detail'), findsOneWidget);
  });

  testWidgets('app follows device brightness in system theme mode', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final configuration = find.byType(ConfigurationScreen);
    expect(Theme.of(tester.element(configuration)).brightness, Brightness.dark);

    tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
    await tester.pumpAndSettle();

    expect(
      Theme.of(tester.element(configuration)).brightness,
      Brightness.light,
    );
  });

  test('theme provider supports returning to system mode', () {
    final theme = ThemeProvider();

    theme.setThemeMode(ThemeMode.dark);
    expect(theme.themeMode, ThemeMode.dark);

    theme.setThemeMode(ThemeMode.system);
    expect(theme.themeMode, ThemeMode.system);
  });

  testWidgets('shows Urdu setup guidance until Supabase is configured', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(ConfigurationScreen), findsOneWidget);
    expect(find.text('اپنا Supabase پروجیکٹ منسلک کریں'), findsOneWidget);
  });

  testWidgets('onboarding scrolls on a compact mobile viewport', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => LanguageProvider(),
        child: MaterialApp(
          locale: const Locale('ur'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const OnboardingScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('نصیحت'), findsOneWidget);
  });
}
