import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart';

/// Ouvre la base Sembast persistante sur Android, iOS et bureau.
Future<Database> ouvrirBasePlateforme(String nomBase) async {
  final dir = await getApplicationDocumentsDirectory();
  final String chemin = p.join(dir.path, '$nomBase.db');
  return databaseFactoryIo.openDatabase(chemin);
}
