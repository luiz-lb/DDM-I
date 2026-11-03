import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/marca_fominha.dart';

/// Tela provisória para as abas que ainda não fazem parte das entregas.
class EmBreveScreen extends StatelessWidget {
  const EmBreveScreen({super.key, required this.titulo, required this.icone});

  final String titulo;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icone, size: 56, color: AppColors.laranja),
            const SizedBox(height: 12),
            Text(titulo, style: AppTextos.secao),
            const SizedBox(height: 4),
            const Text('Em breve por aqui.', style: AppTextos.legenda),
            const SizedBox(height: 32),
            const MarcaFominha(tamanho: 22),
          ],
        ),
      ),
    );
  }
}
