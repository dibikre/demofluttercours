import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../composants/entete_soleil.dart';
import '../../composants/ui_soleil_foret.dart';
import '../../theme/soleil_foret_theme.dart';
import '../menu.bottom.dart';
import '../menu.page.dart';
import 'modeles/meteo.modele.dart';
import 'services/service_meteo.dart';

/// Page Météo selon le modèle « Tableau de bord » (DESIGN.md §8) :
/// grande carte en dégradé avec valeur en Affichage, puis petites tuiles.
class MeteoPage extends StatefulWidget {
  const MeteoPage({super.key});

  @override
  State<MeteoPage> createState() => _MeteoPageState();
}

class _MeteoPageState extends State<MeteoPage> {
  final ServiceMeteo _serviceMeteo = ServiceMeteo();
  final TextEditingController _champVille = TextEditingController(
    text: 'Casablanca',
  );

  static const List<String> _villesRapides = [
    'Casablanca',
    'Rabat',
    'Marrakech',
    'Fès',
    'Paris',
  ];

  bool _chargement = false;
  String _erreur = '';
  Meteo? _meteo;

  @override
  void dispose() {
    _champVille.dispose();
    super.dispose();
  }

  Future<void> _rechercher([String? villeForcee]) async {
    final String cible = (villeForcee ?? _champVille.text).trim();
    if (villeForcee != null) {
      _champVille.text = villeForcee;
    }

    HapticFeedback.lightImpact();
    setState(() {
      _chargement = true;
      _erreur = '';
    });

    try {
      final Meteo resultat = await _serviceMeteo.obtenirMeteoParVille(cible);
      if (!mounted) return;
      setState(() => _meteo = resultat);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _meteo = null;
        _erreur = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() => _chargement = false);
      }
    }
  }

  Widget _tuileDetail(IconData icone, String libelle, String valeur) {
    return CarteStatique(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(icone, color: AppColors.vert, size: 24),
          const SizedBox(width: AppSpacing.entreIconeEtTexte),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(libelle, style: AppTypography.legende),
                const SizedBox(height: 2),
                Text(
                  valeur,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.titreCarte,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _carteMeteo(Meteo meteo) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: AppColors.degradeForet,
            borderRadius: BorderRadius.circular(AppRadii.carte),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          meteo.pays.isNotEmpty
                              ? '${meteo.ville}, ${meteo.pays}'
                              : meteo.ville,
                          style: AppTypography.titrePage,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          meteo.description,
                          style: AppTypography.corps.copyWith(
                            color: AppColors.surface.withAlpha(225),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.network(
                    meteo.urlIcone,
                    width: 72,
                    height: 72,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.cloud_rounded,
                      size: 56,
                      color: AppColors.soleil,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '${meteo.temperature.toStringAsFixed(1)} °C',
                style: AppTypography.affichage.copyWith(
                  color: AppColors.surface,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Min ${meteo.tempMin.toStringAsFixed(1)} °C · Max ${meteo.tempMax.toStringAsFixed(1)} °C',
                style: AppTypography.legende.copyWith(
                  color: AppColors.surface.withAlpha(220),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.entreCartes),
        LayoutBuilder(
          builder: (context, constraints) {
            final int colonnes = constraints.maxWidth >= 520 ? 4 : 2;
            const double espace = AppSpacing.entreCartes;
            final double largeurTuile =
                (constraints.maxWidth - espace * (colonnes - 1)) / colonnes;
            return Wrap(
              spacing: espace,
              runSpacing: espace,
              children: [
                SizedBox(
                  width: largeurTuile,
                  child: _tuileDetail(
                    Icons.thermostat_rounded,
                    'Ressenti',
                    '${meteo.ressenti.toStringAsFixed(1)} °C',
                  ),
                ),
                SizedBox(
                  width: largeurTuile,
                  child: _tuileDetail(
                    Icons.water_drop_rounded,
                    'Humidité',
                    '${meteo.humidite} %',
                  ),
                ),
                SizedBox(
                  width: largeurTuile,
                  child: _tuileDetail(
                    Icons.air_rounded,
                    'Vent',
                    '${meteo.vitesseVentKmh.toStringAsFixed(1)} km/h',
                  ),
                ),
                SizedBox(
                  width: largeurTuile,
                  child: _tuileDetail(
                    Icons.speed_rounded,
                    'Pression',
                    '${meteo.pression} hPa',
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageSoleilForet(
      titre: 'Météo',
      largeurMaxContenu: 680,
      drawer: const MenuPage(routeActive: 'meteo'),
      navigationLaterale: const BarreNavigationLaterale(routeActive: 'meteo'),
      enfants: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _champVille,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _rechercher(),
                decoration: const InputDecoration(
                  labelText: 'Ville',
                  hintText: 'Ex : Casablanca',
                  prefixIcon: Icon(Icons.location_city_rounded),
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _chargement ? null : () => _rechercher(),
                icon: const Icon(Icons.search_rounded),
                label: const Text('Chercher'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final ville in _villesRapides)
              ChoiceChip(
                label: Text(ville),
                selected: _meteo?.ville.toLowerCase() == ville.toLowerCase(),
                selectedColor: AppColors.vert,
                backgroundColor: AppColors.vertClair,
                labelStyle: AppTypography.legende.copyWith(
                  color: _meteo?.ville.toLowerCase() == ville.toLowerCase()
                      ? AppColors.surface
                      : AppColors.foret,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadii.pastille),
                ),
                onSelected: _chargement ? null : (_) => _rechercher(ville),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.entreSections),
        if (_chargement)
          const Column(
            children: [
              SqueletteBloc(hauteur: 210),
              SizedBox(height: AppSpacing.entreCartes),
              Row(
                children: [
                  Expanded(child: SqueletteBloc(hauteur: 76)),
                  SizedBox(width: AppSpacing.entreCartes),
                  Expanded(child: SqueletteBloc(hauteur: 76)),
                ],
              ),
            ],
          ),
        if (!_chargement && _erreur.isNotEmpty)
          EtatErreur(
            message: _erreur,
            onReessayer: () => _rechercher(),
          ),
        if (!_chargement && _erreur.isEmpty && _meteo != null)
          _carteMeteo(_meteo!),
        if (!_chargement && _erreur.isEmpty && _meteo == null)
          const EtatVide(
            icone: Icons.cloud_outlined,
            message: 'Saisissez une ville puis appuyez sur Chercher.',
          ),
      ],
    );
  }
}
