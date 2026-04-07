/// Input Model para crear una Evidence.
///
/// Este modelo representa los datos crudos que llegan
/// a la Application Layer desde UI o infraestructura.
///
/// NO contiene lógica del dominio.
/// NO valida reglas de negocio profundas.
/// SOLO valida estructura mínima.
class CreateEvidenceInput {
  final String id;
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final String timezone;

  CreateEvidenceInput({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.timezone,
  }) {
    _validate();
  }

  void _validate() {
    if (id.trim().isEmpty) {
      throw ArgumentError('CreateEvidenceInput.id vacío');
    }

    if (timezone.trim().isEmpty) {
      throw ArgumentError('CreateEvidenceInput.timezone vacío');
    }
  }
}