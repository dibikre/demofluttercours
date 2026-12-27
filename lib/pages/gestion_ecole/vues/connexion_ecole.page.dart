import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';
import '../composants/composants_ecole.dart';
import '../controleurs/controleur_connexion_ecole.dart';
import '../modeles/modeles_ecole.dart';
import 'espace_admin_ecole.page.dart';
import 'espace_enseignant_ecole.page.dart';
import 'espace_etudiant_ecole.page.dart';

/// Écran de connexion commun aux 3 rôles (préfixe fixe ESTEM-, clavier numérique,
/// blocage d'une minute après 5 échecs).
class ConnexionEcolePage extends StatefulWidget {
  final RoleUtilisateur role;

  const ConnexionEcolePage({super.key, required this.role});

  @override
  State<ConnexionEcolePage> createState() => _ConnexionEcolePageState();
}

class _ConnexionEcolePageState extends State<ConnexionEcolePage> {
  final TextEditingController _ctrlChiffres = TextEditingController();
  late final ControleurConnexionEcole _controleur;

  @override
  void initState() {
    super.initState();
    _controleur = ControleurConnexionEcole(role: widget.role);
    _controleur.initialiser();
  }

  @override
  void dispose() {
    _ctrlChiffres.dispose();
    _controleur.dispose();
    super.dispose();
  }

  IconData get _iconeRole {
    switch (widget.role) {
      case RoleUtilisateur.admin:
        return Icons.admin_panel_settings_rounded;
      case RoleUtilisateur.enseignant:
        return Icons.co_present_rounded;
      case RoleUtilisateur.etudiant:
        return Icons.school_rounded;
    }
  }

  Widget _destinationPour(SessionEcole session) {
    switch (widget.role) {
      case RoleUtilisateur.admin:
        return EspaceAdminEcolePage(session: session);
      case RoleUtilisateur.enseignant:
        return EspaceEnseignantEcolePage(session: session);
      case RoleUtilisateur.etudiant:
        return EspaceEtudiantEcolePage(session: session);
    }
  }

  Future<void> _soumettre() async {
    HapticFeedback.lightImpact();
    final SessionEcole? session =
        await _controleur.connecter(_ctrlChiffres.text);
    if (session == null || !mounted) return;
    Navigator.pushReplacement(
      context,
      routeSoleilForet(_destinationPour(session)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controleur,
      builder: (context, _) {
        final bool bloque = _controleur.estBloque;
        final bool chargement = _controleur.chargement;

        return PageSoleilForet(
          titre: widget.role.libelle,
          afficherRetour: true,
          largeurMaxContenu: 520,
          enfants: [
            CarteStatique(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(_iconeRole, color: AppColors.vert, size: 32),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Connexion ${widget.role.libelle}',
                              style: AppTypography.titreSection,
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              'Saisissez les 4 ou 5 chiffres après ESTEM-.',
                              style: AppTypography.legende,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ChampCodeEstem(
                    controller: _ctrlChiffres,
                    autofocus: true,
                    desactive: bloque || chargement,
                    erreur: _controleur.erreur,
                    onChanged: (_) => _controleur.effacerErreur(),
                    onSubmitted: _soumettre,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: (bloque || chargement) ? null : _soumettre,
                    icon: chargement
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.surface,
                            ),
                          )
                        : const Icon(Icons.login_rounded, size: 20),
                    label: Text(
                      bloque
                          ? 'Bloqué (${_controleur.secondesBlocage} s)'
                          : 'Accéder',
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
