import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';

/// Logo da marca: ícone de entregador + nome "fominha".
class MarcaFominha extends StatelessWidget {
  const MarcaFominha({super.key, this.tamanho = 28});

  final double tamanho;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: tamanho,
          height: tamanho,
          decoration: BoxDecoration(
            color: AppColors.laranja,
            borderRadius: BorderRadius.circular(tamanho * 0.3),
          ),
          child: Icon(
            Icons.delivery_dining,
            color: Colors.white,
            size: tamanho * 0.65,
          ),
        ),
        SizedBox(width: tamanho * 0.25),
        Text(
          'fominha',
          style: TextStyle(
            fontSize: tamanho * 0.7,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
            height: 1,
            color: AppColors.laranja,
          ),
        ),
      ],
    );
  }
}
