import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';
import '../../menu.bottom.dart';
import '../../menu.page.dart';
import '../composants/barre_boutons_actions.dart';
import '../composants/formulaire_etudiant.dart';
import '../composants/liste_etudiants_vue.dart';
import '../controleurs/controleur_gestion_etudiant.dart';
import '../modeles/etudiant.modele.dart';
import '../services/service_etudiant.contrat.dart';

/// Vue CRUD dédiée à la gestion des étudiants via l'API REST ou SOAP.
class PageCrudEtudiant extends StatefulWidget {
  final String titrePage;
  final ServiceEtudiantContrat service;

  const PageCrudEtudiant({
    super.key,
    required this.titrePage,
    required this.service,
  });

  @override
  State<PageCrudEtudiant> createState() => _PageCrudEtudiantState();
}

class _PageCrudEtudiantState extends State<PageCrudEtudiant> {
  late final ControleurGestionEtudiant _controleur;
  late final TextEditingController _champUrl;
  final TextEditingController _champId = TextEditingController();
  final TextEditingController _champPrenom = TextEditingController();
  final TextEditingController _champNom = TextEditingController();
  final TextEditingController _champDate = TextEditingController();
  final TextEditingController _champEnseignant = TextEditingController();
  final TextEditingController _champMatiere = TextEditingController();
  final TextEditingController _champNote = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controleur = ControleurGestionEtudiant(service: widget.service);
    _champUrl = TextEditingController(text: _controleur.urlBase);
    _controleur.addListener(_rafraichirVue);
  }

  void _rafraichirVue() {
    if (mounted) setState(() {});
  }

  void _remplirDepuisEtudiant(Etudiant etudiant) {
    _champId.text = etudiant.identifiant?.toString() ?? '';
    _champPrenom.text = etudiant.prenom;
    _champNom.text = etudiant.nom;
    _champDate.text = etudiant.dateNaissance;
    _champEnseignant.text = etudiant.enseignant;
    _champMatiere.text = etudiant.matiere;
    _champNote.text = etudiant.note != null ? etudiant.note!.toString() : '';
  }

  void _viderChamps() {
    _champId.clear();
    _champPrenom.clear();
    _champNom.clear();
    _champDate.clear();
    _champEnseignant.clear();
    _champMatiere.clear();
    _champNote.clear();
  }

  Future<void> _surAjouter() async {
    HapticFeedback.lightImpact();
    final bool succes = await _controleur.ajouter(
      prenom: _champPrenom.text,
      nom: _champNom.text,
      dateNaissance: _champDate.text,
      enseignant: _champEnseignant.text,
      matiere: _champMatiere.text,
      texteNote: _champNote.text,
    );
    if (succes && mounted) {
      _viderChamps();
      afficherMessageTemporaire(context, _controleur.messageStatut);
    }
  }

  Future<void> _surAfficher() async {
    HapticFeedback.lightImpact();
    await _controleur.afficher(texteIdentifiant: _champId.text);
  }

  Future<void> _surModifier() async {
    HapticFeedback.lightImpact();
    final bool succes = await _controleur.modifier(
      texteIdentifiant: _champId.text,
      prenom: _champPrenom.text,
      nom: _champNom.text,
      dateNaissance: _champDate.text,
      enseignant: _champEnseignant.text,
      matiere: _champMatiere.text,
      texteNote: _champNote.text,
    );
    if (succes && mounted) {
      afficherMessageTemporaire(context, _controleur.messageStatut);
    }
  }

  Future<void> _surSupprimer() async {
    HapticFeedback.lightImpact();
    final bool succes = await _controleur.supprimer(
      texteIdentifiant: _champId.text,
    );
    if (succes && mounted) {
      _viderChamps();
      afficherMessageTemporaire(context, _controleur.messageStatut);
    }
  }

  void _surEffacer() {
    _viderChamps();
    _controleur.effacerAffichage();
  }

  @override
  void dispose() {
    _controleur.removeListener(_rafraichirVue);
    _controleur.dispose();
    _champUrl.dispose();
    _champId.dispose();
    _champPrenom.dispose();
    _champNom.dispose();
    _champDate.dispose();
    _champEnseignant.dispose();
    _champMatiere.dispose();
    _champNote.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool estEnChargement = _controleur.chargementEnCours;
    final String message = _controleur.messageStatut;
    final bool estErreur = _controleur.estErreur;

    return PageSoleilForet(
      titre: widget.titrePage,
      drawer: const MenuPage(routeActive: 'etudiants'),
      navigationLaterale:
          const BarreNavigationLaterale(routeActive: 'etudiants'),
      enfants: [
        CarteStatique(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Fiche étudiant', style: AppTypography.titreSection),
              const SizedBox(height: 16),
              FormulaireEtudiant(
                controleurUrl: _champUrl,
                controleurId: _champId,
                controleurPrenom: _champPrenom,
                controleurNom: _champNom,
                controleurDate: _champDate,
                controleurEnseignant: _champEnseignant,
                controleurMatiere: _champMatiere,
                controleurNote: _champNote,
                surChangementUrl: _controleur.mettreAJourUrlBase,
              ),
              const SizedBox(height: 20),
              BarreBoutonsActions(
                desactive: estEnChargement,
                surAjouter: _surAjouter,
                surAfficher: _surAfficher,
                surModifier: _surModifier,
                surSupprimer: _surSupprimer,
                surEffacer: _surEffacer,
              ),
              if (message.isNotEmpty) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: estErreur
                        ? AppColors.erreur.withAlpha(18)
                        : AppColors.vertClair,
                    borderRadius: BorderRadius.circular(AppRadii.champ),
                    border: Border.all(
                      color: estErreur
                          ? AppColors.erreur.withAlpha(80)
                          : AppColors.vert.withAlpha(60),
                    ),
                  ),
                  child: Text(
                    message,
                    style: AppTypography.corps.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: estErreur ? AppColors.erreur : AppColors.foret,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        if (estEnChargement)
          const Column(
            children: [
              SqueletteBloc(hauteur: 88),
              SizedBox(height: AppSpacing.entreCartes),
              SqueletteBloc(hauteur: 88),
            ],
          )
        else
          ListeEtudiantsVue(
            etudiants: _controleur.etudiants,
            surSelectionEtudiant: _remplirDepuisEtudiant,
          ),
      ],
    );
  }
}
