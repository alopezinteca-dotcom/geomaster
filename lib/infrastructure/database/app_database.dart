import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'app_database.g.dart';

/// Tabla de evidencias geoespaciales.
///
/// IMPORTANTE:
/// - Solo contiene valores primitivos.
/// - NO hay lógica de dominio aquí.
/// - El mapeo a Entities se hace en el repositorio.
class EvidencesTable extends Table {
  /// Identificador único (UUID)
  TextColumn get id => text()();

  /// Coordenadas normalizadas
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();

  /// Precisión en metros
  RealColumn get accuracyMeters => real()();

  /// Timestamp en UTC (ISO 8601)
  TextColumn get utcTimestamp => text()();

  /// Zona horaria original
  TextColumn get timezone => text()();

  /// Origen (real / simulated)
  TextColumn get origin => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [EvidencesTable])
class AppDatabase extends _$AppDatabase {
  /// Constructor genérico.
  ///
  /// Recibe un QueryExecutor para permitir:
  /// - SQLite en disco (producción)
  /// - SQLite en memoria (tests)
  AppDatabase(QueryExecutor executor) : super(executor);

  /// ✅ Constructor específico para tests.
  ///
  /// Usa una base de datos SQLite en memoria.
  /// NO requiere Flutter ni plugins.
  AppDatabase.inMemory() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 1;
}
