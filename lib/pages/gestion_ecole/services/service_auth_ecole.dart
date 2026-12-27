import 'package:sembast/sembast.dart';

import '../modeles/modeles_ecole.dart';
import 'base_ecole.dart';
import 'contrats_services_ecole.dart';
import 'exceptions_ecole.dart';
import 'generateurs_code_ecole.dart';

/// Implémentation locale Sembast de l'authentification et de la sécurité d'accès.
class ServiceAuthEcole implements ContratAuthEcole {
  ServiceAuthEcole({
    BaseEcole? base,
    DateTime Function()? horloge,
  })  : _base = base ?? BaseEcole.instance,
        _horloge = horloge ?? DateTime.now;

  static final ServiceAuthEcole instance = ServiceAuthEcole();

  static const int maxEchecsAvantBlocage = 5;
  static const Duration dureeBlocage = Duration(minutes: 1);

  final BaseEcole _base;
  final DateTime Function() _horloge;

  SessionEcole? _sessionActive;

  @override
  SessionEcole? get sessionActive => _sessionActive;

  @override
  Future<bool> aUnAdministrateur() async {
    final Database db = await _base.obtenirBase();
    final int nombre = await _base.admins.count(db);
    return nombre > 0;
  }

  Future<Set<String>> _listerTousCodesExistants(Database db) async {
    final Set<String> codes = {};
    for (final rec in await _base.admins.find(db)) {
      final String? c = rec.value['codeAcces'] as String?;
      if (c != null && c.isNotEmpty) codes.add(c.toUpperCase());
    }
    for (final rec in await _base.enseignants.find(db)) {
      final String? c = rec.value['codeAcces'] as String?;
      if (c != null && c.isNotEmpty) codes.add(c.toUpperCase());
    }
    for (final rec in await _base.etudiants.find(db)) {
      final String? c = rec.value['codeAcces'] as String?;
      if (c != null && c.isNotEmpty) codes.add(c.toUpperCase());
    }
    return codes;
  }

  @override
  Future<String> genererCodeDisponible() async {
    final Database db = await _base.obtenirBase();
    final Set<String> existants = await _listerTousCodesExistants(db);
    return genererCodeEcoleUnique(existants);
  }

  @override
  Future<SessionEcole> creerPremierAdministrateur({
    required String prenom,
    required String nom,
    required String email,
    String? chiffresPersonnalises,
  }) async {
    final Database db = await _base.obtenirBase();
    final bool existeDeja = (await _base.admins.count(db)) > 0;
    if (existeDeja) {
      throw const ErreurDroitsEcole(
        'Le premier administrateur a déjà été créé. Veuillez vous connecter.',
      );
    }

    final String prenomPropre = prenom.trim();
    final String nomPropre = nom.trim();
    final String emailPropre = email.trim();
    if (prenomPropre.isEmpty || nomPropre.isEmpty) {
      throw const ErreurValidationEcole(
        'Le prénom et le nom sont obligatoires.',
      );
    }

    final String codeFinal;
    final String chiffres = (chiffresPersonnalises ?? '').trim();
    if (chiffres.isEmpty) {
      final Set<String> existants = await _listerTousCodesExistants(db);
      codeFinal = genererCodeEcoleUnique(existants);
    } else {
      if (!sontChiffresCodeValides(chiffres)) {
        throw const ErreurValidationEcole(
          'Le code doit contenir 4 ou 5 chiffres après ESTEM-.',
        );
      }
      final String candidat = construireCodeEcole(chiffres);
      final Set<String> existants = await _listerTousCodesExistants(db);
      if (existants.contains(candidat)) {
        throw const ErreurValidationEcole('Ce code est déjà utilisé.');
      }
      codeFinal = candidat;
    }

    final String maintenant = _horloge().toIso8601String();
    final AdminEcole admin = AdminEcole(
      id: genererIdEntite('adm'),
      codeAcces: codeFinal,
      prenom: prenomPropre,
      nom: nomPropre,
      email: emailPropre,
      actif: true,
      creeLeIso: maintenant,
      modifieLeIso: maintenant,
    );

    await _base.admins.record(admin.id).put(db, admin.toMap());
    await _reinitialiserSecurite(db, RoleUtilisateur.admin);

    final SessionEcole session = SessionEcole(
      utilisateurId: admin.id,
      role: RoleUtilisateur.admin,
      codeAcces: admin.codeAcces,
      prenom: admin.prenom,
      nom: admin.nom,
      connecteLeIso: maintenant,
    );
    _sessionActive = session;
    return session;
  }

  Future<EtatSecuriteConnexion> _lireEtatSecurite(
    Database db,
    RoleUtilisateur role,
  ) async {
    final Map<String, Object?>? map =
        await _base.securiteConnexion.record(role.cle).get(db);
    if (map == null) {
      return EtatSecuriteConnexion(role: role);
    }
    return EtatSecuriteConnexion.fromMap(map);
  }

  Future<void> _reinitialiserSecurite(
    Database db,
    RoleUtilisateur role,
  ) async {
    await _base.securiteConnexion.record(role.cle).delete(db);
  }

