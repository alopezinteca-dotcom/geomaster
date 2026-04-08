import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Abre una base de datos SQLite persistente en producción.
Future<QueryExecutor> openDatabase() async {
  final Directory dir = await getApplicationDocumentsDirectory();
  final File file = File(p.join(dir.path, 'geomaster.db'));
  return NativeDatabase(file);
}