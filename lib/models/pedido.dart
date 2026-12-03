import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';

enum StatusPedido {
  confirmado(
    'Confirmado',
    Icons.check_circle_outline,
    AppColors.azul,
    AppColors.azulClaro,
  ),
  emPreparo(
    'Em preparo',
    Icons.soup_kitchen_outlined,
    AppColors.laranja,
    AppColors.laranjaClaro,
  ),
  aCaminho(
    'A caminho',
    Icons.delivery_dining,
    AppColors.roxo,
    AppColors.roxoClaro,
  ),
  entregue('Entregue', Icons.task_alt, AppColors.verde, AppColors.verdeClaro),
  cancelado(
    'Cancelado',
    Icons.cancel_outlined,
    AppColors.vermelho,
    AppColors.vermelhoClaro,
  );

  const StatusPedido(this.rotulo, this.icone, this.cor, this.corFundo);

  final String rotulo;
  final IconData icone;
  final Color cor;
  final Color corFundo;

  bool get emAndamento =>
      this != StatusPedido.entregue && this != StatusPedido.cancelado;
}

class ItemPedido {
  const ItemPedido(this.quantidade, this.nome);
  final int quantidade;
  final String nome;
}

class Pedido {
  const Pedido({
    required this.numero,
    required this.restaurante,
    required this.imagem,
    required this.itens,
    required this.total,
    required this.status,
    required this.horario,
  });

  final int numero;
  final String restaurante;
  final String imagem;
  final List<ItemPedido> itens;
  final double total;
  final StatusPedido status;

  /// Previsão (em andamento) ou data da entrega (anteriores).
  final String horario;

  String get numeroFormatado => '#${numero.toString().padLeft(4, '0')}';
}
