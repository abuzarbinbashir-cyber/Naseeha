import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/routes.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../providers/auth_provider.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/naseeha_app_bar.dart';
import '../widgets/primary_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _errorMessage;
  bool _isLoading = false;
  bool _emailVerificationRequired = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _emailVerificationRequired = false;
    });
    try {
      final response = await context.read<AuthProvider>().signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        name: _nameController.text.trim(),
      );
      if (!mounted) return;
      if (response.session != null) {
        context.go(Routes.home);
      } else {
        setState(() => _emailVerificationRequired = true);
      }
    } on AuthException catch (error) {
      if (mounted) setState(() => _errorMessage = error.message);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  InputDecoration _fieldDecoration({
    required BuildContext context,
    required String label,
    required IconData icon,
    required bool isDark,
    required bool isUrdu,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);

    final labelStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
            color: palette.inkMuted,
            height: 1.5,
          )
        : theme.textTheme.bodyMedium?.copyWith(color: palette.inkMuted);

    final floatingStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: colors.primary,
            height: 1.4,
          )
        : theme.textTheme.bodySmall?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w600,
          );

    final errorStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 12.8,
            fontWeight: FontWeight.w500,
            color: palette.danger,
            height: 1.55,
          )
        : theme.textTheme.bodySmall?.copyWith(
            color: palette.danger,
            fontWeight: FontWeight.w500,
          );

    return InputDecoration(
      labelText: label,
      labelStyle: labelStyle,
      floatingLabelStyle: floatingStyle,
      errorStyle: errorStyle,
      filled: true,
      fillColor: isDark
          ? palette.surfaceMuted.withValues(alpha: 0.55)
          : palette.cream.withValues(alpha: 0.65),
      prefixIcon: Padding(
        padding: const EdgeInsetsDirectional.only(start: 14, end: 10),
        child: Icon(icon, size: 21, color: colors.primary),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 46, minHeight: 24),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: isUrdu ? 14 : 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
        borderSide: BorderSide(color: palette.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
        borderSide: BorderSide(
          color: palette.border.withValues(alpha: isDark ? 0.95 : 1.0),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
        borderSide: BorderSide(color: colors.primary, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
        borderSide: BorderSide(color: palette.danger, width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(NaseehaTheme.radiusMd),
        borderSide: BorderSide(color: palette.danger, width: 1.6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final palette = NaseehaTheme.palette(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUrdu = Localizations.localeOf(context).languageCode == 'ur';
    final strings = AppLocalizations.of(context)!;

    final titleStyle = isUrdu
        ? NaseehaTheme.urduDisplay(
            context,
            fontSize: 26,
            fontWeight: FontWeight.w600,
            color: palette.inkPrimary,
            height: 2.0,
          )
        : theme.textTheme.headlineSmall?.copyWith(
            fontSize: 22,
            color: palette.inkPrimary,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          );

    final switchBtnStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
            color: colors.primary,
            height: 1.55,
          )
        : theme.textTheme.labelLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w600,
          );

    final errorBannerStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 13.8,
            fontWeight: FontWeight.w500,
            color: colors.onErrorContainer,
            height: 1.7,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: colors.onErrorContainer,
            fontWeight: FontWeight.w500,
            height: 1.45,
          );

    final verificationStyle = isUrdu
        ? NaseehaTheme.urduBody(
            context,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: colors.onPrimaryContainer,
            height: 1.75,
          )
        : theme.textTheme.bodyMedium?.copyWith(
            color: colors.onPrimaryContainer,
            fontWeight: FontWeight.w500,
            height: 1.5,
          );

    return Scaffold(
      backgroundColor: palette.cream,
      appBar: NaseehaAppBar(title: Text(strings.signUp)),
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: isDark
                  ? const [
                      Color(0xFF0B1220),
                      Color(0xFF0E1D23),
                      Color(0xFF0B1220),
                    ]
                  : const [
                      Color(0xFFFBF8F1),
                      Color(0xFFF3F6F1),
                      Color(0xFFF8F2E5),
                    ],
            ),
          ),
          child: Stack(
            children: [
              PositionedDirectional(
                top: -64,
                end: -78,
                child: Opacity(
                  opacity: isDark ? 0.42 : 0.56,
                  child: GeometricMotif(
                    size: 224,
                    color: isDark ? palette.gold : colors.primary,
                  ),
                ),
              ),
              PositionedDirectional(
                bottom: -86,
                start: -86,
                child: Opacity(
                  opacity: isDark ? 0.34 : 0.44,
                  child: GeometricMotif(
                    size: 220,
                    color: isDark ? colors.primary : colors.secondary,
                  ),
                ),
              ),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Form(
                      key: _formKey,
                      child: ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 20,
                        ),
                        shrinkWrap: true,
                        children: [
                          // Medallion emblem echoing splash & onboarding.
                          Center(
                            child: Container(
                              width: 82,
                              height: 82,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: palette.surfaceElevated,
                                border: Border.all(
                                  color: palette.gold.withValues(
                                    alpha: isDark ? 0.34 : 0.28,
                                  ),
                                  width: 1.1,
                                ),
                                boxShadow: NaseehaTheme.softShadow(context),
                              ),
                              child: Center(
                                child: GeometricMotif(
                                  size: 62,
                                  color: colors.primary,
                                ),
                              ),
                            ),
                          )
                              .animate()
                              .fadeIn(
                                duration: const Duration(milliseconds: 360),
                                curve: NaseehaTheme.easeCalm,
                              )
                              .scale(
                                begin: const Offset(0.92, 0.92),
                                end: const Offset(1.0, 1.0),
                                duration: const Duration(milliseconds: 400),
                                curve: NaseehaTheme.easeCalm,
                              ),
                          const SizedBox(height: 16),
                          Text(
                            strings.welcomeTitle,
                            textAlign: TextAlign.center,
                            style: titleStyle,
                          )
                              .animate(delay: const Duration(milliseconds: 60))
                              .fadeIn(
                                duration: const Duration(milliseconds: 360),
                                curve: NaseehaTheme.easeCalm,
                              )
                              .slideY(
                                begin: 0.06,
                                end: 0,
                                duration: const Duration(milliseconds: 360),
                                curve: NaseehaTheme.easeCalm,
                              ),
                          const SizedBox(height: 10),
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 26,
                                  height: 1,
                                  color: palette.gold.withValues(alpha: 0.5),
                                ),
                                const SizedBox(width: 7),
                                Transform.rotate(
                                  angle: 0.785398,
                                  child: Container(
                                    width: 5,
                                    height: 5,
                                    decoration: BoxDecoration(
                                      color: palette.gold.withValues(alpha: 0.8),
                                      borderRadius: BorderRadius.circular(1.2),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 7),
                                Container(
                                  width: 26,
                                  height: 1,
                                  color: palette.gold.withValues(alpha: 0.5),
                                ),
                              ],
                            ),
                          )
                              .animate(delay: const Duration(milliseconds: 110))
                              .fadeIn(
                                duration: const Duration(milliseconds: 340),
                                curve: NaseehaTheme.easeCalm,
                              ),
                          const SizedBox(height: 24),
                          // Elevated hairline-bordered registration card.
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: LinearGradient(
                                begin: AlignmentDirectional.topStart,
                                end: AlignmentDirectional.bottomEnd,
                                colors: [
                                  palette.cardGradientStart,
                                  palette.cardGradientEnd,
                                ],
                              ),
                              border: Border.all(
                                color: palette.border.withValues(
                                  alpha: isDark ? 0.9 : 0.95,
                                ),
                                width: 1,
                              ),
                              boxShadow: NaseehaTheme.softShadow(
                                context,
                                strong: true,
                              ),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Stack(
                              children: [
                                // Subtle top hairline accent bridging deep green & muted gold.
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  child: Container(
                                    height: 3,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          colors.primary,
                                          palette.gold.withValues(alpha: 0.72),
                                          colors.secondary.withValues(alpha: 0.65),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    22,
                                    26,
                                    22,
                                    22,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      TextFormField(
                                        controller: _nameController,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        autofillHints: const [
                                          AutofillHints.name,
                                        ],
                                        textInputAction: TextInputAction.next,
                                        style: theme.textTheme.bodyLarge
                                            ?.copyWith(
                                              color: palette.inkPrimary,
                                            ),
                                        decoration: _fieldDecoration(
                                          context: context,
                                          label: strings.fullName,
                                          icon: Icons.person_outline_rounded,
                                          isDark: isDark,
                                          isUrdu: isUrdu,
                                        ),
                                        validator: (value) =>
                                            value == null ||
                                                value.trim().isEmpty
                                            ? strings.requiredField
                                            : null,
                                      ),
                                      const SizedBox(height: 16),
                                      TextFormField(
                                        controller: _emailController,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        autofillHints: const [
                                          AutofillHints.email,
                                        ],
                                        textInputAction: TextInputAction.next,
                                        style: theme.textTheme.bodyLarge
                                            ?.copyWith(
                                              color: palette.inkPrimary,
                                            ),
                                        decoration: _fieldDecoration(
                                          context: context,
                                          label: strings.email,
                                          icon: Icons.email_outlined,
                                          isDark: isDark,
                                          isUrdu: isUrdu,
                                        ),
                                        validator: (value) =>
                                            value == null ||
                                                value.trim().isEmpty
                                            ? strings.requiredField
                                            : null,
                                      ),
                                      const SizedBox(height: 16),
                                      TextFormField(
                                        controller: _passwordController,
                                        obscureText: true,
                                        autofillHints: const [
                                          AutofillHints.newPassword,
                                        ],
                                        textInputAction: TextInputAction.done,
                                        onFieldSubmitted: (_) => _signUp(),
                                        style: theme.textTheme.bodyLarge
                                            ?.copyWith(
                                              color: palette.inkPrimary,
                                            ),
                                        decoration: _fieldDecoration(
                                          context: context,
                                          label: strings.password,
                                          icon: Icons.lock_outline_rounded,
                                          isDark: isDark,
                                          isUrdu: isUrdu,
                                        ),
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return strings.requiredField;
                                          }
                                          if (value.length < 8) {
                                            return strings.passwordTooShort;
                                          }
                                          return null;
                                        },
                                      ),
                                      AnimatedSize(
                                        duration: NaseehaTheme.motionBase,
                                        curve: NaseehaTheme.easeCalm,
                                        child: AnimatedSwitcher(
                                          duration: NaseehaTheme.motionFast,
                                          child: _errorMessage == null
                                              ? const SizedBox.shrink(
                                                  key: ValueKey('no_error'),
                                                )
                                              : Padding(
                                                  key: const ValueKey(
                                                    'has_error',
                                                  ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 16,
                                                      ),
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 14,
                                                          vertical: 12,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: palette.dangerSoft,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            NaseehaTheme
                                                                .radiusSm,
                                                          ),
                                                      border: Border.all(
                                                        color: palette.danger
                                                            .withValues(
                                                              alpha: isDark
                                                                  ? 0.36
                                                                  : 0.24,
                                                            ),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 2,
                                                              ),
                                                          child: Icon(
                                                            Icons
                                                                .error_outline_rounded,
                                                            size: 18,
                                                            color:
                                                                palette.danger,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            _errorMessage!,
                                                            style:
                                                                errorBannerStyle,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                        ),
                                      ),
                                      AnimatedSize(
                                        duration: NaseehaTheme.motionBase,
                                        curve: NaseehaTheme.easeCalm,
                                        child: AnimatedSwitcher(
                                          duration: NaseehaTheme.motionFast,
                                          child: !_emailVerificationRequired
                                              ? const SizedBox.shrink(
                                                  key: ValueKey('no_verify'),
                                                )
                                              : Padding(
                                                  key: const ValueKey(
                                                    'has_verify',
                                                  ),
                                                  padding:
                                                      const EdgeInsets.only(
                                                        top: 16,
                                                      ),
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 14,
                                                          vertical: 12,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: palette.sageSoft,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            NaseehaTheme
                                                                .radiusSm,
                                                          ),
                                                      border: Border.all(
                                                        color: colors.primary
                                                            .withValues(
                                                              alpha: isDark
                                                                  ? 0.32
                                                                  : 0.2,
                                                            ),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 2,
                                                              ),
                                                          child: Icon(
                                                            Icons
                                                                .mark_email_read_outlined,
                                                            size: 19,
                                                            color:
                                                                colors.primary,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: 10,
                                                        ),
                                                        Expanded(
                                                          child: Text(
                                                            strings
                                                                .emailVerification,
                                                            style:
                                                                verificationStyle,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                        ),
                                      ),
                                      const SizedBox(height: 22),
                                      PrimaryButton(
                                        label: strings.signUp,
                                        isLoading: _isLoading,
                                        onPressed: _signUp,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                              .animate(delay: const Duration(milliseconds: 140))
                              .fadeIn(
                                duration: const Duration(milliseconds: 380),
                                curve: NaseehaTheme.easeCalm,
                              )
                              .slideY(
                                begin: 0.045,
                                end: 0,
                                duration: const Duration(milliseconds: 380),
                                curve: NaseehaTheme.easeCalm,
                              ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: TextButton(
                              onPressed: () => context.go(Routes.login),
                              style: TextButton.styleFrom(
                                minimumSize: const Size.fromHeight(50),
                                backgroundColor: palette.surfaceElevated
                                    .withValues(alpha: isDark ? 0.5 : 0.72),
                                foregroundColor: colors.primary,
                                side: BorderSide(
                                  color: palette.border,
                                  width: 1,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    NaseehaTheme.radiusMd,
                                  ),
                                ),
                              ),
                              child: Text(
                                '${strings.haveAccount} ${strings.signIn}',
                                textAlign: TextAlign.center,
                                style: switchBtnStyle,
                              ),
                            ),
                          )
                              .animate(delay: const Duration(milliseconds: 220))
                              .fadeIn(
                                duration: const Duration(milliseconds: 340),
                                curve: NaseehaTheme.easeCalm,
                              )
                              .slideY(
                                begin: 0.04,
                                end: 0,
                                duration: const Duration(milliseconds: 340),
                                curve: NaseehaTheme.easeCalm,
                              ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
