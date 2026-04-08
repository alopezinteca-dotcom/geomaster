// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EvidencesTableTable extends EvidencesTable
    with TableInfo<$EvidencesTableTable, EvidencesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EvidencesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _latitudeMeta =
      const VerificationMeta('latitude');
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
      'latitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _longitudeMeta =
      const VerificationMeta('longitude');
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
      'longitude', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _accuracyMetersMeta =
      const VerificationMeta('accuracyMeters');
  @override
  late final GeneratedColumn<double> accuracyMeters = GeneratedColumn<double>(
      'accuracy_meters', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _utcTimestampMeta =
      const VerificationMeta('utcTimestamp');
  @override
  late final GeneratedColumn<String> utcTimestamp = GeneratedColumn<String>(
      'utc_timestamp', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _timezoneMeta =
      const VerificationMeta('timezone');
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
      'timezone', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
      'origin', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, latitude, longitude, accuracyMeters, utcTimestamp, timezone, origin];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'evidences_table';
  @override
  VerificationContext validateIntegrity(Insertable<EvidencesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(_latitudeMeta,
          latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta));
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(_longitudeMeta,
          longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta));
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('accuracy_meters')) {
      context.handle(
          _accuracyMetersMeta,
          accuracyMeters.isAcceptableOrUnknown(
              data['accuracy_meters']!, _accuracyMetersMeta));
    } else if (isInserting) {
      context.missing(_accuracyMetersMeta);
    }
    if (data.containsKey('utc_timestamp')) {
      context.handle(
          _utcTimestampMeta,
          utcTimestamp.isAcceptableOrUnknown(
              data['utc_timestamp']!, _utcTimestampMeta));
    } else if (isInserting) {
      context.missing(_utcTimestampMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(_timezoneMeta,
          timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta));
    } else if (isInserting) {
      context.missing(_timezoneMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(_originMeta,
          origin.isAcceptableOrUnknown(data['origin']!, _originMeta));
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EvidencesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EvidencesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      latitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}latitude'])!,
      longitude: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}longitude'])!,
      accuracyMeters: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}accuracy_meters'])!,
      utcTimestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}utc_timestamp'])!,
      timezone: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}timezone'])!,
      origin: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}origin'])!,
    );
  }

  @override
  $EvidencesTableTable createAlias(String alias) {
    return $EvidencesTableTable(attachedDatabase, alias);
  }
}

