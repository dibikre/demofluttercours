import 'package:flutter/material.dart';

/// Couleurs officielles du design system « Soleil et forêt » (SKILLS/DESIGN/DESIGN.md).
abstract final class AppColors {
  static const Color foret = Color(0xFF0F3D2E);
  static const Color vert = Color(0xFF176B45);
  static const Color vertClair = Color(0xFFE2F3E7);
  static const Color soleil = Color(0xFFFFC83D);
  static const Color fond = Color(0xFFF4F7F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color texte = Color(0xFF14201B);
  static const Color texteDoux = Color(0xFF56645D);
  static const Color contour = Color(0xFFDCE4DE);
  static const Color erreur = Color(0xFFB3261E);

  /// Dégradé réservé aux en-têtes et aux grandes cartes de mise en avant.
  static const LinearGradient degradeForet = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [foret, vert],
  );

  /// Ombre douce : Forêt à 8 %, flou 24, décalée de 8 vers le bas.
  static const List<BoxShadow> ombreDouce = [
    BoxShadow(
      color: Color(0x140F3D2E), // 8 % d'opacité (0.08 * 255 ≈ 20 = 0x14)
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  /// Voile sombre derrière le menu latéral (Forêt à 40 %).
  static const Color voileForet = Color(0x660F3D2E);
}

/// Arrondis normalisés en pixels logiques (dp).
abstract final class AppRadii {
  static const double pastille = 12;
  static const double champ = 16;
  static const double carte = 24;
  static const double menu = 28;
  static const double entete = 32;
}

/// Espacements normalisés en pixels logiques (dp).
abstract final class AppSpacing {
  static const double margeMobile = 20;
  static const double margeTablette = 32;
  static const double entreCartes = 12;
  static const double entreSections = 24;
  static const double sousTitreSection = 12;
  static const double interieurCarte = 16;
  static const double entreIconeEtTexte = 12;

  static double margePage(double largeurEcran) =>
      largeurEcran >= 600 ? margeTablette : margeMobile;
}

/// Points de rupture tablette et web (DESIGN.md §11).
abstract final class AppBreakpoints {
  static const double tablette = 600;
  static const double desktop = 840;

  static bool estDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;

  static bool estTablette(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tablette &&
      MediaQuery.sizeOf(context).width < desktop;

  static int colonnesTuiles(double largeurEcran) {
    if (largeurEcran >= desktop) return 4;
    if (largeurEcran >= tablette) return 3;
    return 2;
  }

  static double largeurMaxContenu(double largeurEcran) {
    if (largeurEcran >= desktop) return 960;
    if (largeurEcran >= tablette) return 720;
    return double.infinity;
  }
}

/// Styles typographiques issus de DESIGN.md §3.
/// Les polices Bricolage Grotesque et Figtree sont utilisées si disponibles/intégrées
/// dans `assets/fonts/`, avec repli système propre sans dépendance externe.
abstract final class AppTypography {
  static const String policeTitre = 'Bricolage Grotesque';
  static const String policeCorps = 'Figtree';

  static const TextStyle affichage = TextStyle(
    fontFamily: policeTitre,
    fontSize: 44,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: -0.5,
    color: AppColors.texte,
  );

  static const TextStyle titrePage = TextStyle(
    fontFamily: policeTitre,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.3,
    color: AppColors.surface,
  );

  static const TextStyle titreSection = TextStyle(
    fontFamily: policeTitre,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.texte,
  );

  static const TextStyle titreCarte = TextStyle(
    fontFamily: policeCorps,
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.texte,
  );

  static const TextStyle bouton = TextStyle(
    fontFamily: policeCorps,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  static const TextStyle corps = TextStyle(
    fontFamily: policeCorps,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.texte,
  );

  static const TextStyle legende = TextStyle(
    fontFamily: policeCorps,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    height: 1.35,
    color: AppColors.texteDoux,
  );
}

/// Construit le `ThemeData` Material 3 global aligné sur « Soleil et forêt ».
ThemeData buildSoleilForetTheme() {
  const ColorScheme scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.vert,
    onPrimary: AppColors.surface,
    primaryContainer: AppColors.vertClair,
    onPrimaryContainer: AppColors.foret,
    secondary: AppColors.soleil,
    onSecondary: AppColors.foret,
    secondaryContainer: AppColors.vertClair,
    onSecondaryContainer: AppColors.foret,
    error: AppColors.erreur,
    onError: AppColors.surface,
    surface: AppColors.surface,
    onSurface: AppColors.texte,
    onSurfaceVariant: AppColors.texteDoux,
    outline: AppColors.contour,
    outlineVariant: AppColors.contour,
  );

  final OutlineInputBorder bordureChamp = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.champ),
    borderSide: const BorderSide(color: AppColors.contour, width: 1),
  );

  final OutlineInputBorder bordureChampActif = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.champ),
    borderSide: const BorderSide(color: AppColors.vert, width: 2),
  );

  final OutlineInputBorder bordureChampErreur = OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadii.champ),
    borderSide: const BorderSide(color: AppColors.erreur, width: 1.5),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: AppTypography.policeCorps,
    scaffoldBackgroundColor: AppColors.fond,
    dividerColor: AppColors.contour,
    dividerTheme: const DividerThemeData(
      color: AppColors.contour,
      thickness: 1,
      space: 1,
    ),
    textTheme: const TextTheme(
      displayLarge: AppTypography.affichage,
      headlineMedium: AppTypography.titrePage,
      titleLarge: AppTypography.titreSection,
      titleMedium: AppTypography.titreCarte,
      bodyLarge: AppTypography.corps,
      bodyMedium: AppTypography.corps,
      bodySmall: AppTypography.legende,
      labelLarge: AppTypography.bouton,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: bordureChamp,
      enabledBorder: bordureChamp,
      focusedBorder: bordureChampActif,
      errorBorder: bordureChampErreur,
      focusedErrorBorder: bordureChampErreur,
      labelStyle: AppTypography.legende.copyWith(fontSize: 15),
      floatingLabelStyle: AppTypography.legende.copyWith(
        color: AppColors.vert,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: AppTypography.corps.copyWith(color: AppColors.texteDoux),
      prefixIconColor: AppColors.vert,
      suffixIconColor: AppColors.vert,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.vert,
        foregroundColor: AppColors.surface,
        elevation: 0,
        minimumSize: const Size(48, 52),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.champ),
        ),
        textStyle: AppTypography.bouton,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.vert,
        side: const BorderSide(color: AppColors.vert, width: 1.5),
        minimumSize: const Size(48, 52),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.champ),
        ),
        textStyle: AppTypography.bouton,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.vert,
        minimumSize: const Size(48, 48),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.champ),
        ),
        textStyle: AppTypography.bouton,
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.soleil,
      foregroundColor: AppColors.foret,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.champ),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.carte),
        side: const BorderSide(color: AppColors.contour, width: 1),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.vert;
        return AppColors.surface;
      }),
      checkColor: WidgetStateProperty.all(AppColors.surface),
      side: const BorderSide(color: AppColors.contour, width: 2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(6),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.menu),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.menu),
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.foret,
      contentTextStyle: AppTypography.corps.copyWith(
        color: AppColors.surface,
        fontSize: 15,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.champ),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.surface,
      scrimColor: AppColors.voileForet,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          right: Radius.circular(AppRadii.menu),
        ),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.vert,
      linearTrackColor: AppColors.vertClair,
    ),
    iconTheme: const IconThemeData(
      color: AppColors.vert,
      size: 24,
    ),
  );
}
