import 'package:flutter/material.dart';

import 'package:fominha/models/categoria.dart';
import 'package:fominha/theme/app_theme.dart';

class CategoriaItem extends StatelessWidget {
  const CategoriaItem({
    super.key,
    required this.categoria,
    required this.selecionada,
    required this.onTap,
  });

  final Categoria categoria;
  final bool selecionada;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selecionada,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 64,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: selecionada
                      ? AppColors.laranja
                      : AppColors.laranjaClaro,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  categoria.icone,
                  size: 28,
                  color: selecionada ? Colors.white : AppColors.laranja,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                categoria.nome,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.3,
                  fontWeight: selecionada ? FontWeight.w600 : FontWeight.w500,
                  color: selecionada
                      ? AppColors.texto
                      : AppColors.textoSecundario,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
