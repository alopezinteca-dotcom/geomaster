import 'package:drift/drift.dart';

import '../../../application/repositories/evidence_repository.dart';
import '../../../domain/entities/evidence.dart';
import '../../../domain/value_objects/geo_coordinate.dart';
import '../../../domain/value_objects/accuracy.dart';
import '../../../domain/value_objects/timestamp_info.dart';
import '../../database/app_database.dart';

/// Implementación SQLite de EvidenceRepository usando Drift.
class SqliteEvidenceRepository implements EvidenceRepository {
  final AppDatabase database;

  SqliteEvidenceRepository(this.database);

  @override
  Future<void> save(Evidence evidence) async {
    await database.into(database.evidencesTable).insertOnConflictUpdate(
      EvidencesTableCompanion.insert(
        id: evidence.id,
        latitude: evidence.coordinate.latitude,
        longitude: evidence.coordinate.longitude,
        accuracyMeters: evidence.accuracy.meters,
        utcTimestamp: evidence.timestamp.utc.toIso8601String(),
        timezone: evidence.timestamp.timezone,
        origin: evidence.origin.name,
      ),
    );
  }

  @override
  Future<List<Evidence>> getAll() async {
    final rows = await database.select(database.evidencesTable).get();

    return rows.map(_mapRowToEvidence).toList();
  }

  @override
  Future<Evidence?> getById(String id) async {
    final row = await (database.select(database.evidencesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();

    if (row == null) return null;

    return _mapRowToEvidence(row);
  }

  Evidence _mapRowToEvidence(EvidencesTableData row) {
    return Evidence.create(
      id: row.id,
      coordinate: GeoCoordinate.fromRaw(
        latitude: row.latitude,
        longitude: row.longitude,
      ),
      accuracy: Accuracy.fromMeters(row.accuracyMeters),
      timestamp: TimestampInfo.from(
        utc: DateTime.parse(row.utcTimestamp),
        timezone: row.timezone,
      ),
      origin: EvidenceOrigin.values.firstWhere(
        (o) => o.name == row.origin,
      ),
    );
  }
}