import '../repositories/evidence_repository.dart';
import 'input/create_evidence_input.dart';
import '../../domain/entities/evidence.dart';
import '../../domain/value_objects/geo_coordinate.dart';
import '../../domain/value_objects/accuracy.dart';
import '../../domain/value_objects/timestamp_info.dart';

/// Caso de uso para crear y PERSISTIR una Evidence SIMULADA.
///
/// Regla:
/// - La simulación también se guarda
/// - La diferencia es solo el origen
class CreateSimulatedEvidenceUseCase {
  final EvidenceRepository repository;

  const CreateSimulatedEvidenceUseCase({
    required this.repository,
  });

  Future<Evidence> execute(CreateEvidenceInput input) async {
    final GeoCoordinate coordinate = GeoCoordinate.fromRaw(
      latitude: input.latitude,
      longitude: input.longitude,
    );

    final Accuracy accuracy = Accuracy.fromMeters(
      input.accuracyMeters,
    );

    final TimestampInfo timestamp = TimestampInfo.now(
      timezone: input.timezone,
    );

    final Evidence evidence = Evidence.create(
      id: input.id,
      coordinate: coordinate,
      accuracy: accuracy,
      timestamp: timestamp,
      origin: EvidenceOrigin.simulated,
    );

    // ✅ Persistencia incluida en el caso de uso
    await repository.save(evidence);

    return evidence;
  }
}