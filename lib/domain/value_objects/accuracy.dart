/// Value Object que representa la precisión del GPS en metros.
///
/// INVARIANTES:
/// - Valor FINITO (no NaN, no Infinity)
/// - Valor >= 0
/// - Inmutable
///
/// REGLAS DE NEGOCIO:
/// - accuracy == 0.0 indica ausencia de estimación del sensor y
///   NO es válida para una ubicación REAL utilizable como evidencia.
/// - La aceptabilidad se evalúa contra un umbral conservador.
class Accuracy {
  /// Precisión en metros reportada por el proveedor de ubicación.
  final double meters;

  Accuracy._(this.meters);

  /// ÚNICO punto de creación permitido.
  factory Accuracy.fromMeters(double meters) {
    _validate(meters);
    return Accuracy._(meters);
  }

  /// Reconstrucción segura desde DB / JSON.
  /// Protege contra:
  /// - valores null
  /// - int en lugar de double
  /// - mapas corruptos
  factory Accuracy.fromMap(Map<String, dynamic> map) {
    final value = map['accuracy'];

    if (value == null) {
      throw ArgumentError('Accuracy map contiene null: $map');
    }

    if (value is! num) {
      throw ArgumentError(
        'Accuracy map contiene valor no numérico: $map',
      );
    }

    return Accuracy.fromMeters(value.toDouble());
  }

  /// Serialización segura para persistencia.
  Map<String, double> toMap() {
    return {
      'accuracy': meters,
    };
  }

  /// Validación estricta del valor de precisión.
  static void _validate(double meters) {
    if (!meters.isFinite) {
      throw ArgumentError(
        'Accuracy no finita (NaN/Infinity): $meters',
      );
    }

    if (meters < 0.0) {
      throw ArgumentError(
        'Accuracy negativa no válida: $meters',
      );
    }
  }

  /// Indica si la precisión es aceptable para una ubicación REAL.
  ///
  /// - Descarta explícitamente 0.0 (fallo de estimación del sensor).
  /// - El umbral por defecto (20m) es conservador y orientado a
  ///   evidencia técnica fiable.
  bool isAcceptable({double thresholdMeters = 20.0}) {
    // Falta de estimación del sensor
    if (meters == 0.0) {
      return false;
    }

    if (meters <= thresholdMeters) {
      return true;
    }

    return false;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is! Accuracy) {
      return false;
    }

    return meters == other.meters;
  }

  @override
  int get hashCode {
    return meters.hashCode;
  }

  @override
  String toString() {
    return 'Accuracy(${meters}m)';
  }
}