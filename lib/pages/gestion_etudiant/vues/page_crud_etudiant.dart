import 'package:flutter/material.dart';

import '../composants/barre_boutons_actions.dart';
import '../composants/formulaire_etudiant.dart';
import '../composants/liste_etudiants_vue.dart';
import '../controleurs/controleur_gestion_etudiant.dart';
import '../modeles/etudiant.modele.dart';
import '../services/service_etudiant.contrat.dart';

// Vue CRUD dédiée à la gestion des étudiants via l'API REST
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
    final bool succes = await _controleur.ajouter(
      prenom: _champPrenom.text,
      nom: _champNom.text,
      dateNaissance: _champDate.text,
      enseignant: _champEnseignant.text,
      matiere: _champMatiere.text,
      texteNote: _champNote.text,
    );
    if (succes) _viderChamps();
  }

  Future<void> _surAfficher() async {
    await _controleur.afficher(texteIdentifiant: _champId.text);
  }

  Future<void> _surModifier() async {
    await _controleur.modifier(
      texteIdentifiant: _champId.text,
      prenom: _champPrenom.text,
      nom: _champNom.text,
      dateNaissance: _champDate.text,
      enseignant: _champEnseignant.text,
      matiere: _champMatiere.text,
      texteNote: _champNote.text,
    );
  }

  Future<void> _surSupprimer() async {
    final bool succes = await _controleur.supprimer(
      texteIdentifiant: _champId.text,
    );
    if (succes) _viderChamps();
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

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          widget.titrePage,
          style: TextStyle(color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green),
        backgroundColor: Colors.amberAccent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
              SizedBox(height: 18),
              BarreBoutonsActions(
                desactive: estEnChargement,
                surAjouter: _surAjouter,
                surAfficher: _surAfficher,
                surModifier: _surModifier,
                surSupprimer: _surSupprimer,
                surEffacer: _surEffacer,
              ),
              SizedBox(height: 16),
              if (estEnChargement)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.green),
                  ),
                ),
              if (message.isNotEmpty)
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: estErreur ? Colors.red.shade50 : Colors.green.shade50,
                    border: Border.all(
                      color: estErreur ? Colors.red : Colors.green,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    message,
                    style: TextStyle(
                      color: estErreur ? Colors.red.shade900 : Colors.green.shade900,
                      fontSize: 15,
                    ),
                  ),
                ),
              SizedBox(height: 16),
              ListeEtudiantsVue(
                etudiants: _controleur.etudiants,
                surSelectionEtudiant: _remplirDepuisEtudiant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
