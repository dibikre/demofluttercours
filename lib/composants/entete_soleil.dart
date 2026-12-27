import 'package:flutter/material.dart';

import '../theme/soleil_foret_theme.dart';

/// En-tête signature « Soleil et forêt » avec soleil jaune (#FFC83D) posé
/// sur le bord bas de l'en-tête vert, qui se couche progressivement au défilement.
class PageSoleilForet extends StatelessWidget {
  final String titre;
  final List<Widget> enfants;
  final Widget? drawer;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final List<Widget> actions;
  final bool afficherRetour;
  final bool afficherSoleil;
  final bool titreCentreEnHaut;
  final Widget? elementChevauchant;
  final double hauteurChevauchement;
  final Widget? navigationLaterale;
  final double? largeurMaxContenu;
  final bool centrerContenu;

  const PageSoleilForet({
    super.key,
    required this.titre,
    required this.enfants,
    this.drawer,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.actions = const [],
    this.afficherRetour = false,
    this.afficherSoleil = true,
    this.titreCentreEnHaut = false,
    this.elementChevauchant,
    this.hauteurChevauchement = 0,
    this.navigationLaterale,
    this.largeurMaxContenu,
    this.centrerContenu = false,
  });

  @override
  Widget build(BuildContext context) {
    final double largeur = MediaQuery.sizeOf(context).width;
    final bool estDesktop = largeur >= AppBreakpoints.desktop;
    final double marge = AppSpacing.margePage(largeur);
    final double maxLargeur =
        largeurMaxContenu ?? AppBreakpoints.largeurMaxContenu(largeur);
    final bool aBottomBar = bottomNavigationBar != null && !estDesktop;

    final Widget corpsScroll = CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _EnteteSoleilDelegate(
            titre: titre,
            topPadding: MediaQuery.paddingOf(context).top,
            afficherSoleil: afficherSoleil,
            titreCentreEnHaut: titreCentreEnHaut,
            afficherRetour: afficherRetour,
            aDrawer: drawer != null && !estDesktop,
            actions: actions.take(2).toList(),
            elementChevauchant: elementChevauchant,
            hauteurChevauchement: hauteurChevauchement,
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            marge,
            (elementChevauchant != null ? hauteurChevauchement + 16 : 24),
            marge,
            aBottomBar ? 112 : 32,
          ),
          sliver: SliverToBoxAdapter(
            child: Align(
              alignment:
                  centrerContenu ? Alignment.center : Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxLargeur),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: enfants,
                ),
              ),
            ),
          ),
        ),
      ],
    );

    final Widget contenu = (estDesktop && navigationLaterale != null)
        ? Row(
            children: [
              navigationLaterale!,
              Expanded(child: corpsScroll),
            ],
          )
        : corpsScroll;

    return Scaffold(
      backgroundColor: AppColors.fond,
      drawer: estDesktop ? null : drawer,
      extendBody: aBottomBar,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: aBottomBar ? bottomNavigationBar : null,
      body: contenu,
    );
  }
}

class _EnteteSoleilDelegate extends SliverPersistentHeaderDelegate {
  final String titre;
  final double topPadding;
  final bool afficherSoleil;
  final bool titreCentreEnHaut;
  final bool afficherRetour;
  final bool aDrawer;
  final List<Widget> actions;
  final Widget? elementChevauchant;
  final double hauteurChevauchement;

  static const double _hauteurOuverte = 168;
  static const double _hauteurFermee = 64;

  _EnteteSoleilDelegate({
    required this.titre,
    required this.topPadding,
    required this.afficherSoleil,
    this.titreCentreEnHaut = false,
    required this.afficherRetour,
    required this.aDrawer,
    required this.actions,
    this.elementChevauchant,
    this.hauteurChevauchement = 0,
  });

  @override
  double get maxExtent => topPadding + _hauteurOuverte;

  @override
  double get minExtent => topPadding + _hauteurFermee;

