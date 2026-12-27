// Modèle métier représentant les données météo renvoyées par OpenWeather
class Meteo {
  final String ville;
  final String pays;
  final double temperature;
  final double ressenti;
  final double tempMin;
  final double tempMax;
  final int humidite;
  final int pression;
  final double vitesseVent; // en m/s
  final String description;
  final String codeIcone;

  const Meteo({
    required this.ville,
    required this.pays,
    required this.temperature,
    required this.ressenti,
    required this.tempMin,
    required this.tempMax,
    required this.humidite,
    required this.pression,
    required this.vitesseVent,
    required this.description,
    required this.codeIcone,
  });

  // URL de l'icône officielle OpenWeather
  String get urlIcone => 'https://openweathermap.org/img/wn/$codeIcone@2x.png';

  // Vitesse du vent convertie en km/h
  double get vitesseVentKmh => vitesseVent * 3.6;

  // Construction depuis la réponse JSON de /data/2.5/weather
  factory Meteo.depuisJson(Map<String, dynamic> donnees) {
    final Map<String, dynamic> principal =
        (donnees['main'] as Map<String, dynamic>?) ?? {};
    final Map<String, dynamic> vent =
        (donnees['wind'] as Map<String, dynamic>?) ?? {};
    final Map<String, dynamic> sys =
        (donnees['sys'] as Map<String, dynamic>?) ?? {};
    final List<dynamic> listeWeather =
        (donnees['weather'] as List<dynamic>?) ?? [];
    final Map<String, dynamic> weather = listeWeather.isNotEmpty
        ? (listeWeather.first as Map<String, dynamic>)
        : {};

    final String descBrute = (weather['description'] ?? '').toString().trim();
    final String descFormatee = descBrute.isNotEmpty
        ? descBrute[0].toUpperCase() + descBrute.substring(1)
        : 'Conditions inconnues';

    return Meteo(
      ville: (donnees['name'] ?? '').toString(),
      pays: (sys['country'] ?? '').toString(),
      temperature: ((principal['temp'] as num?) ?? 0).toDouble(),
      ressenti: ((principal['feels_like'] as num?) ?? 0).toDouble(),
      tempMin: ((principal['temp_min'] as num?) ?? 0).toDouble(),
      tempMax: ((principal['temp_max'] as num?) ?? 0).toDouble(),
      humidite: ((principal['humidity'] as num?) ?? 0).toInt(),
      pression: ((principal['pressure'] as num?) ?? 0).toInt(),
      vitesseVent: ((vent['speed'] as num?) ?? 0).toDouble(),
      description: descFormatee,
      codeIcone: (weather['icon'] ?? '01d').toString(),
    );
  }
}
