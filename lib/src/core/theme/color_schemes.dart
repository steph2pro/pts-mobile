import 'package:flutter/material.dart';

const lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  // 🔵 Bleu comme couleur primaire
  primary: Color(0xFF1976D2), // Bleu principal
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFFE3F2FD), // Bleu très clair
  onPrimaryContainer: Color(0xFF0D47A1),

  // 🟢 Vert comme couleur secondaire
  secondary: Color(0xFF388E3C), // Vert principal
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFE8F5E8), // Vert très clair
  onSecondaryContainer: Color(0xFF1B5E20),

  // ⚫ Couleurs tertiaires et neutres
  tertiary: Color(0xFF424242), // Gris foncé
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFFAFAFA), // Gris très clair
  onTertiaryContainer: Color(0xFF212121),

  // 🔴 Couleurs d'erreur
  error: Color(0xFFD32F2F),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFFEBEE),
  onErrorContainer: Color(0xFFB71C1C),

  // 🎨 Couleurs de surface
  surface: Color(0xFFFFFFFF),
  onSurface: Color(0xFF212121),
  surfaceVariant: Color(0xFFF5F5F5),
  onSurfaceVariant: Color(0xFF424242),

  // 🔄 Couleurs inversées
  inverseSurface: Color(0xFF212121),
  onInverseSurface: Color(0xFFFAFAFA),
  inversePrimary: Color(0xFF64B5F6),

  // 📐 Couleurs de contour
  outline: Color(0xFFE0E0E0),
  outlineVariant: Color(0xFFEEEEEE),
  shadow: Color(0xFF000000),
  surfaceTint: Color(0xFF1976D2),
  scrim: Color(0xFF000000),
);

const darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  // 🔵 Bleu comme couleur primaire (mode sombre)
  primary: Color(0xFF64B5F6), // Bleu clair
  onPrimary: Color(0xFF0D1F2D),
  primaryContainer: Color(0xFF1976D2),
  onPrimaryContainer: Color(0xFFE3F2FD),

  // 🟢 Vert comme couleur secondaire (mode sombre)
  secondary: Color(0xFF81C784), // Vert clair
  onSecondary: Color(0xFF1A231A),
  secondaryContainer: Color(0xFF388E3C),
  onSecondaryContainer: Color(0xFFE8F5E8),

  // ⚫ Couleurs tertiaires et neutres (mode sombre)
  tertiary: Color(0xFFBDBDBD), // Gris moyen
  onTertiary: Color(0xFF212121),
  tertiaryContainer: Color(0xFF424242),
  onTertiaryContainer: Color(0xFFF5F5F5),

  // 🔴 Couleurs d'erreur (mode sombre)
  error: Color(0xFFEF9A9A),
  onError: Color(0xFFB71C1C),
  errorContainer: Color(0xFF8C1D18),
  onErrorContainer: Color(0xFFFFEBEE),

  // 🎨 Couleurs de surface (mode sombre)
  surface: Color(0xFF121212),
  onSurface: Color(0xFFE0E0E0),
  surfaceVariant: Color(0xFF1E1E1E),
  onSurfaceVariant: Color(0xFFBDBDBD),

  // 🔄 Couleurs inversées (mode sombre)
  inverseSurface: Color(0xFFE0E0E0),
  onInverseSurface: Color(0xFF212121),
  inversePrimary: Color(0xFF1976D2),

  // 📐 Couleurs de contour (mode sombre)
  outline: Color(0xFF424242),
  outlineVariant: Color(0xFF303030),
  shadow: Color(0xFF000000),
  surfaceTint: Color(0xFF64B5F6),
  scrim: Color(0xFF000000),
);