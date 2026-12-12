import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// DeutschMate Color System - Gemini-inspired Dark Slate/Charcoal
/// with Blue-Violet-Cyan accents matching the AI Studio preview
class DeutschMateColors {
  DeutschMateColors._();

  // ==================== BRAND ACCENTS (Gemini Palette) ====================
  static const Color bluePrimary = Color(0xFF2563EB);      // Primary Blue
  static const Color blueGlow = Color(0xFF3B82F6);         // Blue Glow
  static const Color violetPrimary = Color(0xFF7C3AED);    // Primary Violet
  static const Color violetGlow = Color(0xFFA855F7);       // Violet Glow
  static const Color cyanPrimary = Color(0xFF06B6D4);      // Primary Cyan
  static const Color cyanGlow = Color(0xFF22D3EE);         // Cyan Glow
  static const Color emerald = Color(0xFF10B981);          // Success/Green
  static const Color amber = Color(0xFFF59E0B);            // Warning/Amber
  static const Color rose = Color(0xFFF43F5E);             // Error/Rose

  // ==================== DARK MODE (DEFAULT) ====================
  // Deep slate/charcoal canvas - matching Gemini dark theme
  static const Color canvas = Color(0xFF0A0F1D);           // Deepest background
  static const Color surface = Color(0xFF111827);          // Card/surface
  static const Color surfaceElevated = Color(0xFF1E293B);  // Elevated surface
  static const Color surfaceOverlay = Color(0xFF1F2A3A);   // Overlay/modal
  static const Color border = Color(0xFF1E293B);           // Subtle borders
  static const Color borderFocus = Color(0xFF334155);      // Focused borders

  // Text hierarchy
  static const Color textPrimary = Color(0xFFF8FAFC);      // Primary text
  static const Color textSecondary = Color(0xFFCBD5E1);    // Secondary text
  static const Color textMuted = Color(0xFF94A3B8);        // Muted text
  static const Color textDisabled = Color(0xFF64748B);     // Disabled text

