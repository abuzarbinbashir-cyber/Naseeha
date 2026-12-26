import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Semantic surface, ink, border, and accent tokens for Naseeha.
/// Smoothly interpolates during Light <-> Dark mode transitions.
@immutable
class NaseehaPalette extends ThemeExtension<NaseehaPalette> {
  const NaseehaPalette({
    required this.cream,
    required this.surfaceElevated,
    required this.surfaceMuted,
    required this.surfaceTinted,
    required this.border,
    required this.borderStrong,
    required this.inkPrimary,
    required this.inkSecondary,
    required this.inkMuted,
    required this.sageSoft,
    required this.navySoft,
    required this.gold,
    required this.goldSoft,
    required this.danger,
    required this.dangerSoft,
    required this.shadowColor,
    required this.cardGradientStart,
    required this.cardGradientEnd,
  });

  final Color cream;
  final Color surfaceElevated;
  final Color surfaceMuted;
  final Color surfaceTinted;
  final Color border;
  final Color borderStrong;
  final Color inkPrimary;
  final Color inkSecondary;
  final Color inkMuted;
  final Color sageSoft;
  final Color navySoft;
  final Color gold;
  final Color goldSoft;
  final Color danger;
  final Color dangerSoft;
  final Color shadowColor;
  final Color cardGradientStart;
  final Color cardGradientEnd;

