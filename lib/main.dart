import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'package:fominha/models/produto.dart';
import 'package:fominha/screens/main_shell.dart';
import 'package:fominha/theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // No Android/iOS o sqflite funciona direto; no navegador o SQLite roda
  // em WebAssembly (web/sqlite3.wasm + web/sqflite_sw.js).
  if (kIsWeb) databaseFactory = databaseFactoryFfiWeb;
  // App pensado para o celular em pé.
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const FominhaApp());
}

class FominhaApp extends StatelessWidget {
  const FominhaApp({super.key, this.carregarProdutos});

  /// Só os testes passam isto; no app os produtos vêm do SQLite.
  final Future<List<Produto>> Function()? carregarProdutos;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fominha',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro,
      home: carregarProdutos == null
          ? const MainShell()
          : MainShell(carregarProdutos: carregarProdutos!),
    );
  }
}
