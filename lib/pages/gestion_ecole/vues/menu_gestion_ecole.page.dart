import 'package:flutter/material.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';
import '../../gestion_etudiant/gestion_etudiant.page.dart';
import '../../menu.bottom.dart';
import '../../menu.page.dart';
import '../modeles/modeles_ecole.dart';
import '../services/service_auth_ecole.dart';
import 'connexion_ecole.page.dart';
import 'premier_admin.page.dart';

/// Menu principal « Gestion étudiant » à 4 tuiles :
/// Administration, Enseignant, Étudiant, et Tests REST et SOAP (ancien CRUD).
class MenuGestionEcolePage extends StatefulWidget {
  const MenuGestionEcolePage({super.key});

  @override
  State<MenuGestionEcolePage> createState() => _MenuGestionEcolePageState();
}

class _MenuGestionEcolePageState extends State<MenuGestionEcolePage> {
  bool _verification = false;

  Future<void> _ouvrirAdministration() async {
    if (_verification) return;
    setState(() => _verification = true);
    try {
      final bool aAdmin = await ServiceAuthEcole.instance.aUnAdministrateur();
      if (!mounted) return;
      if (!aAdmin) {
        Navigator.push(
          context,
          routeSoleilForet(const PremierAdminPage()),
        );
      } else {
        Navigator.push(
          context,
          routeSoleilForet(
            const ConnexionEcolePage(role: RoleUtilisateur.admin),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      afficherMessageTemporaire(
        context,
        'Impossible d’ouvrir la base locale : $e',
        estErreur: true,
      );
    } finally {
      if (mounted) setState(() => _verification = false);
    }
  }

  void _ouvrirConnexion(RoleUtilisateur role) {
    Navigator.push(
      context,
      routeSoleilForet(ConnexionEcolePage(role: role)),
    );
  }

  void _ouvrirAncienCrud() {
    Navigator.push(
      context,
      routeSoleilForet(const GestionEtudiantPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double largeur = MediaQuery.sizeOf(context).width;
    final int colonnes = AppBreakpoints.colonnesTuiles(largeur);

    final List<({
      IconData icone,
      String titre,
      String sousTitre,
      VoidCallback onTap,
    })> tuiles = [
      (
        icone: Icons.admin_panel_settings_rounded,
        titre: 'Administration',
        sousTitre: 'Piloter l’école et les accès',
        onTap: _ouvrirAdministration,
      ),
      (
        icone: Icons.co_present_rounded,
        titre: 'Enseignant',
        sousTitre: 'Classes, notes et absences',
        onTap: () => _ouvrirConnexion(RoleUtilisateur.enseignant),
      ),
      (
        icone: Icons.school_rounded,
        titre: 'Étudiant',
        sousTitre: 'Notes, moyennes et classement',
        onTap: () => _ouvrirConnexion(RoleUtilisateur.etudiant),
      ),
      (
        icone: Icons.http_rounded,
        titre: 'Tests REST et SOAP',
        sousTitre: 'Ancien CRUD du cours',
        onTap: _ouvrirAncienCrud,
      ),
    ];

    return PageSoleilForet(
      titre: 'Gestion étudiant',
      drawer: const MenuPage(routeActive: 'etudiants'),
      navigationLaterale:
          const BarreNavigationLaterale(routeActive: 'etudiants'),
      enfants: [
        const Text(
          'Choisir un espace',
          style: AppTypography.titreSection,
        ),
        const SizedBox(height: 6),
        Text(
          'Accédez à la gestion de l’école avec votre code ESTEM ou ouvrez les tests REST et SOAP du cours.',
          style: AppTypography.corps.copyWith(color: AppColors.texteDoux),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        if (_verification)
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: LinearProgressIndicator(minHeight: 4),
          ),
        LayoutBuilder(
          builder: (context, constraints) {
            const double espace = AppSpacing.entreCartes;
            final double largeurTuile =
                (constraints.maxWidth - espace * (colonnes - 1)) / colonnes;
            return Wrap(
              spacing: espace,
              runSpacing: espace,
              children: [
                for (int i = 0; i < tuiles.length; i++)
                  SizedBox(
                    width: largeurTuile,
                    child: ApparitionDecalee(
                      index: i,
                      child: TuileModule(
                        icone: tuiles[i].icone,
                        titre: tuiles[i].titre,
                        sousTitre: tuiles[i].sousTitre,
                        onTap: tuiles[i].onTap,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
