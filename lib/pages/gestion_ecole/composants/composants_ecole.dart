import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';
import '../modeles/modeles_ecole.dart';
import '../services/generateurs_code_ecole.dart';
import '../services/service_auth_ecole.dart';

/// Champ de saisie d'un code d'accès avec préfixe fixe `ESTEM-` et clavier numérique.
class ChampCodeEstem extends StatelessWidget {
  final TextEditingController controller;
  final String? erreur;
  final bool desactive;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onSubmitted;
  final bool autofocus;
  final String? hintText;

  const ChampCodeEstem({
    super.key,
    required this.controller,
    this.erreur,
    this.desactive = false,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.hintText = '4 ou 5 chiffres',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Code d’accès',
          style: AppTypography.legende.copyWith(
            color: AppColors.foret,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.vertClair,
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(AppRadii.champ),
                ),
                border: Border.all(
                  color: erreur != null ? AppColors.erreur : AppColors.contour,
                  width: 1,
                ),
              ),
              child: Text(
                prefixeCodeEcole,
                style: AppTypography.titreCarte.copyWith(
                  color: AppColors.foret,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Expanded(
              child: TextField(
                controller: controller,
                enabled: !desactive,
                autofocus: autofocus,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.go,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(5),
                ],
                onChanged: onChanged,
                onSubmitted: (_) => onSubmitted?.call(),
                style: AppTypography.titreCarte.copyWith(
                  letterSpacing: 1.5,
                ),
                decoration: InputDecoration(
                  hintText: hintText,
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.horizontal(
                      right: Radius.circular(AppRadii.champ),
                    ),
                    borderSide: BorderSide(color: AppColors.contour, width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(AppRadii.champ),
                    ),
                    borderSide: BorderSide(
                      color:
                          erreur != null ? AppColors.erreur : AppColors.contour,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.horizontal(
                      right: Radius.circular(AppRadii.champ),
                    ),
                    borderSide: BorderSide(
                      color: erreur != null ? AppColors.erreur : AppColors.vert,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        if (erreur != null) ...[
          const SizedBox(height: 8),
          Text(
            erreur!,
            style: AppTypography.legende.copyWith(
              color: AppColors.erreur,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}

/// Déconnecte la session courante et ramène au menu de gestion d'école.
Future<void> demanderDeconnexionEcole(BuildContext context) async {
  final bool? confirme = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Déconnexion'),
      content: const Text('Souhaitez-vous vous déconnecter de cet espace ?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Déconnexion'),
        ),
      ],
    ),
  );
  if (confirme == true && context.mounted) {
    ServiceAuthEcole.instance.deconnecter();
    Navigator.of(context).pop();
  }
}

/// Bouton de déconnexion blanc pour l'en-tête « Soleil et forêt ».
class BoutonDeconnexionEntete extends StatelessWidget {
  const BoutonDeconnexionEntete({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Déconnexion',
      onPressed: () => demanderDeconnexionEcole(context),
      icon: const Icon(
        Icons.logout_rounded,
        color: AppColors.surface,
        size: 24,
      ),
    );
  }
}

/// Gabarit d'espace encore vide utilisé à l'étape 1 pour les 3 rôles.
class EspaceVideEcole extends StatelessWidget {
  final SessionEcole session;
  final String titrePage;
  final String messageEtape;
  final IconData icone;

  const EspaceVideEcole({
    super.key,
    required this.session,
    required this.titrePage,
    required this.messageEtape,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          ServiceAuthEcole.instance.deconnecter();
        }
      },
      child: PageSoleilForet(
        titre: titrePage,
        afficherRetour: false,
        largeurMaxContenu: 680,
        actions: const [
          BoutonDeconnexionEntete(),
        ],
        enfants: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.degradeForet,
              borderRadius: BorderRadius.circular(AppRadii.carte),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.nomComplet,
                        style: AppTypography.titreSection.copyWith(
                          color: AppColors.surface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${session.role.libelle} · ${session.codeAcces}',
                        style: AppTypography.legende.copyWith(
                          color: AppColors.surface.withAlpha(220),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(icone, color: AppColors.soleil, size: 32),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.entreSections),
          CarteStatique(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icone, color: AppColors.vert, size: 24),
                    const SizedBox(width: AppSpacing.entreIconeEtTexte),
                    const Expanded(
                      child: Text(
                        'Espace prêt',
                        style: AppTypography.titreSection,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  messageEtape,
                  style: AppTypography.corps.copyWith(
                    color: AppColors.texteDoux,
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () => demanderDeconnexionEcole(context),
                  icon: const Icon(Icons.logout_rounded, size: 20),
                  label: const Text('Déconnexion'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
