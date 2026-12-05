import 'package:flutter/material.dart';

/// 포트폴리오 전역에서 사용하는 다크/라이트 테마 색상 토큰입니다.
@immutable
class PortfolioColors extends ThemeExtension<PortfolioColors> {
  const PortfolioColors({
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.accentSecondary,
    required this.liveBadge,
    required this.isDark,
  });

  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color accentSecondary;
  final Color liveBadge;
  final bool isDark;

  static const PortfolioColors dark = PortfolioColors(
    background: Color(0xFF090E1A),
    surface: Color(0xFF111827),
    surfaceElevated: Color(0xFF182235),
    border: Color(0xFF1F2D45),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
    accent: Color(0xFF38BDF8),
    accentSecondary: Color(0xFF818CF8),
    liveBadge: Color(0xFF34D399),
    isDark: true,
  );

  static const PortfolioColors light = PortfolioColors(
    background: Color(0xFFF8FAFC),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF1F5F9),
    border: Color(0xFFE2E8F0),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF94A3B8),
    accent: Color(0xFF4F46E5),
    accentSecondary: Color(0xFF0EA5E9),
    liveBadge: Color(0xFF10B981),
    isDark: false,
  );

  /// 현재 [BuildContext]의 [PortfolioColors]를 반환합니다.
  static PortfolioColors of(BuildContext context) {
    return Theme.of(context).extension<PortfolioColors>() ??
        (Theme.of(context).brightness == Brightness.dark ? dark : light);
  }

  @override
  PortfolioColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? accentSecondary,
    Color? liveBadge,
    bool? isDark,
  }) {
    return PortfolioColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      liveBadge: liveBadge ?? this.liveBadge,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  PortfolioColors lerp(ThemeExtension<PortfolioColors>? other, double t) {
    if (other is! PortfolioColors) return this;
    return PortfolioColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      liveBadge: Color.lerp(liveBadge, other.liveBadge, t)!,
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

const List<String> _kFontFallback = [
  'Pretendard',
  'Apple SD Gothic Neo',
  'Noto Sans KR',
  'Malgun Gothic',
  'sans-serif',
];

ThemeData getLightTheme() => _buildTheme(PortfolioColors.light, Brightness.light);

ThemeData getDarkTheme() => _buildTheme(PortfolioColors.dark, Brightness.dark);

ThemeData _buildTheme(PortfolioColors colors, Brightness brightness) {
  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: colors.accent,
    onPrimary: Colors.white,
    secondary: colors.accentSecondary,
    onSecondary: Colors.white,
    error: const Color(0xFFEF4444),
    onError: Colors.white,
    surface: colors.surface,
    onSurface: colors.textPrimary,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colors.background,
    cardColor: colors.surface,
    dividerColor: colors.border,
    fontFamily: 'Pretendard',
    fontFamilyFallback: _kFontFallback,
    extensions: [colors],
    textTheme: TextTheme(
      displayLarge: TextStyle(
        color: colors.textPrimary,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.2,
        fontFamilyFallback: _kFontFallback,
      ),
      headlineMedium: TextStyle(
        color: colors.textPrimary,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        fontFamilyFallback: _kFontFallback,
      ),
      titleLarge: TextStyle(
        color: colors.textPrimary,
        fontWeight: FontWeight.w700,
        fontFamilyFallback: _kFontFallback,
      ),
      bodyLarge: TextStyle(
        color: colors.textPrimary,
        height: 1.6,
        fontFamilyFallback: _kFontFallback,
      ),
      bodyMedium: TextStyle(
        color: colors.textSecondary,
        height: 1.6,
        fontFamilyFallback: _kFontFallback,
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: colors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.border),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: colors.surfaceElevated,
      contentTextStyle: TextStyle(
        color: colors.textPrimary,
        fontFamilyFallback: _kFontFallback,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colors.border),
      ),
    ),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStatePropertyAll(
        colors.textMuted.withValues(alpha: 0.45),
      ),
      radius: const Radius.circular(8),
      thickness: const WidgetStatePropertyAll(6),
    ),
  );
}
