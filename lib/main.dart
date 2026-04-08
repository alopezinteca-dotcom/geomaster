import 'package:flutter/material.dart';

import 'di/app_container.dart';
import 'presentation/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializamos el wiring de producción
  await AppContainer.instance.initProduction();

  runApp(const GeoMasterApp());
}

class GeoMasterApp extends StatelessWidget {
  const GeoMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GeoMaster',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
``