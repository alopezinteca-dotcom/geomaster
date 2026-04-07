/// Value Object que representa una coordenada geográfica segura.
///
/// INVARIANTES:
/// - Sistema WGS84
/// - Latitud ∈ [-90, 90]
/// - Longitud ∈ [-180, 180]
/// - Valores FINITOS (no NaN, no Infinity)
/// - Siempre normalizada a EXACTAMENTE 7 decimales
/// - Redondeo matemático HALF_UP explícito (sin ambigüedades)
/// - Eliminación de -0.0
/// - Inmutable
///
/// Cualquier coordenada del sistema DEBE pasar por aquí.
class GeoCoordinate {
  /// Valores normalizados (7 decimales exactos)
  final double latitude;
  final double longitude;

  /// Valores originales de entrada (auditoría / trazabilidad)
  final double rawLatitude;
  final double rawLongitude;

  static const double _factor = 1e7;

  GeoCoordinate._(
    this.latitude,
    this.longitude,
    this.rawLatitude,
    this.rawLongitude,
  );

  /// ÚNICO punto de creación desde valores sin procesar.
  factory GeoCoordinate.fromRaw({
    required double latitude,
    required double longitude,
  }) {
    _validate(latitude, longitude);

    return GeoCoordinate._(
      _normalize(latitude),
      _normalize(longitude),
      latitude,
      longitude,
    );
  }

  /// Reconstrucción segura desde DB / JSON / persistencia.
  /// Protege contra:
  /// - int en lugar de double
  /// - valores null
  /// - mapas corruptos
  factory GeoCoordinate.fromMap(Map<String, dynamic> map) {
    final latValue = map['lat'];
    final lonValue = map['lon'];

    if (latValue == null || lonValue == null) {
      throw ArgumentError('GeoCoordinate map contiene valores null: $map');
    }

    if (latValue is! num || lonValue is! num) {
      throw ArgumentError(
        'GeoCoordinate map contiene valores no numéricos: $map',
      );
    }

    return GeoCoordinate.fromRaw(
      latitude: latValue.toDouble(),
      longitude: lonValue.toDouble(),
    );
  }

  /// Serialización segura para DB / JSON.
  Map<String, double> toMap() {
    return {
      'lat': latitude,
      'lon': longitude,
    };
  }

  /// Validación de invariantes WGS84 y valores finitos.
  static void _validate(double lat, double lon) {
    if (!lat.isFinite || !lon.isFinite) {
      throw ArgumentError(
        'Latitud/Longitud no finitas: lat=$lat, lon=$lon',
      );
    }

    if (lat < -90 || lat > 90) {
      throw ArgumentError('Latitud fuera de rango: $lat');
    }

    if (lon < -180 || lon > 180) {
      throw ArgumentError('Longitud fuera de rango: $lon');
    }
  }

  /// Redondeo HALF_UP matemático explícito
  /// y eliminación de -0.0 (IEEE 754).
  static double _normalize(double value) {
    final scaled = value * _factor;

    final rounded = scaled >= 0
        ? (scaled + 0.5).floor()
        : (scaled - 0.5).ceil();

    final result = rounded / _factor;

    // Eliminar -0.0
    if (result == 0) {
      return 0.0;
    }

    return result;
  }

  /// Representación consistente para UI, logs y exportaciones.
  String toDisplay() {
    return '${latitude.toStringAsFixed(7)}, '
           '${longitude.toStringAsFixed(7)}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is! GeoCoordinate) {
      return false;
    }

    return latitude == other.latitude &&
        longitude == other.longitude;
  }

  @override
  int get hashCode {
    return Object.hash(latitude, longitude);
  }

  @override
  String toString() {
    return 'GeoCoordinate('
        '${latitude.toStringAsFixed(7)}, '
        '${longitude.toStringAsFixed(7)})';
  }
}