import '../value_objects/geo_coordinate.dart';
import '../value_objects/accuracy.dart';
import '../value_objects/timestamp_info.dart';

/// Origen de la evidencia.
enum EvidenceOrigin {
  real,
  simulated,
}

/// Entity que representa una evidencia geoespacial.
///
/// INVARIANTES:
/// - Identidad única (id)
/// - Inmutable una vez creada
/// - Coordenada válida
/// - Precisión válida
/// - Timestamp auditable
/// - Origen explícito (REAL / SIMULATED)
///
/// Una Evidence no se edita.
/// Si algo cambia, se crea una nueva.
class Evidence {
  /// Identificador único de la evidencia (UUID)
  final String id;

  /// Coordenada asociada
  final GeoCoordinate coordinate;

  /// Precisión de la ubicación
  final Accuracy accuracy;

  /// Instante temporal auditable
  final TimestampInfo timestamp;

  /// Origen de la evidencia
  final EvidenceOrigin origin;

  Evidence._({
    required this.id,
    required this.coordinate,
    required this.accuracy,
    required this.timestamp,
    required this.origin,
  });

  /// Fábrica controlada para crear una Evidence.
  factory Evidence.create({
    required String id,
    required GeoCoordinate coordinate,
    required Accuracy accuracy,
    required TimestampInfo timestamp,
    required EvidenceOrigin origin,
  }) {
    _validate(
      id: id,
      coordinate: coordinate,
      accuracy: accuracy,
      timestamp: timestamp,
      origin: origin,
    );

    return Evidence._(
      id: id,
      coordinate: coordinate,
      accuracy: accuracy,
      timestamp: timestamp,
      origin: origin,
    );
  }

  /// Validaciones de dominio.
  static void _validate({
    required String id,
    required GeoCoordinate coordinate,
    required Accuracy accuracy,
    required TimestampInfo timestamp,
    required EvidenceOrigin origin,
  }) {
    if (id.trim().isEmpty) {
      throw ArgumentError('Evidence id vacío no válido');
    }

    // Evidencias reales requieren precisión aceptable
    if (origin == EvidenceOrigin.real) {
      if (!accuracy.isAcceptable()) {
        throw ArgumentError(
          'Evidence REAL con precisión inaceptable: ${accuracy.meters}m',
        );
      }
    }
  }

  /// Serialización segura para persistencia.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'coordinate': coordinate.toMap(),
      'accuracy': accuracy.toMap(),
      'timestamp': timestamp.toMap(),
      'origin': origin.name,
    };
  }

  /// Reconstrucción segura desde DB / JSON.
  factory Evidence.fromMap(Map<String, dynamic> map) {
    final dynamic idValue = map['id'];
    final dynamic coordValue = map['coordinate'];
    final dynamic accValue = map['accuracy'];
    final dynamic tsValue = map['timestamp'];
    final dynamic originValue = map['origin'];

    if (idValue == null ||
        coordValue == null ||
        accValue == null ||
        tsValue == null ||
        originValue == null) {
      throw ArgumentError('Evidence map contiene valores null: $map');
    }

    if (idValue is! String ||
        coordValue is! Map<String, dynamic> ||
        accValue is! Map<String, dynamic> ||
        tsValue is! Map<String, dynamic> ||
        originValue is! String) {
      throw ArgumentError('Evidence map contiene tipos inválidos: $map');
    }

    // Parseo explícito del origen (sin lambdas, sin firstWhere)
    late EvidenceOrigin parsedOrigin;
    bool originFound = false;

    for (final EvidenceOrigin origin in EvidenceOrigin.values) {
      if (origin.name == originValue) {
        parsedOrigin = origin;
        originFound = true;
        break;
      }
    }

    if (!originFound) {
      throw ArgumentError(
        'Evidence origin inválido: $originValue',
      );
    }

    return Evidence.create(
      id: idValue,
      coordinate: GeoCoordinate.fromMap(coordValue),
      accuracy: Accuracy.fromMap(accValue),
      timestamp: TimestampInfo.fromMap(tsValue),
      origin: parsedOrigin,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is! Evidence) {
      return false;
    }

    return id == other.id;
  }

  @override
  int get hashCode {
    return id.hashCode;
  }

  @override
  String toString() {
    return 'Evidence(id: $id, origin: ${origin.name})';
  }
}