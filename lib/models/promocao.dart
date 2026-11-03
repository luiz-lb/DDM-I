import 'package:flutter/widgets.dart';

class Promocao {
  const Promocao({
    required this.titulo,
    required this.descricao,
    required this.imagem,
    required this.corFundo,
  });

  final String titulo;
  final String descricao;
  final String imagem;
  final Color corFundo;
}
