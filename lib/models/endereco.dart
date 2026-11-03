import 'package:flutter/widgets.dart';

class Endereco {
  const Endereco({
    required this.apelido,
    required this.rua,
    required this.icone,
  });

  final String apelido;
  final String rua;
  final IconData icone;
}
