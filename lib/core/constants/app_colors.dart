import 'package:flutter/material.dart';

/// Exact Design Tokens extracted directly from Mithaq Figma Web UI:
/// - App Obsidian Canvas: #09090B | Sidebar/Rail: #0C0C0F | Panels: #111114
/// - Auth Canvas: #0E0E10 | Auth Card: #1B1A1F / #211E29 | Auth CTA: #7C56F5
/// - Brand Accent: #7C3AED | Amber CTA: #D97706 | Red CTA: #DC2626 | Emerald: #10B981
class AppColors {
  AppColors._();

  // Brand Primary (Exact Mithaq Figma Violets)
  static const Color primary = Color(0xFF7C3AED);
  static const Color primaryAuth = Color(0xFF7C56F5);
  static const Color primarySoft = Color(0xFF9D6AF2);
  static const Color primaryMutedDark = Color(0xFF462580);
  static const Color primaryTintDark = Color(0xFF1A1528);
  static const Color primaryTintLight = Color(0xFFF5F3FF);

  // Semantic Accents & Exact Modal Action Colors
  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldDark = Color(0xFF059669);
  static const Color emeraldTintDark = Color(0xFF0E1B16);
  static const Color emeraldBorderDark = Color(0xFF144736);
  static const Color emeraldTintLight = Color(0xFFECFDF5);
  static const Color emeraldBorderLight = Color(0xFFA7F3D0);

  static const Color amber = Color(0xFFF59E0B);
  static const Color amberButton = Color(0xFFD97706);
  static const Color amberTintDark = Color(0xFF17140F);
  static const Color amberBorderDark = Color(0xFF4A3412);
  static const Color amberTintLight = Color(0xFFFFFBEB);
  static const Color amberBorderLight = Color(0xFFFDE68A);

  static const Color red = Color(0xFFEF4444);
  static const Color redButton = Color(0xFFDC2626);
  static const Color redTintDark = Color(0xFF161012);
  static const Color redBorderDark = Color(0xFF4C1D24);
  static const Color redTintLight = Color(0xFFFEF2F2);
  static const Color redBorderLight = Color(0xFFFECACA);

  static const Color neutral = Color(0xFF71717A);

  // Dark Mode — Mithaq Web Obsidian Tech-Minimalist (Default)
  static const Color darkCanvas = Color(0xFF09090B);
  static const Color darkAuthCanvas = Color(0xFF0E0E10);
  static const Color darkAuthCard = Color(0xFF1A1920);
  static const Color darkRail = Color(0xFF0C0C0F);
  static const Color darkPanel = Color(0xFF111114);
  static const Color darkHover = Color(0xFF18181B);
  static const Color darkActivePill = Color(0xFF201F24);
  static const Color darkInput = Color(0xFF0D0D10);
  static const Color darkBorder = Color(0xFF1F1F24);
  static const Color darkBorderStrong = Color(0xFF2B2B33);
  static const Color darkTextPrimary = Color(0xFFF4F4F5);
  static const Color darkTextSecondary = Color(0xFFA1A1AA);
  static const Color darkTextMuted = Color(0xFF71717A);

  // Light Mode — Crisp Linear/Vercel Light Counterpart
  static const Color lightCanvas = Color(0xFFFAFAFA);
  static const Color lightAuthCanvas = Color(0xFFF4F4F6);
  static const Color lightAuthCard = Color(0xFFFFFFFF);
  static const Color lightRail = Color(0xFFFFFFFF);
  static const Color lightPanel = Color(0xFFFFFFFF);
  static const Color lightHover = Color(0xFFF4F4F5);
  static const Color lightActivePill = Color(0xFFECEEF2);
  static const Color lightInput = Color(0xFFFAFAFC);
  static const Color lightBorder = Color(0xFFE4E4E7);
  static const Color lightBorderStrong = Color(0xFFD4D4D8);
  static const Color lightTextPrimary = Color(0xFF09090B);
  static const Color lightTextSecondary = Color(0xFF52525B);
  static const Color lightTextMuted = Color(0xFF71717A);

  // Theme-aware dynamic getters
  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color canvas(BuildContext context) =>
      _isDark(context) ? darkCanvas : lightCanvas;

  static Color authCanvas(BuildContext context) =>
      _isDark(context) ? darkAuthCanvas : lightAuthCanvas;

  static Color authCard(BuildContext context) =>
      _isDark(context) ? darkAuthCard : lightAuthCard;

  static Color rail(BuildContext context) =>
      _isDark(context) ? darkRail : lightRail;

  static Color panel(BuildContext context) =>
      _isDark(context) ? darkPanel : lightPanel;

  static Color hover(BuildContext context) =>
      _isDark(context) ? darkHover : lightHover;

  static Color activePill(BuildContext context) =>
      _isDark(context) ? darkActivePill : lightActivePill;

  static Color input(BuildContext context) =>
      _isDark(context) ? darkInput : lightInput;

  static Color border(BuildContext context) =>
      _isDark(context) ? darkBorder : lightBorder;

  static Color borderStrong(BuildContext context) =>
      _isDark(context) ? darkBorderStrong : lightBorderStrong;

  static Color textPrimary(BuildContext context) =>
      _isDark(context) ? darkTextPrimary : lightTextPrimary;

  static Color textSecondary(BuildContext context) =>
      _isDark(context) ? darkTextSecondary : lightTextSecondary;

  static Color textMuted(BuildContext context) =>
      _isDark(context) ? darkTextMuted : lightTextMuted;

  static Color emeraldTint(BuildContext context) =>
      _isDark(context) ? emeraldTintDark : emeraldTintLight;
  static Color emeraldBorder(BuildContext context) =>
      _isDark(context) ? emeraldBorderDark : emeraldBorderLight;

  static Color amberTint(BuildContext context) =>
      _isDark(context) ? amberTintDark : amberTintLight;
  static Color amberBorder(BuildContext context) =>
      _isDark(context) ? amberBorderDark : amberBorderLight;

  static Color redTint(BuildContext context) =>
      _isDark(context) ? redTintDark : redTintLight;
  static Color redBorder(BuildContext context) =>
      _isDark(context) ? redBorderDark : redBorderLight;

  static Color primaryTint(BuildContext context) =>
      _isDark(context) ? primaryTintDark : primaryTintLight;
}