  @override
  bool shouldRebuild(covariant _EnteteSoleilDelegate oldDelegate) {
    return oldDelegate.titre != titre ||
        oldDelegate.topPadding != topPadding ||
        oldDelegate.afficherSoleil != afficherSoleil ||
        oldDelegate.titreCentreEnHaut != titreCentreEnHaut ||
        oldDelegate.afficherRetour != afficherRetour ||
        oldDelegate.aDrawer != aDrawer ||
        oldDelegate.actions.length != actions.length;
  }

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final double plage = maxExtent - minExtent;
    final double t = plage <= 0 ? 1.0 : (shrinkOffset / plage).clamp(0.0, 1.0);
    final bool sansAnim = MediaQuery.disableAnimationsOf(context);
    final double progression = sansAnim ? 0.0 : t;

    final bool peutRetour = afficherRetour || Navigator.canPop(context);
    final double rayonBas = AppRadii.entete * (1 - t * 0.35);

    // Position verticale du soleil : à moitié caché sous le bord bas, puis se couche en scrollant
    final double deplacementSoleil = progression * 68;
    final double opaciteSoleil = (1 - t * 1.15).clamp(0.0, 1.0);
    final double tailleTitre = 28 - (7 * t);
    final double gaucheTitre = 20 + (44 * t);

    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.expand,
      children: [
        // Fond dégradé forêt avec découpe propre du soleil
        Container(
          decoration: BoxDecoration(
            gradient: AppColors.degradeForet,
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(rayonBas),
            ),
            boxShadow: t > 0.4 ? AppColors.ombreDouce : null,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Signature : soleil jaune de 96 dp à droite, à 16 dp du bord
              if (afficherSoleil && opaciteSoleil > 0)
                Positioned(
                  right: 16,
                  bottom: -48 - deplacementSoleil,
                  child: Opacity(
                    opacity: opaciteSoleil,
                    child: Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        color: AppColors.soleil,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),

              // Barre d'actions supérieure (retour / menu + max 2 actions)
              Positioned(
                top: topPadding + 8,
                left: 8,
                right: 8,
                child: Row(
                  children: [
                    if (aDrawer)
                      Builder(
                        builder: (ctx) => _BoutonEntete(
                          icone: Icons.menu_rounded,
                          libelle: 'Ouvrir le menu',
                          onPressed: () => Scaffold.of(ctx).openDrawer(),
                        ),
                      )
                    else if (peutRetour)
                      _BoutonEntete(
                        icone: Icons.arrow_back_rounded,
                        libelle: 'Retour',
                        onPressed: () => Navigator.of(context).maybePop(),
                      )
                    else
                      const SizedBox(width: 48, height: 48),
                    const Spacer(),
                    for (final action in actions)
                      SizedBox(width: 48, height: 48, child: action),
                  ],
                ),
              ),

              // Titre : centré sur la ligne du bouton retour (ex. Profil)
              // ou en bas à gauche, blanc, 2 lignes max
              if (titreCentreEnHaut)
                Positioned(
                  top: topPadding + 8,
                  left: 64,
                  right: 64,
                  height: 48,
                  child: Center(
                    child: Text(
                      titre,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.titreSection.copyWith(
                        color: AppColors.surface,
                        fontSize: 22,
                      ),
                    ),
                  ),
                )
              else
                Positioned(
                  left: gaucheTitre,
                  right: afficherSoleil ? 120 * (1 - t * 0.5) : 20,
                  bottom: 18 - (2 * t),
                  child: Text(
                    titre,
                    maxLines: t > 0.6 ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.titrePage.copyWith(
                      fontSize: tailleTitre,
                    ),
                  ),
                ),
            ],
          ),
        ),

        // Élément chevauchant centré (utilisé pour la photo 112 dp du Profil)
        if (elementChevauchant != null && t < 0.75)
          Positioned(
            bottom: -hauteurChevauchement,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: (1 - t * 1.6).clamp(0.0, 1.0),
              child: Center(child: elementChevauchant!),
            ),
          ),
      ],
    );
  }
}

class _BoutonEntete extends StatelessWidget {
  final IconData icone;
  final String libelle;
  final VoidCallback onPressed;

  const _BoutonEntete({
    required this.icone,
    required this.libelle,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: IconButton(
        tooltip: libelle,
        onPressed: onPressed,
        icon: Icon(icone, color: AppColors.surface, size: 24),
        style: IconButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.champ),
          ),
        ),
      ),
    );
  }
}
