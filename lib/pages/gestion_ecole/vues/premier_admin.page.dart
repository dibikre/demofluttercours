import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';
import '../composants/composants_ecole.dart';
import '../modeles/modeles_ecole.dart';
import '../services/exceptions_ecole.dart';
import '../services/service_auth_ecole.dart';
import 'espace_admin_ecole.page.dart';

/// Assistant affiché uniquement au premier lancement, lorsqu'aucun
/// administrateur n'existe encore dans la base Sembast.
class PremierAdminPage extends StatefulWidget {
  const PremierAdminPage({super.key});

  @override
  State<PremierAdminPage> createState() => _PremierAdminPageState();
}

class _PremierAdminPageState extends State<PremierAdminPage> {
  final TextEditingController _ctrlPrenom = TextEditingController();
  final TextEditingController _ctrlNom = TextEditingController();
  final TextEditingController _ctrlEmail = TextEditingController();
  final TextEditingController _ctrlChiffres = TextEditingController();

  bool _chargement = false;
  bool _codePersonnalise = false;
  String? _erreur;

  @override
  void dispose() {
    _ctrlPrenom.dispose();
    _ctrlNom.dispose();
    _ctrlEmail.dispose();
    _ctrlChiffres.dispose();
    super.dispose();
  }

  Future<void> _creer() async {
    if (_chargement) return;
    setState(() {
      _chargement = true;
      _erreur = null;
    });
    try {
      final SessionEcole session =
          await ServiceAuthEcole.instance.creerPremierAdministrateur(
        prenom: _ctrlPrenom.text,
        nom: _ctrlNom.text,
        email: _ctrlEmail.text,
        chiffresPersonnalises: _codePersonnalise ? _ctrlChiffres.text : null,
      );
      if (!mounted) return;
      await _afficherCodeCree(session);
    } on ExceptionEcole catch (e) {
      if (mounted) setState(() => _erreur = e.message);
    } catch (e) {
      if (mounted) setState(() => _erreur = e.toString());
    } finally {
      if (mounted) setState(() => _chargement = false);
    }
  }

  Future<void> _afficherCodeCree(SessionEcole session) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Administrateur créé'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Conservez précieusement ce code d’accès. Il sera demandé lors de vos prochaines connexions :',
              style: AppTypography.corps,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.vertClair,
                borderRadius: BorderRadius.circular(AppRadii.champ),
              ),
              child: SelectableText(
                session.codeAcces,
                textAlign: TextAlign.center,
                style: AppTypography.titrePage.copyWith(
                  color: AppColors.foret,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: session.codeAcces));
                afficherMessageTemporaire(ctx, 'Code copié');
              },
              icon: const Icon(Icons.copy_rounded, size: 20),
              label: const Text('Copier le code'),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Accéder'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      routeSoleilForet(EspaceAdminEcolePage(session: session)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageSoleilForet(
      titre: 'Premier lancement',
      afficherRetour: true,
      largeurMaxContenu: 560,
      enfants: [
        const Text(
          'Créer le premier administrateur',
          style: AppTypography.titreSection,
        ),
        const SizedBox(height: 6),
        Text(
          'La base démarre vide. Créez le compte administrateur principal pour initialiser l’école.',
          style: AppTypography.corps.copyWith(color: AppColors.texteDoux),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        CarteStatique(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _ctrlPrenom,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Prénom',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _ctrlNom,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  prefixIcon: Icon(Icons.person_rounded),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _ctrlEmail,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email (optionnel)',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 14),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Choisir mon propre code numérique',
                  style: AppTypography.corps,
                ),
                subtitle: const Text(
                  'Sinon, un code aléatoire unique est généré automatiquement.',
                  style: AppTypography.legende,
                ),
                value: _codePersonnalise,
                activeThumbColor: AppColors.vert,
                onChanged: (v) => setState(() {
                  _codePersonnalise = v;
                  _erreur = null;
                }),
              ),
              if (_codePersonnalise) ...[
                const SizedBox(height: 8),
                ChampCodeEstem(
                  controller: _ctrlChiffres,
                  desactive: _chargement,
                  onSubmitted: _creer,
                ),
              ],
              if (_erreur != null) ...[
                const SizedBox(height: 14),
                Text(
                  _erreur!,
                  style: AppTypography.legende.copyWith(
                    color: AppColors.erreur,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _chargement ? null : _creer,
                icon: _chargement
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.surface,
                        ),
                      )
                    : const Icon(Icons.check_rounded, size: 20),
                label: const Text('Créer et accéder'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
