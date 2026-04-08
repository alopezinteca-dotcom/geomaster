import 'package:test/test.dart';

import '../../../lib/application/use_cases/create_simulated_evidence_use_case.dart';
import '../../../lib/application/use_cases/input/create_evidence_input.dart';
import '../../../lib/infrastructure/repositories/in_memory_evidence_repository.dart';
import '../../../lib/domain/entities/evidence.dart';

void main() {
  group('CreateSimulatedEvidenceUseCase', () {
    late CreateSimulatedEvidenceUseCase useCase;
    late InMemoryEvidenceRepository repository;

    setUp(() {
      repository = InMemoryEvidenceRepository();
      useCase = CreateSimulatedEvidenceUseCase(
        repository: repository,
      );
    });

    test('creates and stores a SIMULATED Evidence successfully', () async {
      // Arrange
      final input = CreateEvidenceInput(
        id: 'simulated-1',
        latitude: 48.856613,
        longitude: 2.352222,
        accuracyMeters: 250.0,
        timezone: 'Europe/Paris',
      );

      // Act
      final Evidence evidence = await useCase.execute(input);

      // Assert
      expect(evidence.origin, equals(EvidenceOrigin.simulated));

      final stored = await repository.getById('simulated-1');
      expect(stored, isNotNull);
      expect(stored!.origin, equals(EvidenceOrigin.simulated));
    });
  });
}
