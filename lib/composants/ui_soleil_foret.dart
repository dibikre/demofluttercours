import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/soleil_foret_theme.dart';

/// Transition de page « Soleil et forêt » : fondu et léger glissement depuis la droite.
Route<T> routeSoleilForet<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (context, animation, secondaryAnimation) => page,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      if (MediaQuery.disableAnimationsOf(context)) return child;
      final Animation<double> courbe = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: courbe,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.06, 0),
            end: Offset.zero,
          ).animate(courbe),
          child: child,
        ),
      );
    },
  );
}

/// Message temporaire flottant (Fond Forêt, texte blanc, arrondi 16).
void afficherMessageTemporaire(
  BuildContext context,
  String message, {
  bool estErreur = false,
}) {
  final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: estErreur ? AppColors.erreur : AppColors.foret,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.champ),
      ),
      content: Row(
        children: [
          Icon(
            estErreur
                ? Icons.error_outline_rounded
                : Icons.check_circle_outline_rounded,
            color: estErreur ? AppColors.surface : AppColors.soleil,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.entreIconeEtTexte),
          Expanded(
            child: Text(
              message,
              style: AppTypography.corps.copyWith(
                color: AppColors.surface,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Carte cliquable avec ombre douce (Forêt 8 %), réduction à 96 % au toucher
/// et légère élévation au survol sur le web.
class CarteInteractive extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final bool avecHaptique;

  const CarteInteractive({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.interieurCarte),
    this.avecHaptique = false,
  });

  @override
  State<CarteInteractive> createState() => _CarteInteractiveState();
}

class _CarteInteractiveState extends State<CarteInteractive> {
  bool _pressee = false;
  bool _survolee = false;

  @override
  Widget build(BuildContext context) {
    final bool sansAnim = MediaQuery.disableAnimationsOf(context);
    final double echelle = _pressee && !sansAnim ? 0.96 : 1.0;
    final double decalageY = _survolee && !_pressee && !sansAnim ? -2.0 : 0.0;

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setState(() => _survolee = true),
      onExit: (_) => setState(() => _survolee = false),
      child: AnimatedScale(
        scale: echelle,
        duration: Duration(milliseconds: _pressee ? 120 : 250),
        curve: _pressee ? Curves.easeOut : Curves.easeOutBack,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, decalageY, 0),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.carte),
            boxShadow: AppColors.ombreDouce,
          ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadii.carte),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTapDown: (_) => setState(() => _pressee = true),
            onTapCancel: () => setState(() => _pressee = false),
            onTapUp: (_) => setState(() => _pressee = false),
            onTap: widget.onTap == null
                ? null
                : () {
                    if (widget.avecHaptique) {
                      HapticFeedback.lightImpact();
                    }
                    widget.onTap!();
                  },
            child: Padding(
              padding: widget.padding,
              child: widget.child,
            ),
          ),
        ),
        ),
      ),
    );
  }
}

/// Carte non cliquable : bordure Contour de 1, sans ombre.
class CarteStatique extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const CarteStatique({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.interieurCarte),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.carte),
        border: Border.all(color: AppColors.contour, width: 1),
      ),
      child: child,
    );
  }
}

/// Pastille d'icône carrée arrondie (44 × 44, Vert clair, icône Vert).
class PastilleIcone extends StatelessWidget {
  final IconData icone;
  final double taille;
  final Color couleurFond;
  final Color couleurIcone;

  const PastilleIcone({
    super.key,
    required this.icone,
    this.taille = 44,
    this.couleurFond = AppColors.vertClair,
    this.couleurIcone = AppColors.vert,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: taille,
      height: taille,
      decoration: BoxDecoration(
        color: couleurFond,
        borderRadius: BorderRadius.circular(AppRadii.pastille),
      ),
      child: Icon(icone, color: couleurIcone, size: 24),
    );
  }
}

/// Ligne de liste cliquable (hauteur minimale 72 dp).
class LigneListe extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String? legende;
  final VoidCallback onTap;
  final Widget? trailing;

  const LigneListe({
    super.key,
    required this.icone,
    required this.titre,
    this.legende,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return CarteInteractive(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          children: [
            PastilleIcone(icone: icone),
            const SizedBox(width: AppSpacing.entreIconeEtTexte),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titre, style: AppTypography.titreCarte),
                  if (legende != null && legende!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      legende!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.legende,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.texteDoux,
                  size: 24,
                ),
          ],
        ),
      ),
    );
  }
}

/// Tuile d'accueil : pastille en haut, titre et légende courte en bas (hauteur min 120).
class TuileModule extends StatelessWidget {
  final IconData icone;
  final String titre;
  final String? sousTitre;
  final VoidCallback onTap;

  const TuileModule({
    super.key,
    required this.icone,
    required this.titre,
    this.sousTitre,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CarteInteractive(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 96),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PastilleIcone(icone: icone),
            const SizedBox(height: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.titreCarte,
                ),
                if (sousTitre != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    sousTitre!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.legende,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge doux (hauteur 28, Vert clair, texte Forêt).
class BadgeDoux extends StatelessWidget {
  final String texte;
  final Color couleurFond;
  final Color couleurTexte;

  const BadgeDoux({
    super.key,
    required this.texte,
    this.couleurFond = AppColors.vertClair,
    this.couleurTexte = AppColors.foret,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: couleurFond,
        borderRadius: BorderRadius.circular(AppRadii.pastille),
      ),
      child: Text(
        texte,
        style: AppTypography.legende.copyWith(
          color: couleurTexte,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Animation d'apparition décalée d'une liste (300 ms, décalage 40 ms).
class ApparitionDecalee extends StatelessWidget {
  final int index;
  final Widget child;

  const ApparitionDecalee({
    super.key,
    required this.index,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final int delai = (index.clamp(0, 10)) * 40;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 300 + delai),
      curve: Curves.easeOutCubic,
      builder: (context, valeur, enfant) {
        return Opacity(
          opacity: valeur.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, (1 - valeur) * 14),
            child: enfant,
          ),
        );
      },
      child: child,
    );
  }
}

/// État vide centré (icône 64, phrase courte et bouton d'action facultatif).
class EtatVide extends StatelessWidget {
  final IconData icone;
  final String message;
  final String? libelleAction;
  final VoidCallback? onAction;

  const EtatVide({
    super.key,
    required this.icone,
    required this.message,
    this.libelleAction,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 64, color: AppColors.texteDoux),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.corps.copyWith(color: AppColors.texteDoux),
            ),
            if (libelleAction != null && onAction != null) ...[
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: onAction,
                child: Text(libelleAction!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// État d'erreur centré (icône, cause et bouton « Réessayer »).
class EtatErreur extends StatelessWidget {
  final String message;
  final VoidCallback? onReessayer;

  const EtatErreur({
    super.key,
    required this.message,
    this.onReessayer,
  });

  @override
  Widget build(BuildContext context) {
    return CarteStatique(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline_rounded,
            size: 48,
            color: AppColors.erreur,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppTypography.corps.copyWith(
              color: AppColors.erreur,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (onReessayer != null) ...[
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onReessayer,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réessayer'),
            ),
          ],
        ],
      ),
    );
  }
}

/// Bloc de chargement (squelette gris doux imitant le contenu attendu).
class SqueletteBloc extends StatelessWidget {
  final double hauteur;
  final double rayon;

  const SqueletteBloc({
    super.key,
    this.hauteur = 76,
    this.rayon = AppRadii.carte,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: hauteur,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.contour.withAlpha(150),
        borderRadius: BorderRadius.circular(rayon),
      ),
    );
  }
}
