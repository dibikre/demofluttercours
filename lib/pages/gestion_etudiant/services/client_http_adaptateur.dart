// Sélection automatique de l'adaptateur HTTP selon la plateforme cible
export 'client_http_io.dart'
    if (dart.library.html) 'client_http_web.dart';
