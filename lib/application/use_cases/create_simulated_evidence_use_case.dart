import '../../domain/entities/evidence.dart';
import '../../domain/value_objects/geo_coordinate.dart';
import '../../domain/value_objects/accuracy.dart';
import '../../domain/value_objects/timestamp_info.dart';
import 'input/create_evidence_input.dart';

/// Caso de uso para crear una Evidence SIMULADA.
class CreateSimulatedEvidenceUseCase {
  const CreateSimulatedEvidenceUseCase();

  Evidence execute(CreateEvidenceInput input) {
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

    return Evidence.create(
      id: input.id,
      coordinate: coordinate,
      accuracy: accuracy,
      timestamp: timestamp,
      origin: EvidenceOrigin.simulated,
    );
  }
}