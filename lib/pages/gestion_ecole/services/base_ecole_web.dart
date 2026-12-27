import 'package:sembast_web/sembast_web.dart';

/// Ouvre la base Sembast persistante dans IndexedDB sur le web.
Future<Database> ouvrirBasePlateforme(String nomBase) {
  return databaseFactoryWeb.openDatabase(nomBase);
}
