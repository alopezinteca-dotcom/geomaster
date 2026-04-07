import '../../application/repositories/evidence_repository.dart';
import '../../domain/entities/evidence.dart';

/// Implementación en memoria del EvidenceRepository.
///
/// Usada para:
/// - testing
/// - desarrollo
/// - validación de casos de uso
///
/// NO debe usarse en producción.
class InMemoryEvidenceRepository implements EvidenceRepository {
  final Map<String, Evidence> _storage = {};

  @override
  Future<void> save(Evidence evidence) async {
    _storage[evidence.id] = evidence;
  }

  @override
  Future<List<Evidence>> getAll() async {
    return _storage.values.toList();
  }

  @override
  Future<Evidence?> getById(String id) async {
    return _storage[id];
  }

  /// Borra todo el contenido en memoria.
  ///
  /// Útil para tests.
  void clear() {
    _storage.clear();
  }
}