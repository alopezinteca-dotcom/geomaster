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
/// - Se realiza el wiring de dependencias
///
/// El dominio, la aplicación y la infraestructura
/// NO conocen esta clase.
class AppContainer {
  /// Singleton simple para mantener dependencias vivas.
  static final AppContainer instance = AppContainer._internal();

  AppContainer._internal();

  // --- Base de datos ---
  late final AppDatabase _database;

  // --- Repositorios ---
  late final EvidenceRepository evidenceRepository;

  // --- Casos de uso ---
  late final CreateEvidenceUseCase createEvidenceUseCase;
  late final CreateSimulatedEvidenceUseCase createSimulatedEvidenceUseCase;

  /// Inicializa el contenedor para PRODUCCIÓN.
  ///
  /// Usa:
  /// - SQLite en disco
  /// - Repositorio SQLite real
  /// - Use cases con persistencia automática
  Future<void> initProduction() async {
    // Abrimos la conexión real a la base de datos
    final executor = await openDatabase();
    _database = AppDatabase(executor);

    // Inyectamos la implementación real del repositorio
    evidenceRepository = SqliteEvidenceRepository(_database);

    // Creamos los casos de uso con el repositorio inyectado
    createEvidenceUseCase = CreateEvidenceUseCase(
      repository: evidenceRepository,
    );

    createSimulatedEvidenceUseCase = CreateSimulatedEvidenceUseCase(
      repository: evidenceRepository,
    );
  }

  /// Inicializa el contenedor para TEST / DESARROLLO.
  ///
  /// Usa:
  /// - Base de datos en memoria
  /// - Repositorio en memoria
  ///
  /// NO hay IO ni plugins Flutter.
  void initForTesting() {
    _database = AppDatabase.inMemory();

    evidenceRepository = InMemoryEvidenceRepository();

    createEvidenceUseCase = CreateEvidenceUseCase(
      repository: evidenceRepository,
    );

    createSimulatedEvidenceUseCase = CreateSimulatedEvidenceUseCase(
      repository: evidenceRepository,
    );
  }

  /// Libera recursos de infraestructura.
  ///
  /// Llamar al cerrar la app o al finalizar tests.
  Future<void> dispose() async {
    await _database.close();
  }
}