// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Naseeha';

  @override
  String get welcomeTitle => 'Guidance for family life';

  @override
  String get welcomeBody =>
      'A calm space for learning, reflection, and trusted support.';

  @override
  String get continueLabel => 'Continue';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Create account';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get fullName => 'Name';

  @override
  String get home => 'Home';

  @override
  String get assessment => 'Readiness';

  @override
  String get articles => 'Articles';

  @override
  String get chat => 'Naseeha AI';

  @override
  String get emergency => 'Get help now';

  @override
  String get settings => 'Settings';

  @override
  String get admin => 'Content administration';

  @override
  String get signOut => 'Sign out';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get urdu => 'Urdu';

  @override
  String get themeMode => 'Appearance';

  @override
  String get systemTheme => 'Use device setting';

  @override
  String get lightMode => 'Light mode';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get configurationTitle => 'Connect your Supabase project';

  @override
  String get configurationBody =>
      'Add your project URL and publishable key to the local .env file. No credentials are included in this app.';

  @override
  String get assessmentPending =>
      'Assessment questions will appear after the approved Supabase schema and question content are connected.';

  @override
  String get articlesPending =>
      'Articles will appear here after scholar-approved content and the Supabase schema are provided.';

  @override
  String get chatPending =>
      'Naseeha AI is not connected yet. It will only be enabled after a secure server-side AI function and safety review are configured.';

  @override
  String get adminPending =>
      'The administration panel is a structure only. Admin access and content changes require server-enforced authorization and the approved database schema.';

  @override
  String get emergencyTitle => 'Your safety comes first';

  @override
  String get emergencyBody =>
      'If you are in immediate danger, contact local emergency services or move to a safer place if you can. Reach out to someone you trust. Do not wait for an app response.';

  @override
  String get scholarPlaceholder =>
      'Scholar-approved references and guidance will be added here after review.';

  @override
  String get emailVerification => 'Check your email for a verification link.';

  @override
  String get somethingWentWrong => 'Something went wrong. Please try again.';

  @override
  String get requiredField => 'This field is required.';

  @override
  String get passwordTooShort => 'Use at least 8 characters.';

  @override
  String get noAccount => 'New to Naseeha?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get profile => 'Profile';

  @override
  String get privacySettings => 'Privacy settings';

  @override
  String get savedReading => 'Saved reading';

  @override
  String get course => 'Marriage course';

  @override
  String get community => 'Community guidelines';

  @override
  String get onboardingTitle => 'A thoughtful start';

  @override
  String get onboardingBody =>
      'Choose the topics and pace that feel right. You can change your preferences later.';

  @override
  String get notConfigured => 'Not configured';

  @override
  String get back => 'Back';

  @override
  String get openAssessment => 'Start readiness reflection';

  @override
  String get openArticles => 'Browse reading';

  @override
  String get openChat => 'Open chat';

  @override
  String get safetyNote =>
      'This app is not an emergency service or a substitute for qualified professional or religious advice.';
}
