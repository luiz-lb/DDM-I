import 'package:flutter/material.dart';

import 'package:fominha/models/promocao.dart';
import 'package:fominha/theme/app_theme.dart';

/// Card "DESTAQUE" da tela inicial.
class PromoCard extends StatelessWidget {
  const PromoCard({
    super.key,
    required this.promocao,
    required this.onVerPromocao,
  });

  final Promocao promocao;
  final VoidCallback onVerPromocao;

  static const altura = 180.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: altura,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: promocao.corFundo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'DESTAQUE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                    height: 1.4,
                    color: AppColors.laranja,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  promocao.titulo,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: AppColors.texto,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  promocao.descricao,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: AppColors.textoSecundario,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: onVerPromocao,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: const Text('Ver promoção'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(promocao.imagem, width: 116, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