  // ==================== LIGHT MODE ====================
  static const Color lightCanvas = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFF1F5F9);
  static const Color lightSurfaceOverlay = Color(0xFFE2E8F0);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightBorderFocus = Color(0xFFCBD5E1);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF334155);
  static const Color lightTextMuted = Color(0xFF64748B);
  static const Color lightTextDisabled = Color(0xFF94A3B8);

  // ==================== VOCAB NEON (Specialized) ====================
  static const Color vocabBlack = Color(0xFF09090B);
  static const Color vocabCard = Color(0xFF111118);
  static const Color vocabNeonRed = Color(0xFFFF1744);
  static const Color vocabViolet = Color(0xFF7C3AED);
  static const Color vocabVioletSoft = Color(0xFFA855F7);
  static const Color vocabVioletText = Color(0xFFD8B4FE);

  // ==================== GRADIENTS ====================
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [bluePrimary, violetPrimary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cyanGradient = LinearGradient(
    colors: [cyanPrimary, bluePrimary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [surface, surfaceElevated],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glowGradient = LinearGradient(
    colors: [blueGlow, violetGlow, cyanGlow],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ==================== LEGACY ALIASES (for backward compatibility) ====================
  // These map old theme color names to new Gemini palette
  static const Color indigo = bluePrimary;
  static const Color royalBlue = bluePrimary;
  static const Color crimson = rose;
  static const Color darkMuted = textMuted;
  static const Color lightMuted = lightTextMuted;
  static const Color darkSurface = surface;
  static const Color darkBorder = border;
  static const Color darkText = textPrimary;
  static const Color lightText = lightTextPrimary;
  static const Color darkNested = surfaceElevated;
  static const Color emeraldLight = Color(0xFF34D399);
  static const Color amberLight = Color(0xFFFBBF24);
  static const Color darkSecondary = Color(0xFF334155);
  static const Color lightSecondary = Color(0xFFE2E8F0);
  static const Color emeraldDark = Color(0xFF047857);
  static const Color darkCanvas = canvas;
  static const Color darkSecondaryAlias = surfaceElevated;

class AppTheme {
  AppTheme._();

  static const TextStyle tabularStyle = TextStyle(
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// Dark Theme (Default) - Gemini-inspired
  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: DeutschMateColors.canvas,
      colorScheme: const ColorScheme.dark(
        primary: DeutschMateColors.bluePrimary,
        secondary: DeutschMateColors.violetPrimary,
        tertiary: DeutschMateColors.cyanPrimary,
        surface: DeutschMateColors.surface,
        surfaceContainer: DeutschMateColors.surfaceElevated,
        surfaceContainerHigh: DeutschMateColors.surfaceOverlay,
        outline: DeutschMateColors.border,
        outlineVariant: DeutschMateColors.borderFocus,
        error: DeutschMateColors.rose,
        onPrimary: DeutschMateColors.textPrimary,
        onSecondary: DeutschMateColors.textPrimary,
        onSurface: DeutschMateColors.textPrimary,
        onError: DeutschMateColors.textPrimary,
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: DeutschMateColors.textPrimary,
        displayColor: DeutschMateColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        scrolledUnderElevation: 0,
        centerTitle: false,
        backgroundColor: DeutschMateColors.canvas,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: DeutschMateColors.textPrimary,
        ),
        iconTheme: IconThemeData(color: DeutschMateColors.textPrimary),
        actionsIconTheme: IconThemeData(color: DeutschMateColors.textPrimary),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DeutschMateColors.surface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: DeutschMateColors.bluePrimary.withValues(alpha: 0.16),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: DeutschMateColors.bluePrimary,
            );
          }
          return GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: DeutschMateColors.textMuted,
          );
        }),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: DeutschMateColors.bluePrimary,
        unselectedLabelColor: DeutschMateColors.textMuted,
        indicatorColor: DeutschMateColors.bluePrimary,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w500),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: DeutschMateColors.surfaceElevated,
        contentTextStyle: GoogleFonts.plusJakartaSans(color: DeutschMateColors.textPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actionTextColor: DeutschMateColors.cyanPrimary,
      ),
      cardTheme: CardThemeData(
        color: DeutschMateColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.black.withValues(alpha: 0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: DeutschMateColors.border, width: 1),
        ),
        margin: const EdgeInsets.all(0),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: DeutschMateColors.surfaceOverlay,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: DeutschMateColors.border, width: 1),
        ),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: DeutschMateColors.textPrimary,
        ),
        contentTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          color: DeutschMateColors.textSecondary,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: DeutschMateColors.surfaceOverlay,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        modalBackgroundColor: DeutschMateColors.surfaceOverlay,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DeutschMateColors.surfaceElevated,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.border, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: DeutschMateColors.bluePrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.rose, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.rose, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.border, width: 1),
        ),
        labelStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.textMuted,
          fontSize: 15,
        ),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.textDisabled,
          fontSize: 15,
        ),
        floatingLabelStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.bluePrimary,
          fontSize: 13,
        ),
        errorStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.rose,
          fontSize: 12,
        ),
        helperStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.textMuted,
          fontSize: 12,
        ),
        prefixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) return DeutschMateColors.bluePrimary;
          return DeutschMateColors.textMuted;
        }),
        suffixIconColor: WidgetStateColor.resolveWith((states) {
          if (states.contains(WidgetState.focused)) return DeutschMateColors.bluePrimary;
          return DeutschMateColors.textMuted;
        }),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DeutschMateColors.bluePrimary,
          foregroundColor: DeutschMateColors.textPrimary,
          disabledBackgroundColor: DeutschMateColors.border,
          disabledForegroundColor: DeutschMateColors.textDisabled,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.pressed)) {
              return DeutschMateColors.bluePrimary.withValues(alpha: 0.2);
            }
            if (states.contains(WidgetState.hovered)) {
              return DeutschMateColors.bluePrimary.withValues(alpha: 0.1);
            }
            return Colors.transparent;
          }),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: DeutschMateColors.bluePrimary,
          foregroundColor: DeutschMateColors.textPrimary,
          disabledBackgroundColor: DeutschMateColors.border,
          disabledForegroundColor: DeutschMateColors.textDisabled,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DeutschMateColors.bluePrimary,
          disabledForegroundColor: DeutschMateColors.textDisabled,
          side: BorderSide(color: DeutschMateColors.border, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ).copyWith(
          side: WidgetStateProperty.resolveWith<BorderSide>((states) {
            if (states.contains(WidgetState.hovered)) {
              return BorderSide(color: DeutschMateColors.bluePrimary, width: 2);
            }
            if (states.contains(WidgetState.focused)) {
              return BorderSide(color: DeutschMateColors.bluePrimary, width: 2);
            }
            return BorderSide(color: DeutschMateColors.border, width: 1.5);
          }),
          overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.pressed)) {
              return DeutschMateColors.bluePrimary.withValues(alpha: 0.1);
            }
            if (states.contains(WidgetState.hovered)) {
              return DeutschMateColors.bluePrimary.withValues(alpha: 0.05);
            }
            return Colors.transparent;
          }),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: DeutschMateColors.bluePrimary,
          disabledForegroundColor: DeutschMateColors.textDisabled,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: DeutschMateColors.textSecondary,
          disabledForegroundColor: DeutschMateColors.textDisabled,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.pressed)) {
              return DeutschMateColors.textSecondary.withValues(alpha: 0.1);
            }
            if (states.contains(WidgetState.hovered)) {
              return DeutschMateColors.textSecondary.withValues(alpha: 0.05);
            }
            return Colors.transparent;
          }),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: DeutschMateColors.surfaceElevated,
        disabledColor: DeutschMateColors.border,
        selectedColor: DeutschMateColors.bluePrimary.withValues(alpha: 0.16),
        secondarySelectedColor: DeutschMateColors.violetPrimary.withValues(alpha: 0.16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        labelStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          color: DeutschMateColors.textSecondary,
        ),
        secondaryLabelStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          color: DeutschMateColors.textPrimary,
        ),
        brightness: Brightness.dark,
        side: BorderSide(color: DeutschMateColors.border, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      dividerTheme: DividerThemeData(
        color: DeutschMateColors.border,
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        tileColor: Colors.transparent,
        selectedTileColor: DeutschMateColors.bluePrimary.withValues(alpha: 0.1),
        iconColor: DeutschMateColors.textMuted,
        textColor: DeutschMateColors.textPrimary,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: DeutschMateColors.textPrimary,
        ),
        subtitleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          color: DeutschMateColors.textSecondary,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      menuTheme: MenuThemeData(
        style: MenuStyle(
          backgroundColor: WidgetStateProperty.all(DeutschMateColors.surfaceOverlay),
          surfaceTintColor: WidgetStateProperty.all(Colors.transparent),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: DeutschMateColors.border),
            ),
          ),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: DeutschMateColors.bluePrimary,
        linearTrackColor: DeutschMateColors.border,
        circularTrackColor: DeutschMateColors.border,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: DeutschMateColors.bluePrimary,
        inactiveTrackColor: DeutschMateColors.border,
        thumbColor: DeutschMateColors.bluePrimary,
        overlayColor: DeutschMateColors.bluePrimary.withValues(alpha: 0.16),
        valueIndicatorColor: DeutschMateColors.bluePrimary,
        valueIndicatorTextStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.textPrimary,
          fontSize: 12,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DeutschMateColors.bluePrimary;
          return DeutschMateColors.textDisabled;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DeutschMateColors.bluePrimary.withValues(alpha: 0.4);
          }
          return DeutschMateColors.border;
        }),
        trackOutlineColor: WidgetStateProperty.all(DeutschMateColors.border),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DeutschMateColors.bluePrimary;
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(DeutschMateColors.textPrimary),
        side: BorderSide(color: DeutschMateColors.border, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return DeutschMateColors.bluePrimary;
          return DeutschMateColors.border;
        }),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: DeutschMateColors.bluePrimary,
        foregroundColor: DeutschMateColors.textPrimary,
        disabledBackgroundColor: DeutschMateColors.border,
        disabledForegroundColor: DeutschMateColors.textDisabled,
        elevation: 4,
        focusElevation: 6,
        hoverElevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        extendedTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: DeutschMateColors.surfaceOverlay,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: DeutschMateColors.border),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.textPrimary,
          fontSize: 13,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(DeutschMateColors.borderFocus),
        trackColor: WidgetStateProperty.all(Colors.transparent),
        thickness: WidgetStateProperty.all(6),
        radius: const Radius.circular(3),
      ),
    );
  }

  /// Light Theme - Clean and minimal
  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: DeutschMateColors.lightCanvas,
      colorScheme: const ColorScheme.light(
        primary: DeutschMateColors.bluePrimary,
        secondary: DeutschMateColors.violetPrimary,
        tertiary: DeutschMateColors.cyanPrimary,
        surface: DeutschMateColors.lightSurface,
        surfaceContainer: DeutschMateColors.lightSurfaceElevated,
        surfaceContainerHigh: DeutschMateColors.lightSurfaceOverlay,
        outline: DeutschMateColors.lightBorder,
        outlineVariant: DeutschMateColors.lightBorderFocus,
        error: DeutschMateColors.rose,
        onPrimary: DeutschMateColors.textPrimary,
        onSecondary: DeutschMateColors.textPrimary,
        onSurface: DeutschMateColors.lightTextPrimary,
        onError: DeutschMateColors.textPrimary,
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
        bodyColor: DeutschMateColors.lightTextPrimary,
        displayColor: DeutschMateColors.lightTextPrimary,
      ),
      appBarTheme: AppBarTheme(
        scrolledUnderElevation: 0,
        centerTitle: false,
        backgroundColor: DeutschMateColors.lightCanvas,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: DeutschMateColors.lightTextPrimary,
        ),
        iconTheme: IconThemeData(color: DeutschMateColors.lightTextPrimary),
        actionsIconTheme: IconThemeData(color: DeutschMateColors.lightTextPrimary),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DeutschMateColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        indicatorColor: DeutschMateColors.bluePrimary.withValues(alpha: 0.12),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        height: 72,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: DeutschMateColors.bluePrimary,
            );
          }
          return GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: DeutschMateColors.lightTextMuted,
          );
        }),
      ),
      cardTheme: CardThemeData(
        color: DeutschMateColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: DeutschMateColors.lightBorder, width: 1),
        ),
        margin: const EdgeInsets.all(0),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DeutschMateColors.lightSurfaceElevated,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.lightBorder, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.lightBorder, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: DeutschMateColors.bluePrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: DeutschMateColors.rose, width: 1),
        ),
        labelStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.lightTextMuted,
          fontSize: 15,
        ),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.lightTextDisabled,
          fontSize: 15,
        ),
        floatingLabelStyle: GoogleFonts.plusJakartaSans(
          color: DeutschMateColors.bluePrimary,
          fontSize: 13,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DeutschMateColors.bluePrimary,
          foregroundColor: DeutschMateColors.textPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DeutschMateColors.bluePrimary,
          disabledForegroundColor: DeutschMateColors.lightTextDisabled,
          side: BorderSide(color: DeutschMateColors.lightBorder, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: DeutschMateColors.lightSurfaceElevated,
        disabledColor: DeutschMateColors.lightBorder,
        selectedColor: DeutschMateColors.bluePrimary.withValues(alpha: 0.12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        labelStyle: GoogleFonts.plusJakartaSans(
          fontSize: 13,
          color: DeutschMateColors.lightTextSecondary,
        ),
        brightness: Brightness.light,
        side: BorderSide(color: DeutschMateColors.lightBorder, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      dividerTheme: DividerThemeData(
        color: DeutschMateColors.lightBorder,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: DeutschMateColors.bluePrimary,
        linearTrackColor: DeutschMateColors.lightBorder,
      ),
    );
  }
}

/// Extension for easy gradient access
extension DeutschMateGradients on BuildContext {
  LinearGradient get primaryGradient => DeutschMateColors.primaryGradient;
  LinearGradient get cyanGradient => DeutschMateColors.cyanGradient;
  LinearGradient get surfaceGradient => DeutschMateColors.surfaceGradient;
  LinearGradient get glowGradient => DeutschMateColors.glowGradient;
}