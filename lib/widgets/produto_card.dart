import 'package:flutter/material.dart';

import 'package:fominha/models/produto.dart';
import 'package:fominha/theme/app_theme.dart';

/// Card de produto usado em "Produtos em destaque" e em "Resultados".
class ProdutoCard extends StatelessWidget {
  const ProdutoCard({
    super.key,
    required this.produto,
    required this.onAdicionar,
  });

  final Produto produto;
  final VoidCallback onAdicionar;

  static const _tamanhoImagem = 100.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borda),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            // Fundo cinza enquanto a foto carrega.
            child: ColoredBox(
              color: AppColors.cinzaCampo,
              child: Image.asset(
                produto.imagem,
                width: _tamanhoImagem,
                height: _tamanhoImagem,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: _tamanhoImagem,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    produto.restaurante,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextos.legenda,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    produto.nome,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.3,
                      color: AppColors.texto,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 15,
                        color: AppColors.estrela,
                      ),
                      const SizedBox(width: 2),
                      Flexible(
                        child: Text(
                          '${produto.avaliacaoFormatada} • '
                          '${produto.tempoEntrega} • '
                          '${produto.distanciaFormatada}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextos.legenda,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          produto.precoFormatado,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.texto,
                          ),
                        ),
                      ),
                      OutlinedButton(
                        onPressed: onAdicionar,
                        child: const Text('Adicionar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
