import '../application/repositories/evidence_repository.dart';
import '../application/use_cases/create_evidence_use_case.dart';
import '../application/use_cases/create_simulated_evidence_use_case.dart';
import '../infrastructure/database/app_database.dart';
import '../infrastructure/database/database_connection.dart';
import '../infrastructure/repositories/in_memory_evidence_repository.dart';
import '../infrastructure/repositories/sqlite/sqlite_evidence_repository.dart';

/// Contenedor de dependencias de la aplicación (Composition Root).
///
/// Este es el ÚNICO lugar del sistema donde:
/// - Se conectan las capas (Application ↔ Infrastructure)
/// - Se deciden las implementaciones concretas
/// - Se accede a IO / plataforma cuando es necesario
///
/// El resto del sistema NO conoce esta clase.
class AppContainer {
  /// Singleton simple para mantener dependencias vivas en la app.
  static final AppContainer instance = AppContainer._internal();

  AppContainer._internal();

  // --- Base de datos ---
  late final AppDatabase _database;

  // --- Repositorios (puertos) ---
  late final EvidenceRepository evidenceRepository;

  // --- Casos de uso ---
  late final CreateEvidenceUseCase createEvidenceUseCase;
  late final CreateSimulatedEvidenceUseCase createSimulatedEvidenceUseCase;

  /// Inicializa el contenedor para PRODUCCIÓN.
  ///
  /// Usa:
  /// - SQLite en disco
  /// - Repositorio SQLite real
  ///
  /// El acceso a IO está delegado a `database_connection.dart`.
  Future<void> initProduction() async {
    final executor = await openDatabase();
    _database = AppDatabase(executor);

    evidenceRepository = SqliteEvidenceRepository(_database);

    createEvidenceUseCase = const CreateEvidenceUseCase();
    createSimulatedEvidenceUseCase =
        const CreateSimulatedEvidenceUseCase();
  }

  /// Inicializa el contenedor para TEST / DESARROLLO.
  ///
  /// Usa:
  /// - Base de datos en memoria
  /// - Repositorio en memoria
  ///
  /// NO hay acceso a disco ni a plugins Flutter.
  void initForTesting() {
    _database = AppDatabase.inMemory();

    evidenceRepository = InMemoryEvidenceRepository();

    createEvidenceUseCase = const CreateEvidenceUseCase();
    createSimulatedEvidenceUseCase =
        const CreateSimulatedEvidenceUseCase();
  }

  /// Libera recursos de infraestructura.
  ///
  /// Debe llamarse al cerrar la app o entre tests si aplica.
  Future<void> dispose() async {
    await _database.close();
  }
}