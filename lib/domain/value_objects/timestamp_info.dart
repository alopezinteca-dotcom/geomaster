/// Value Object que representa un instante temporal auditable.
///
/// INVARIANTES:
/// - El timestamp SIEMPRE está en UTC
/// - La zona horaria original está explícitamente capturada
/// - Valores no nulos
/// - Inmutable
///
/// OBJETIVO:
/// - Evitar ambigüedades temporales
/// - Proteger contra cambios de hora del sistema
/// - Blindar el dominio frente a datos corruptos de persistencia
/// - Convertir errores técnicos en errores de dominio controlados
class TimestampInfo {
  /// Instante del evento en UTC
  final DateTime utc;

  /// Zona horaria capturada en el momento del evento
  /// (ejemplo: "Europe/Madrid", "UTC")
  final String timezone;

  TimestampInfo._({
    required this.utc,
    required this.timezone,
  });

  /// Captura el instante actual de forma segura.
  ///
  /// - El tiempo se normaliza siempre a UTC.
  /// - La zona horaria debe proporcionarse explícitamente.
  factory TimestampInfo.now({
    required String timezone,
  }) {
    final DateTime nowUtc = DateTime.now().toUtc();

    _validate(nowUtc, timezone);

    return TimestampInfo._(
      utc: nowUtc,
      timezone: timezone,
    );
  }

  /// Reconstrucción controlada desde valores ya conocidos.
  ///
  /// IMPORTANTE: El DateTime recibido DEBE estar ya en UTC.
  factory TimestampInfo.from({
    required DateTime utc,
    required String timezone,
  }) {
    _validate(utc, timezone);

    return TimestampInfo._(
      utc: utc,
      timezone: timezone,
    );
  }

  /// Serialización segura para DB / JSON.
  Map<String, dynamic> toMap() {
    return {
      'utc': utc.toIso8601String(),
      'timezone': timezone,
    };
  }

  /// Reconstrucción segura desde persistencia.
  ///
  /// Protege contra:
  /// - valores null
  /// - tipos inválidos
  /// - formatos de fecha corruptos
  /// - timestamps no UTC
  factory TimestampInfo.fromMap(Map<String, dynamic> map) {
    final dynamic utcValue = map['utc'];
    final dynamic timezoneValue = map['timezone'];

    if (utcValue == null || timezoneValue == null) {
      throw ArgumentError(
        'TimestampInfo map contiene valores null: $map',
      );
    }

    if (utcValue is! String || timezoneValue is! String) {
      throw ArgumentError(
        'TimestampInfo map contiene tipos inválidos: $map',
      );
    }

    final DateTime parsedUtc;

    try {
      parsedUtc = DateTime.parse(utcValue);
    } on FormatException {
      throw ArgumentError(
        'TimestampInfo contiene formato UTC inválido: $utcValue',
      );
    }

    if (!parsedUtc.isUtc) {
      throw ArgumentError(
        'Timestamp persistido no está en UTC: $parsedUtc',
      );
    }

    _validate(parsedUtc, timezoneValue);

    return TimestampInfo._(
      utc: parsedUtc,
      timezone: timezoneValue,
    );
  }

  /// Validación de invariantes temporales.
  static void _validate(DateTime utc, String timezone) {
    if (!utc.isUtc) {
      throw ArgumentError(
        'Timestamp no UTC no válido: $utc',
      );
    }

    if (timezone.trim().isEmpty) {
      throw ArgumentError(
        'Zona horaria vacía no válida',
      );
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other is! TimestampInfo) {
      return false;
    }

    return utc == other.utc && timezone == other.timezone;
  }

  @override
  int get hashCode {
    return Object.hash(utc, timezone);
  }

  @override
  String toString() {
    return 'TimestampInfo(utc: $utc, timezone: $timezone)';
  }
}