  static const NaseehaPalette light = NaseehaPalette(
    cream: Color(0xFFF9F5EB),
    surfaceElevated: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFF1ECE0),
    surfaceTinted: Color(0xFFF4F7F4),
    border: Color(0xFFE5DEC9),
    borderStrong: Color(0xFFD2C8AE),
    inkPrimary: Color(0xFF142033),
    inkSecondary: Color(0xFF334155),
    inkMuted: Color(0xFF647080),
    sageSoft: Color(0xFFE2EFE7),
    navySoft: Color(0xFFE8EEF5),
    gold: Color(0xFF9A7B3E),
    goldSoft: Color(0xFFF5EFE0),
    danger: Color(0xFF9B2C2C),
    dangerSoft: Color(0xFFFDF2F2),
    shadowColor: Color(0xFF0F1D2E),
    cardGradientStart: Color(0xFFFFFFFF),
    cardGradientEnd: Color(0xFFFBF8F1),
  );

  static const NaseehaPalette dark = NaseehaPalette(
    cream: Color(0xFF0B1220),
    surfaceElevated: Color(0xFF131E30),
    surfaceMuted: Color(0xFF1A273D),
    surfaceTinted: Color(0xFF122324),
    border: Color(0xFF24344D),
    borderStrong: Color(0xFF334766),
    inkPrimary: Color(0xFFF1F5F9),
    inkSecondary: Color(0xFFD6DEE8),
    inkMuted: Color(0xFF8FA0B5),
    sageSoft: Color(0xFF153427),
    navySoft: Color(0xFF1C3048),
    gold: Color(0xFFD4B475),
    goldSoft: Color(0xFF2B2418),
    danger: Color(0xFFF08A8A),
    dangerSoft: Color(0xFF341B1E),
    shadowColor: Color(0xFF000000),
    cardGradientStart: Color(0xFF162236),
    cardGradientEnd: Color(0xFF111B2B),
  );

  @override
  NaseehaPalette copyWith({
    Color? cream,
    Color? surfaceElevated,
    Color? surfaceMuted,
    Color? surfaceTinted,
    Color? border,
    Color? borderStrong,
    Color? inkPrimary,
    Color? inkSecondary,
    Color? inkMuted,
    Color? sageSoft,
    Color? navySoft,
    Color? gold,
    Color? goldSoft,
    Color? danger,
    Color? dangerSoft,
    Color? shadowColor,
    Color? cardGradientStart,
    Color? cardGradientEnd,
  }) {
    return NaseehaPalette(
      cream: cream ?? this.cream,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      surfaceTinted: surfaceTinted ?? this.surfaceTinted,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      inkPrimary: inkPrimary ?? this.inkPrimary,
      inkSecondary: inkSecondary ?? this.inkSecondary,
      inkMuted: inkMuted ?? this.inkMuted,
      sageSoft: sageSoft ?? this.sageSoft,
      navySoft: navySoft ?? this.navySoft,
      gold: gold ?? this.gold,
      goldSoft: goldSoft ?? this.goldSoft,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      shadowColor: shadowColor ?? this.shadowColor,
      cardGradientStart: cardGradientStart ?? this.cardGradientStart,
      cardGradientEnd: cardGradientEnd ?? this.cardGradientEnd,
    );
  }

  @override
  NaseehaPalette lerp(covariant NaseehaPalette? other, double t) {
    if (other == null) return this;
    return NaseehaPalette(
      cream: Color.lerp(cream, other.cream, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      surfaceTinted: Color.lerp(surfaceTinted, other.surfaceTinted, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      inkPrimary: Color.lerp(inkPrimary, other.inkPrimary, t)!,
      inkSecondary: Color.lerp(inkSecondary, other.inkSecondary, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      sageSoft: Color.lerp(sageSoft, other.sageSoft, t)!,
      navySoft: Color.lerp(navySoft, other.navySoft, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      goldSoft: Color.lerp(goldSoft, other.goldSoft, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      cardGradientStart: Color.lerp(
        cardGradientStart,
        other.cardGradientStart,
        t,
      )!,
      cardGradientEnd: Color.lerp(cardGradientEnd, other.cardGradientEnd, t)!,
    );
  }
}

class NaseehaTheme {
  // Core brand colors (respectful deep green, warm cream, dark blue, crisp white)
  static const _green = Color(0xFF14532D);
  static const _greenDarkPrimary = Color(0xFF6DC29A);
  static const _cream = Color(0xFFF9F5EB);
  static const _navy = Color(0xFF1E293B);
  static const _navyDark = Color(0xFF0B1220);
  static const _white = Color(0xFFFFFFFF);
  static const _mistBlue = Color(0xFF93B8D8);

  // Shared radii, spacing, and calm motion tokens for widgets & screens
  static const double radiusSm = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 22;
  static const double radiusXl = 28;

  static const Duration motionFast = Duration(milliseconds: 180);
  static const Duration motionBase = Duration(milliseconds: 300);
  static const Duration motionSlow = Duration(milliseconds: 520);
  static const Curve easeCalm = Curves.easeOutCubic;
  static const Curve easeGentle = Curves.easeInOutCubic;

   /// Safe lookup for semantic Naseeha colors from any BuildContext.
  static NaseehaPalette palette(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<NaseehaPalette>() ??
        (theme.brightness == Brightness.dark
            ? NaseehaPalette.dark
            : NaseehaPalette.light);
  }

  /// Returns true when the user has enabled reduced motion in system settings.
  static bool reduceMotion(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);

  /// Soft directional elevation shadow that stays subtle on cream & dark navy.
  static List<BoxShadow> softShadow(BuildContext context, {bool strong = false}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final p = palette(context);
    return [
      BoxShadow(
        color: p.shadowColor.withValues(
          alpha: isDark ? (strong ? 0.34 : 0.22) : (strong ? 0.08 : 0.045),
        ),
        blurRadius: strong ? 28 : 18,
        offset: Offset(0, strong ? 12 : 6),
        spreadRadius: -4,
      ),
    ];
  }

  /// Expressive Urdu display/heading style (generous line height avoids Nastaliq clipping).
  static TextStyle urduDisplay(
    BuildContext context, {
    double fontSize = 26,
    FontWeight fontWeight = FontWeight.w600,
    Color? color,
    double height = 2.05,
  }) {
    final p = palette(context);
    return GoogleFonts.getFont(
      'Noto Nastaliq Urdu',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? p.inkPrimary,
      height: height,
      letterSpacing: 0,
    );
  }

  /// Crisp Urdu body/UI style suited for cards, lists, forms, and long reading.
  static TextStyle urduBody(
    BuildContext context, {
    double fontSize = 15.5,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double height = 1.8,
  }) {
    final p = palette(context);
    return GoogleFonts.getFont(
      'Noto Naskh Arabic',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? p.inkSecondary,
      height: height,
      letterSpacing: 0,
    );
  }

  /// Clean Arabic/Quranic reading style with generous vertical breathing room.
  static TextStyle arabicScript(
    BuildContext context, {
    double fontSize = 22,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double height = 2.1,
  }) {
    final p = palette(context);
    return GoogleFonts.getFont(
      'Noto Naskh Arabic',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? p.inkPrimary,
      height: height,
      letterSpacing: 0,
    );
  }

  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    palette: NaseehaPalette.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _green,
      brightness: Brightness.light,
    ).copyWith(
      primary: _green,
      onPrimary: _white,
      primaryContainer: const Color(0xFFE2EFE7),
      onPrimaryContainer: const Color(0xFF0B321B),
      secondary: _navy,
      onSecondary: _white,
      secondaryContainer: const Color(0xFFE8EEF5),
      onSecondaryContainer: const Color(0xFF142033),
      tertiary: const Color(0xFF9A7B3E),
      onTertiary: _white,
      tertiaryContainer: const Color(0xFFF5EFE0),
      onTertiaryContainer: const Color(0xFF4A3815),
      surface: _cream,
      onSurface: const Color(0xFF142033),
      onSurfaceVariant: const Color(0xFF566374),
      surfaceContainerLowest: _white,
      surfaceContainerLow: const Color(0xFFFDFBF6),
      surfaceContainer: const Color(0xFFF4EFE4),
      surfaceContainerHigh: const Color(0xFFEDE6D7),
      surfaceContainerHighest: const Color(0xFFE5DEC9),
      outline: const Color(0xFFCFC6B1),
      outlineVariant: const Color(0xFFE5DEC9),
      error: const Color(0xFF9B2C2C),
      onError: _white,
      errorContainer: const Color(0xFFFDF2F2),
      onErrorContainer: const Color(0xFF691818),
    ),
    overlayStyle: SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: _white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    palette: NaseehaPalette.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _greenDarkPrimary,
      brightness: Brightness.dark,
    ).copyWith(
      primary: _greenDarkPrimary,
      onPrimary: const Color(0xFF0A2418),
      primaryContainer: const Color(0xFF153427),
      onPrimaryContainer: const Color(0xFFC8EBD9),
      secondary: _mistBlue,
      onSecondary: const Color(0xFF0E1D2F),
      secondaryContainer: const Color(0xFF1C3048),
      onSecondaryContainer: const Color(0xFFD5E5F4),
      tertiary: const Color(0xFFD4B475),
      onTertiary: const Color(0xFF2B210B),
      tertiaryContainer: const Color(0xFF2B2418),
      onTertiaryContainer: const Color(0xFFF0DFBA),
      surface: _navyDark,
      onSurface: const Color(0xFFF1F5F9),
      onSurfaceVariant: const Color(0xFF9FB0C4),
      surfaceContainerLowest: const Color(0xFF080D18),
      surfaceContainerLow: const Color(0xFF101929),
      surfaceContainer: const Color(0xFF131E30),
      surfaceContainerHigh: const Color(0xFF19263C),
      surfaceContainerHighest: const Color(0xFF21314B),
      outline: const Color(0xFF334766),
      outlineVariant: const Color(0xFF24344D),
      error: const Color(0xFFF08A8A),
      onError: const Color(0xFF3B0C10),
      errorContainer: const Color(0xFF341B1E),
      onErrorContainer: const Color(0xFFF9CACA),
    ),
    overlayStyle: SystemUiOverlayStyle.light.copyWith(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: const Color(0xFF131E30),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required NaseehaPalette palette,
    required ColorScheme colorScheme,
    required SystemUiOverlayStyle overlayStyle,
  }) {
    final isDark = brightness == Brightness.dark;
    final textTheme = _buildTextTheme(brightness: brightness, palette: palette);
    final scaffoldBg = palette.cream;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      canvasColor: palette.surfaceElevated,
      extensions: [palette],
      textTheme: textTheme,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(
            backgroundColor: scaffoldBg,
          ),
          TargetPlatform.iOS: const CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: const CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(
            backgroundColor: scaffoldBg,
          ),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(
            backgroundColor: scaffoldBg,
          ),
          TargetPlatform.fuchsia: FadeForwardsPageTransitionsBuilder(
            backgroundColor: scaffoldBg,
          ),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: palette.inkPrimary,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        shadowColor: palette.shadowColor.withValues(alpha: isDark ? 0.35 : 0.08),
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        systemOverlayStyle: overlayStyle,
        iconTheme: IconThemeData(color: palette.inkPrimary, size: 22),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: palette.inkPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: palette.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shadowColor: palette.shadowColor.withValues(alpha: isDark ? 0.28 : 0.06),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLg),
          side: BorderSide(color: palette.border.withValues(alpha: isDark ? 0.85 : 0.9)),
        ),
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
      ),
      dividerTheme: DividerThemeData(
        color: palette.border,
        space: 1,
        thickness: 1,
      ),
      iconTheme: IconThemeData(
        color: palette.inkSecondary,
        size: 22,
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 70,
        elevation: 0,
        backgroundColor: palette.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        shadowColor: palette.shadowColor.withValues(alpha: isDark ? 0.35 : 0.08),
        indicatorColor: colorScheme.primary.withValues(alpha: isDark ? 0.18 : 0.12),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: colorScheme.primary, size: 23);
          }
          return IconThemeData(color: palette.inkMuted, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return textTheme.labelSmall!.copyWith(
            fontSize: 11.5,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? colorScheme.primary : palette.inkMuted,
            letterSpacing: 0,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: palette.surfaceMuted,
          disabledForegroundColor: palette.inkMuted,
          elevation: 0,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: palette.surfaceMuted,
          disabledForegroundColor: palette.inkMuted,
          elevation: 0,
          shadowColor: colorScheme.primary.withValues(alpha: 0.2),
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: palette.inkPrimary,
          backgroundColor: Colors.transparent,
          minimumSize: const Size(64, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          side: BorderSide(color: palette.borderStrong, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusMd),
          ),
          textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSm),
          ),
          textStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
        focusElevation: 3,
        hoverElevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? palette.surfaceElevated : _white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: textTheme.bodyMedium?.copyWith(color: palette.inkMuted),
        labelStyle: textTheme.bodyMedium?.copyWith(color: palette.inkMuted),
        floatingLabelStyle: textTheme.bodySmall?.copyWith(
          color: colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
        prefixIconColor: palette.inkMuted,
        suffixIconColor: palette.inkMuted,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: palette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: palette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: colorScheme.error, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          borderSide: BorderSide(color: colorScheme.error, width: 1.6),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: palette.surfaceMuted,
        selectedColor: colorScheme.primaryContainer,
        secondarySelectedColor: colorScheme.primaryContainer,
        side: BorderSide(color: palette.border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSm),
        ),
        labelStyle: textTheme.labelMedium?.copyWith(
          color: palette.inkSecondary,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onPrimaryContainer,
          fontWeight: FontWeight.w700,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colorScheme.primary,
        textColor: palette.inkPrimary,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusXl),
          side: BorderSide(color: palette.border),
        ),
        titleTextStyle: textTheme.titleLarge?.copyWith(color: palette.inkPrimary),
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: palette.inkSecondary),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: palette.surfaceElevated,
        showDragHandle: true,
        dragHandleColor: palette.borderStrong,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusXl)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isDark ? const Color(0xFF1F2F47) : _navy,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: _white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        elevation: 3,
      ),
      tabBarTheme: TabBarThemeData(
        dividerColor: palette.border,
        labelColor: colorScheme.primary,
        unselectedLabelColor: palette.inkMuted,
        labelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        unselectedLabelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
        indicatorColor: colorScheme.primary,
        indicatorSize: TabBarIndicatorSize.label,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: palette.surfaceElevated,
        surfaceTintColor: Colors.transparent,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
          side: BorderSide(color: palette.border),
        ),
        textStyle: textTheme.bodyMedium?.copyWith(color: palette.inkPrimary),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.primary,
        linearTrackColor: palette.surfaceMuted,
        circularTrackColor: palette.surfaceMuted,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.onPrimary;
          return palette.inkMuted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return palette.surfaceMuted;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.transparent;
          return palette.borderStrong;
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide(color: palette.borderStrong, width: 1.4),
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return Colors.transparent;
        }),
        checkColor: WidgetStatePropertyAll(colorScheme.onPrimary),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return colorScheme.primary;
          return palette.inkMuted;
        }),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1F2F47) : _navy,
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: textTheme.labelSmall?.copyWith(color: _white),
        waitDuration: const Duration(milliseconds: 450),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colorScheme.primary,
        selectionColor: colorScheme.primary.withValues(alpha: 0.22),
        selectionHandleColor: colorScheme.primary,
      ),
    );
  }

  static TextTheme _buildTextTheme({
    required Brightness brightness,
    required NaseehaPalette palette,
  }) {
    final seed = brightness == Brightness.dark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;
    final latin = GoogleFonts.plusJakartaSansTextTheme(seed);
    final naskhFallback = GoogleFonts.getFont('Noto Naskh Arabic').fontFamily;
    final fallback = <String>[
      ?naskhFallback,
    ];

    TextStyle refine(
      TextStyle? base, {
      required double fontSize,
      required FontWeight fontWeight,
      required double height,
      required Color color,
      double letterSpacing = 0,
    }) {
      return (base ?? const TextStyle()).copyWith(
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
        color: color,
        letterSpacing: letterSpacing,
        fontFamilyFallback: fallback,
      );
    }

    return latin.copyWith(
      displayLarge: refine(
        latin.displayLarge,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        height: 1.2,
        color: palette.inkPrimary,
        letterSpacing: -0.6,
      ),
      displayMedium: refine(
        latin.displayMedium,
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.24,
        color: palette.inkPrimary,
        letterSpacing: -0.4,
      ),
      displaySmall: refine(
        latin.displaySmall,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.28,
        color: palette.inkPrimary,
        letterSpacing: -0.2,
      ),
      headlineLarge: refine(
        latin.headlineLarge,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.32,
        color: palette.inkPrimary,
      ),
      headlineMedium: refine(
        latin.headlineMedium,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: palette.inkPrimary,
      ),
      headlineSmall: refine(
        latin.headlineSmall,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.38,
        color: palette.inkPrimary,
      ),
      titleLarge: refine(
        latin.titleLarge,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.36,
        color: palette.inkPrimary,
      ),
      titleMedium: refine(
        latin.titleMedium,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: palette.inkPrimary,
      ),
      titleSmall: refine(
        latin.titleSmall,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.42,
        color: palette.inkPrimary,
      ),
      bodyLarge: refine(
        latin.bodyLarge,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: palette.inkSecondary,
      ),
      bodyMedium: refine(
        latin.bodyMedium,
        fontSize: 14.5,
        fontWeight: FontWeight.w400,
        height: 1.58,
        color: palette.inkSecondary,
      ),
      bodySmall: refine(
        latin.bodySmall,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: palette.inkMuted,
      ),
      labelLarge: refine(
        latin.labelLarge,
        fontSize: 14.5,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: palette.inkPrimary,
      ),
      labelMedium: refine(
        latin.labelMedium,
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: palette.inkSecondary,
      ),
      labelSmall: refine(
        latin.labelSmall,
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        height: 1.28,
        color: palette.inkMuted,
      ),
    );
  }
}
