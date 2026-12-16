import 'package:material_ui/material_ui.dart';

import 'app_config.dart';

/// Ink on paper: deep navy text, a warm sheet behind it, copper for the one
/// thing to press. A document app should read like a document.
ThemeData buildTheme(String locale) {
  final isAr = locale == 'ar';
  // Headings are set in a serif, like a printed contract: Amiri for Arabic,
  // DM Serif Display for English. Body text stays in Almarai.
  final display = isAr ? 'Amiri' : 'DMSerif';
  final scheme = ColorScheme.fromSeed(
    seedColor: AppConfig.seed,
    brightness: Brightness.light,
  ).copyWith(
    primary: AppConfig.seed,
    secondary: AppConfig.accent,
    surface: AppConfig.paper,
    onSurface: const Color(0xFF16202F),
    surfaceContainerHighest: const Color(0xFFEDE6DA),
  );
  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    fontFamily: 'Almarai',
    scaffoldBackgroundColor: AppConfig.paper,
  );
  final text = base.textTheme;
  return base.copyWith(
    textTheme: text.copyWith(
      displaySmall: text.displaySmall?.copyWith(
        fontFamily: display,
        fontWeight: isAr ? FontWeight.w700 : FontWeight.w400,
        height: 1.1,
        letterSpacing: isAr ? 0 : -0.5,
      ),
      headlineSmall: text.headlineSmall?.copyWith(
        fontFamily: display,
        fontWeight: isAr ? FontWeight.w700 : FontWeight.w400,
        height: 1.2,
      ),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      bodyMedium: text.bodyMedium?.copyWith(height: 1.55, fontSize: 15),
      bodyLarge: text.bodyLarge?.copyWith(height: 1.6, fontSize: 16),
      labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppConfig.paper,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: base.textTheme.titleLarge?.copyWith(
        color: AppConfig.seed,
        fontWeight: FontWeight.w800,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE6DDCE)),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: const Color(0xFFF1EAE0),
      selectedColor: AppConfig.seed,
      labelStyle: base.textTheme.labelLarge,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppConfig.seed,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        textStyle: base.textTheme.titleMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppConfig.seed,
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: Color(0xFFCFC4B2)),
        textStyle: base.textTheme.titleMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE0D6C6)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE0D6C6)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppConfig.seed, width: 1.6),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFE9E1D3),
      height: 68,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: WidgetStateProperty.all(
        base.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    ),
    dividerTheme: const DividerThemeData(color: Color(0xFFE9E0D1), thickness: 1),
  );
}
