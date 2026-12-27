import 'dart:async';

import 'package:flutter/foundation.dart';

import '../modeles/modeles_ecole.dart';
import '../services/contrats_services_ecole.dart';
import '../services/exceptions_ecole.dart';
import '../services/service_auth_ecole.dart';

/// Contrôleur de connexion et de verrouillage temporaire (1 min après 5 échecs).
class ControleurConnexionEcole extends ChangeNotifier {
  ControleurConnexionEcole({
    required this.role,
    ContratAuthEcole? serviceAuth,
  }) : _serviceAuth = serviceAuth ?? ServiceAuthEcole.instance;

  final RoleUtilisateur role;
  final ContratAuthEcole _serviceAuth;

  bool _chargement = false;
  String? _erreur;
  int _secondesBlocage = 0;
  Timer? _minuteur;

  bool get chargement => _chargement;
  String? get erreur => _erreur;
  int get secondesBlocage => _secondesBlocage;
  bool get estBloque => _secondesBlocage > 0;

  Future<void> initialiser() async {
    _chargement = true;
    notifyListeners();
    try {
      final int sec = await _serviceAuth.secondesBlocageRestantes(role);
      _appliquerBlocage(sec);
    } finally {
      _chargement = false;
      notifyListeners();
    }
  }

  void effacerErreur() {
    if (_erreur != null && !estBloque) {
      _erreur = null;
      notifyListeners();
    }
  }

  void _appliquerBlocage(int secondes) {
    _minuteur?.cancel();
    _secondesBlocage = secondes > 0 ? secondes : 0;
    if (_secondesBlocage > 0) {
      _erreur =
          'Accès temporairement bloqué. Réessayez dans $_secondesBlocage s.';
      _minuteur = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_secondesBlocage <= 1) {
          timer.cancel();
          _secondesBlocage = 0;
          _erreur = null;
        } else {
          _secondesBlocage--;
          _erreur =
              'Accès temporairement bloqué. Réessayez dans $_secondesBlocage s.';
        }
        notifyListeners();
      });
    }
  }

  Future<SessionEcole?> connecter(String chiffres) async {
    if (estBloque || _chargement) return null;
    _chargement = true;
    _erreur = null;
    notifyListeners();
    try {
      final SessionEcole session = await _serviceAuth.connecter(
        role: role,
        chiffres: chiffres,
      );
      return session;
    } on ErreurAccesEcole catch (e) {
      if (e.secondesBlocage != null && e.secondesBlocage! > 0) {
        _appliquerBlocage(e.secondesBlocage!);
      } else {
        _erreur = e.message;
      }
      return null;
    } catch (e) {
      _erreur = e.toString();
      return null;
    } finally {
      _chargement = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _minuteur?.cancel();
    super.dispose();
  }
}