class EvidencesTableData extends DataClass
    implements Insertable<EvidencesTableData> {
  final String id;
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final String utcTimestamp;
  final String timezone;
  final String origin;
  const EvidencesTableData(
      {required this.id,
      required this.latitude,
      required this.longitude,
      required this.accuracyMeters,
      required this.utcTimestamp,
      required this.timezone,
      required this.origin});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['accuracy_meters'] = Variable<double>(accuracyMeters);
    map['utc_timestamp'] = Variable<String>(utcTimestamp);
    map['timezone'] = Variable<String>(timezone);
    map['origin'] = Variable<String>(origin);
    return map;
  }

  EvidencesTableCompanion toCompanion(bool nullToAbsent) {
    return EvidencesTableCompanion(
      id: Value(id),
      latitude: Value(latitude),
      longitude: Value(longitude),
      accuracyMeters: Value(accuracyMeters),
      utcTimestamp: Value(utcTimestamp),
      timezone: Value(timezone),
      origin: Value(origin),
    );
  }

  factory EvidencesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EvidencesTableData(
      id: serializer.fromJson<String>(json['id']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      accuracyMeters: serializer.fromJson<double>(json['accuracyMeters']),
      utcTimestamp: serializer.fromJson<String>(json['utcTimestamp']),
      timezone: serializer.fromJson<String>(json['timezone']),
      origin: serializer.fromJson<String>(json['origin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'accuracyMeters': serializer.toJson<double>(accuracyMeters),
      'utcTimestamp': serializer.toJson<String>(utcTimestamp),
      'timezone': serializer.toJson<String>(timezone),
      'origin': serializer.toJson<String>(origin),
    };
  }

  EvidencesTableData copyWith(
          {String? id,
          double? latitude,
          double? longitude,
          double? accuracyMeters,
          String? utcTimestamp,
          String? timezone,
          String? origin}) =>
      EvidencesTableData(
        id: id ?? this.id,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        accuracyMeters: accuracyMeters ?? this.accuracyMeters,
        utcTimestamp: utcTimestamp ?? this.utcTimestamp,
        timezone: timezone ?? this.timezone,
        origin: origin ?? this.origin,
      );
  EvidencesTableData copyWithCompanion(EvidencesTableCompanion data) {
    return EvidencesTableData(
      id: data.id.present ? data.id.value : this.id,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      accuracyMeters: data.accuracyMeters.present
          ? data.accuracyMeters.value
          : this.accuracyMeters,
      utcTimestamp: data.utcTimestamp.present
          ? data.utcTimestamp.value
          : this.utcTimestamp,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      origin: data.origin.present ? data.origin.value : this.origin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EvidencesTableData(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('utcTimestamp: $utcTimestamp, ')
          ..write('timezone: $timezone, ')
          ..write('origin: $origin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, latitude, longitude, accuracyMeters, utcTimestamp, timezone, origin);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EvidencesTableData &&
          other.id == this.id &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.accuracyMeters == this.accuracyMeters &&
          other.utcTimestamp == this.utcTimestamp &&
          other.timezone == this.timezone &&
          other.origin == this.origin);
}

class EvidencesTableCompanion extends UpdateCompanion<EvidencesTableData> {
  final Value<String> id;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> accuracyMeters;
  final Value<String> utcTimestamp;
  final Value<String> timezone;
  final Value<String> origin;
  final Value<int> rowid;
  const EvidencesTableCompanion({
    this.id = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.accuracyMeters = const Value.absent(),
    this.utcTimestamp = const Value.absent(),
    this.timezone = const Value.absent(),
    this.origin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EvidencesTableCompanion.insert({
    required String id,
    required double latitude,
    required double longitude,
    required double accuracyMeters,
    required String utcTimestamp,
    required String timezone,
    required String origin,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        latitude = Value(latitude),
        longitude = Value(longitude),
        accuracyMeters = Value(accuracyMeters),
        utcTimestamp = Value(utcTimestamp),
        timezone = Value(timezone),
        origin = Value(origin);
  static Insertable<EvidencesTableData> custom({
    Expression<String>? id,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? accuracyMeters,
    Expression<String>? utcTimestamp,
    Expression<String>? timezone,
    Expression<String>? origin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (accuracyMeters != null) 'accuracy_meters': accuracyMeters,
      if (utcTimestamp != null) 'utc_timestamp': utcTimestamp,
      if (timezone != null) 'timezone': timezone,
      if (origin != null) 'origin': origin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EvidencesTableCompanion copyWith(
      {Value<String>? id,
      Value<double>? latitude,
      Value<double>? longitude,
      Value<double>? accuracyMeters,
      Value<String>? utcTimestamp,
      Value<String>? timezone,
      Value<String>? origin,
      Value<int>? rowid}) {
    return EvidencesTableCompanion(
      id: id ?? this.id,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      utcTimestamp: utcTimestamp ?? this.utcTimestamp,
      timezone: timezone ?? this.timezone,
      origin: origin ?? this.origin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (accuracyMeters.present) {
      map['accuracy_meters'] = Variable<double>(accuracyMeters.value);
    }
    if (utcTimestamp.present) {
      map['utc_timestamp'] = Variable<String>(utcTimestamp.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EvidencesTableCompanion(')
          ..write('id: $id, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracyMeters: $accuracyMeters, ')
          ..write('utcTimestamp: $utcTimestamp, ')
          ..write('timezone: $timezone, ')
          ..write('origin: $origin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EvidencesTableTable evidencesTable = $EvidencesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [evidencesTable];
}

typedef $$EvidencesTableTableCreateCompanionBuilder = EvidencesTableCompanion
    Function({
  required String id,
  required double latitude,
  required double longitude,
  required double accuracyMeters,
  required String utcTimestamp,
  required String timezone,
  required String origin,
  Value<int> rowid,
});
typedef $$EvidencesTableTableUpdateCompanionBuilder = EvidencesTableCompanion
    Function({
  Value<String> id,
  Value<double> latitude,
  Value<double> longitude,
  Value<double> accuracyMeters,
  Value<String> utcTimestamp,
  Value<String> timezone,
  Value<String> origin,
  Value<int> rowid,
});

class $$EvidencesTableTableFilterComposer
    extends Composer<_$AppDatabase, $EvidencesTableTable> {
  $$EvidencesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get accuracyMeters => $composableBuilder(
      column: $table.accuracyMeters,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get utcTimestamp => $composableBuilder(
      column: $table.utcTimestamp, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timezone => $composableBuilder(
      column: $table.timezone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get origin => $composableBuilder(
      column: $table.origin, builder: (column) => ColumnFilters(column));
}

class $$EvidencesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $EvidencesTableTable> {
  $$EvidencesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get latitude => $composableBuilder(
      column: $table.latitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get longitude => $composableBuilder(
      column: $table.longitude, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get accuracyMeters => $composableBuilder(
      column: $table.accuracyMeters,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get utcTimestamp => $composableBuilder(
      column: $table.utcTimestamp,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timezone => $composableBuilder(
      column: $table.timezone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get origin => $composableBuilder(
      column: $table.origin, builder: (column) => ColumnOrderings(column));
}

class $$EvidencesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $EvidencesTableTable> {
  $$EvidencesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get accuracyMeters => $composableBuilder(
      column: $table.accuracyMeters, builder: (column) => column);

  GeneratedColumn<String> get utcTimestamp => $composableBuilder(
      column: $table.utcTimestamp, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);
}

class $$EvidencesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $EvidencesTableTable,
    EvidencesTableData,
    $$EvidencesTableTableFilterComposer,
    $$EvidencesTableTableOrderingComposer,
    $$EvidencesTableTableAnnotationComposer,
    $$EvidencesTableTableCreateCompanionBuilder,
    $$EvidencesTableTableUpdateCompanionBuilder,
    (
      EvidencesTableData,
      BaseReferences<_$AppDatabase, $EvidencesTableTable, EvidencesTableData>
    ),
    EvidencesTableData,
    PrefetchHooks Function()> {
  $$EvidencesTableTableTableManager(
      _$AppDatabase db, $EvidencesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EvidencesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EvidencesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EvidencesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<double> latitude = const Value.absent(),
            Value<double> longitude = const Value.absent(),
            Value<double> accuracyMeters = const Value.absent(),
            Value<String> utcTimestamp = const Value.absent(),
            Value<String> timezone = const Value.absent(),
            Value<String> origin = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              EvidencesTableCompanion(
            id: id,
            latitude: latitude,
            longitude: longitude,
            accuracyMeters: accuracyMeters,
            utcTimestamp: utcTimestamp,
            timezone: timezone,
            origin: origin,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required double latitude,
            required double longitude,
            required double accuracyMeters,
            required String utcTimestamp,
            required String timezone,
            required String origin,
            Value<int> rowid = const Value.absent(),
          }) =>
              EvidencesTableCompanion.insert(
            id: id,
            latitude: latitude,
            longitude: longitude,
            accuracyMeters: accuracyMeters,
            utcTimestamp: utcTimestamp,
            timezone: timezone,
            origin: origin,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$EvidencesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $EvidencesTableTable,
    EvidencesTableData,
    $$EvidencesTableTableFilterComposer,
    $$EvidencesTableTableOrderingComposer,
    $$EvidencesTableTableAnnotationComposer,
    $$EvidencesTableTableCreateCompanionBuilder,
    $$EvidencesTableTableUpdateCompanionBuilder,
    (
      EvidencesTableData,
      BaseReferences<_$AppDatabase, $EvidencesTableTable, EvidencesTableData>
    ),
    EvidencesTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EvidencesTableTableTableManager get evidencesTable =>
      $$EvidencesTableTableTableManager(_db, _db.evidencesTable);
}
