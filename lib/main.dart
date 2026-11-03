import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:fominha/screens/main_shell.dart';
import 'package:fominha/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // App pensado para o celular em pé.
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const FominhaApp());
}

class FominhaApp extends StatelessWidget {
  const FominhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fominha',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro,
      home: const MainShell(),
    );
  }
}