  Future<ErreurAccesEcole> _enregistrerEchec(
    Database db,
    RoleUtilisateur role,
    String messageBase,
  ) async {
    final DateTime maintenant = _horloge();
    final EtatSecuriteConnexion precedent = await _lireEtatSecurite(db, role);
    final int nouveauxEchecs =
        precedent.estBloque(maintenant) ? precedent.echecsConsecutifs : precedent.echecsConsecutifs + 1;

    if (nouveauxEchecs >= maxEchecsAvantBlocage) {
      final DateTime finBlocage = maintenant.add(dureeBlocage);
      final EtatSecuriteConnexion bloque = EtatSecuriteConnexion(
        role: role,
        echecsConsecutifs: nouveauxEchecs,
        bloqueJusquaIso: finBlocage.toIso8601String(),
      );
      await _base.securiteConnexion
          .record(role.cle)
          .put(db, bloque.toMap());
      return const ErreurAccesEcole(
        'Trop de tentatives. Accès bloqué pendant 1 minute.',
        secondesBlocage: 60,
      );
    }

    final EtatSecuriteConnexion maj = EtatSecuriteConnexion(
      role: role,
      echecsConsecutifs: nouveauxEchecs,
    );
    await _base.securiteConnexion.record(role.cle).put(db, maj.toMap());
    final int restants = maxEchecsAvantBlocage - nouveauxEchecs;
    return ErreurAccesEcole(
      '$messageBase ($restants tentative${restants > 1 ? 's' : ''} restante${restants > 1 ? 's' : ''}).',
    );
  }

  @override
  Future<int> secondesBlocageRestantes(RoleUtilisateur role) async {
    final Database db = await _base.obtenirBase();
    final EtatSecuriteConnexion etat = await _lireEtatSecurite(db, role);
    final DateTime maintenant = _horloge();
    final int sec = etat.secondesRestantes(maintenant);
    if (sec == 0 && etat.bloqueJusquaIso != null) {
      await _reinitialiserSecurite(db, role);
    }
    return sec;
  }

  Future<({
    RoleUtilisateur role,
    String id,
    String codeAcces,
    String prenom,
    String nom,
    bool actif,
  })?> _trouverParCode(Database db, String codeComplet) async {
    final String cible = codeComplet.trim().toUpperCase();

    final RecordSnapshot<String, Map<String, Object?>>? recAdmin =
        await _base.admins.findFirst(
      db,
      finder: Finder(filter: Filter.equals('codeAcces', cible)),
    );
    if (recAdmin != null) {
      final AdminEcole a = AdminEcole.fromMap(recAdmin.value);
      return (
        role: RoleUtilisateur.admin,
        id: a.id,
        codeAcces: a.codeAcces,
        prenom: a.prenom,
        nom: a.nom,
        actif: a.actif,
      );
    }

    final RecordSnapshot<String, Map<String, Object?>>? recEns =
        await _base.enseignants.findFirst(
      db,
      finder: Finder(filter: Filter.equals('codeAcces', cible)),
    );
    if (recEns != null) {
      final EnseignantEcole e = EnseignantEcole.fromMap(recEns.value);
      return (
        role: RoleUtilisateur.enseignant,
        id: e.id,
        codeAcces: e.codeAcces,
        prenom: e.prenom,
        nom: e.nom,
        actif: e.actif,
      );
    }

    final RecordSnapshot<String, Map<String, Object?>>? recEtud =
        await _base.etudiants.findFirst(
      db,
      finder: Finder(filter: Filter.equals('codeAcces', cible)),
    );
    if (recEtud != null) {
      final EtudiantEcole s = EtudiantEcole.fromMap(recEtud.value);
      return (
        role: RoleUtilisateur.etudiant,
        id: s.id,
        codeAcces: s.codeAcces,
        prenom: s.prenom,
        nom: s.nom,
        actif: s.actif,
      );
    }

    return null;
  }

  @override
  Future<SessionEcole> connecter({
    required RoleUtilisateur role,
    required String chiffres,
  }) async {
    final Database db = await _base.obtenirBase();
    final DateTime maintenant = _horloge();
    final EtatSecuriteConnexion etat = await _lireEtatSecurite(db, role);

    if (etat.estBloque(maintenant)) {
      final int sec = etat.secondesRestantes(maintenant);
      throw ErreurAccesEcole(
        'Accès temporairement bloqué. Réessayez dans $sec s.',
        secondesBlocage: sec,
      );
    } else if (etat.bloqueJusquaIso != null) {
      await _reinitialiserSecurite(db, role);
    }

    final String propre = chiffres.trim();
    if (!sontChiffresCodeValides(propre)) {
      throw await _enregistrerEchec(
        db,
        role,
        'Code invalide : saisissez 4 ou 5 chiffres après ESTEM-',
      );
    }

    final String codeComplet = construireCodeEcole(propre);
    final compte = await _trouverParCode(db, codeComplet);

    if (compte == null) {
      throw await _enregistrerEchec(db, role, 'Code inconnu');
    }

    if (compte.role != role) {
      throw await _enregistrerEchec(
        db,
        role,
        'Ce code appartient à un autre rôle (${compte.role.libelle})',
      );
    }

    if (!compte.actif) {
      throw await _enregistrerEchec(
        db,
        role,
        'Ce compte est désactivé',
      );
    }

    await _reinitialiserSecurite(db, role);
    final SessionEcole session = SessionEcole(
      utilisateurId: compte.id,
      role: compte.role,
      codeAcces: compte.codeAcces,
      prenom: compte.prenom,
      nom: compte.nom,
      connecteLeIso: maintenant.toIso8601String(),
    );
    _sessionActive = session;
    return session;
  }

  @override
  void deconnecter() {
    _sessionActive = null;
  }

  @override
  SessionEcole verifierRole(RoleUtilisateur roleAttendu) {
    final SessionEcole? session = _sessionActive;
    if (session == null) {
      throw const ErreurDroitsEcole(
        'Session expirée. Veuillez vous reconnecter.',
      );
    }
    if (session.role != roleAttendu) {
      throw ErreurDroitsEcole(
        'Accès refusé : rôle ${roleAttendu.libelle} requis.',
      );
    }
    return session;
  }
}
