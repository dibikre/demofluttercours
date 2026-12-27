import 'package:flutter/material.dart';

import '../menu.page.dart';
import 'modeles/meteo.modele.dart';
import 'services/service_meteo.dart';

// Page Météo affichant les conditions actuelles d'une ville via OpenWeather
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

  Future<void> _rechercher([String? villeForcee]) async {
    final String cible = (villeForcee ?? _champVille.text).trim();
    if (villeForcee != null) {
      _champVille.text = villeForcee;
    }

    setState(() {
      _chargement = true;
      _erreur = '';
    });

    try {
      final Meteo resultat = await _serviceMeteo.obtenirMeteoParVille(cible);
      if (!mounted) return;
      setState(() {
        _meteo = resultat;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _meteo = null;
        _erreur = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _chargement = false;
        });
      }
    }
  }

  Widget _tuileDetail(IconData icone, String libelle, String valeur) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icone, color: Colors.blue.shade700, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  libelle,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                Text(
                  valeur,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _carteMeteo(Meteo meteo) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              meteo.pays.isNotEmpty
                  ? '${meteo.ville}, ${meteo.pays}'
                  : meteo.ville,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Image.network(
              meteo.urlIcone,
              width: 88,
              height: 88,
              errorBuilder: (_, __, ___) =>
                  Icon(Icons.cloud, size: 72, color: Colors.blue.shade400),
            ),
            Text(
              '${meteo.temperature.toStringAsFixed(1)} °C',
              style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
            ),
            Text(
              meteo.description,
              style: TextStyle(fontSize: 18, color: Colors.blue.shade700),
            ),
            const SizedBox(height: 6),
            Text(
              'Min : ${meteo.tempMin.toStringAsFixed(1)} °C   •   Max : ${meteo.tempMax.toStringAsFixed(1)} °C',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 18),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.3,
              children: [
                _tuileDetail(
                  Icons.thermostat,
                  'Ressenti',
                  '${meteo.ressenti.toStringAsFixed(1)} °C',
                ),
                _tuileDetail(
                  Icons.water_drop,
                  'Humidité',
                  '${meteo.humidite} %',
                ),
                _tuileDetail(
                  Icons.air,
                  'Vent',
                  '${meteo.vitesseVentKmh.toStringAsFixed(1)} km/h',
                ),
                _tuileDetail(
                  Icons.speed,
                  'Pression',
                  '${meteo.pression} hPa',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _champVille.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Météo',
          style: TextStyle(fontSize: 26, color: Colors.green),
        ),
        iconTheme: const IconThemeData(color: Colors.green),
        backgroundColor: Colors.amberAccent,
      ),
      drawer: const MenuPage(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(
                              Icons.location_city,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: _chargement ? null : () => _rechercher(),
                        icon: const Icon(Icons.search),
                        label: const Text('Chercher'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: _villesRapides
                        .map(
                          (ville) => ActionChip(
                            label: Text(ville),
                            onPressed: _chargement
                                ? null
                                : () => _rechercher(ville),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 20),
                  if (_chargement)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.green),
                      ),
                    ),
                  if (_erreur.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        border: Border.all(color: Colors.red),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _erreur,
                        style: TextStyle(
                          color: Colors.red.shade900,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  if (_meteo != null && !_chargement) _carteMeteo(_meteo!),
                  if (_meteo == null && _erreur.isEmpty && !_chargement)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.cloud_outlined,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Saisissez une ville puis appuyez sur Chercher.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
