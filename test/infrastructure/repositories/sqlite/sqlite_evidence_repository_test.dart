import 'package:test/test.dart';

import '../../../../lib/infrastructure/database/app_database.dart';
import '../../../../lib/infrastructure/repositories/sqlite/sqlite_evidence_repository.dart';
import '../../../../lib/domain/entities/evidence.dart';
import '../../../../lib/domain/value_objects/geo_coordinate.dart';
import '../../../../lib/domain/value_objects/accuracy.dart';
import '../../../../lib/domain/value_objects/timestamp_info.dart';

void main() {
  late AppDatabase database;
  late SqliteEvidenceRepository repository;

  setUp(() {
    database = AppDatabase.inMemory();
    repository = SqliteEvidenceRepository(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('stores and retrieves Evidence using SQLite', () async {
    // Arrange
    final evidence = Evidence.create(
      id: 'sqlite-1',
      coordinate: GeoCoordinate.fromRaw(
        latitude: 41.387397,
        longitude: 2.168568,
      ),
      accuracy: Accuracy.fromMeters(8.0),
      timestamp: TimestampInfo.from(
        utc: DateTime.utc(2024, 1, 15, 12, 0, 0),
        timezone: 'Europe/Madrid',
      ),
      origin: EvidenceOrigin.real,
    );

    // Act
    await repository.save(evidence);
    final stored = await repository.getById('sqlite-1');

    // Assert
    expect(stored, isNotNull);
    expect(stored!.id, equals('sqlite-1'));
    expect(stored.origin, equals(EvidenceOrigin.real));
    expect(stored.coordinate.latitude, equals(41.387397));
    expect(stored.coordinate.longitude, equals(2.168568));
    expect(stored.accuracy.meters, equals(8.0));
    expect(stored.timestamp.utc.isUtc, isTrue);
    expect(
      stored.timestamp.utc,
      equals(DateTime.utc(2024, 1, 15, 12, 0, 0)),
    );
    expect(stored.timestamp.timezone, equals('Europe/Madrid'));
  });
}