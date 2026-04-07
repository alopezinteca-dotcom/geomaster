import '../../domain/entities/evidence.dart';

/// Puerto de salida para la persistencia de evidencias.
///
/// Define QUÉ necesita la aplicación,
/// no CÓMO se implementa.
abstract class EvidenceRepository {
  /// Guarda una evidencia.
  ///
  /// Lanza excepción si no puede persistirse.
  Future<void> save(Evidence evidence);

  /// Devuelve todas las evidencias almacenadas.
  ///
  /// El orden queda a criterio de la implementación.
  Future<List<Evidence>> getAll();

  /// Busca una evidencia por id.
  ///
  /// Devuelve null si no existe.
  Future<Evidence?> getById(String id);
}