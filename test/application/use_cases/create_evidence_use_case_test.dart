import 'package:test/test.dart';

import '../../../lib/application/use_cases/create_evidence_use_case.dart';
import '../../../lib/application/use_cases/input/create_evidence_input.dart';
import '../../../lib/infrastructure/repositories/in_memory_evidence_repository.dart';
import '../../../lib/domain/entities/evidence.dart';

void main() {
  group('CreateEvidenceUseCase (REAL)', () {
    late CreateEvidenceUseCase useCase;
    late InMemoryEvidenceRepository repository;

    setUp(() {
      repository = InMemoryEvidenceRepository();
      useCase = CreateEvidenceUseCase(repository: repository);
    });

    test('creates and stores a REAL Evidence successfully', () async {
      final input = CreateEvidenceInput(
        id: 'evidence-1',
        latitude: 40.4167754,
        longitude: -3.7037902,
        accuracyMeters: 5.0,
        timezone: 'Europe/Madrid',
      );

      final Evidence evidence = await useCase.execute(input);

      expect(evidence.id, equals('evidence-1'));
      expect(evidence.origin, equals(EvidenceOrigin.real));

      final stored = await repository.getById('evidence-1');
      expect(stored, isNotNull);
      expect(stored!.origin, equals(EvidenceOrigin.real));
      expect(stored.timestamp.utc.isUtc, isTrue);
    });

    test('throws error when accuracy is unacceptable for REAL Evidence', () {
      final input = CreateEvidenceInput(
        id: 'evidence-2',
        latitude: 40.4167754,
        longitude: -3.7037902,
        accuracyMeters: 150.0,
        timezone: 'Europe/Madrid',
      );

      expect(
        () => useCase.execute(input),
        throwsArgumentError,
      );
    });
  });
}