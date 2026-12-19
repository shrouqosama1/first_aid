
import 'package:material_ui/material_ui.dart';

// Dark Premium Medical Color Palette
const _navy = Color(0xFF071525);
const _navyLight = Color(0xFF10283D);
const _teal = Color(0xFF35D6D0);
const _tealLight = Color(0xFF8AF5EF);
const _text = Color(0xFFF2F7FC);
const _muted = Color(0xFFB4C7D8);
const _red = Color(0xFFFF3548);

// Light Palette
const _lightBackground = Color(0xFFF3F8FA);
const _lightSurface = Color(0xFFFFFFFF);
const _lightText = Color(0xFF10283D);
const _lightMuted = Color(0xFF607789);

ThemeData buildTheme([Brightness? brightness]) {
  final isDark = (brightness ?? Brightness.dark) == Brightness.dark;

  final background = isDark ? _navy : _lightBackground;
  final surface = isDark ? _navyLight : _lightSurface;
  final textColor = isDark ? _text : _lightText;
  final mutedColor = isDark ? _muted : _lightMuted;

  final colors = ColorScheme.fromSeed(
    seedColor: _teal,
    brightness: isDark ? Brightness.dark : Brightness.light,
  ).copyWith(
    primary: isDark ? _teal : const Color(0xFF087F80),
    onPrimary: isDark ? _navy : Colors.white,
    secondary: isDark ? _tealLight : const Color(0xFF087F80),
    onSecondary: isDark ? _navy : Colors.white,
    surface: surface,
    onSurface: textColor,
    error: _red,
    onError: Colors.white,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: isDark ? Brightness.dark : Brightness.light,
    colorScheme: colors,

    scaffoldBackgroundColor: background,

    appBarTheme: AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      foregroundColor: textColor,
      titleTextStyle: TextStyle(
        color: textColor,
        fontSize: 21,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.4,
      ),
    ),

    cardTheme: CardThemeData(
      color: isDark
          ? const Color(0xFF1B3448)
          : _lightSurface,
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(
          color: isDark
              ? const Color(0x5535D6D0)
              : const Color(0x5535AFAF),
          width: 0.8,
        ),
      ),
    ),

    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isDark
          ? const Color(0xFF0A1B2C)
          : _lightSurface,
      indicatorColor: isDark
          ? const Color(0x4435D6D0)
          : const Color(0x3335AFAF),
      elevation: 0,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(
          color: mutedColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      hintStyle: TextStyle(color: mutedColor),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: isDark
              ? const Color(0x5535D6D0)
              : const Color(0x5535AFAF),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: isDark
              ? const Color(0x4435D6D0)
              : const Color(0x4435AFAF),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: _teal,
          width: 1.5,
        ),
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: isDark
            ? _teal
            : const Color(0xFF087F80),
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        textStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    ),

    textTheme: TextTheme(
      bodyLarge: TextStyle(color: textColor),
      bodyMedium: TextStyle(color: mutedColor),
      titleLarge: TextStyle(
        color: textColor,
        fontWeight: FontWeight.bold,
      ),
    ),

    iconTheme: IconThemeData(
      color: isDark ? _teal : const Color(0xFF087F80),
    ),
  );
}
