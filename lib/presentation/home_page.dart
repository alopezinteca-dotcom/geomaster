import 'package:flutter/material.dart';

import '../di/app_container.dart';
import '../application/use_cases/input/create_evidence_input.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _status = 'Pulsa el botón para crear una Evidence';

  Future<void> _createEvidence() async {
    try {
      final input = CreateEvidenceInput(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        latitude: 40.4167754,
        longitude: -3.7037902,
        accuracyMeters: 5.0,
        timezone: 'Europe/Madrid',
      );

      await AppContainer.instance.createEvidenceUseCase.execute(input);

      setState(() {
        _status = '✅ Evidence creada y guardada correctamente';
      });
    } catch (e) {
      setState(() {
        _status = '❌ Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GeoMaster'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_status),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _createEvidence,
              child: const Text('Crear Evidence'),
            ),
          ],
        ),
      ),
    );
  }
}
