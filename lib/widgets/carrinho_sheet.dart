import 'package:flutter/material.dart';

import 'package:fominha/models/produto.dart';
import 'package:fominha/theme/app_theme.dart';

/// Conteúdo do bottom sheet do carrinho (produto -> quantidade).
class CarrinhoSheet extends StatelessWidget {
  const CarrinhoSheet({
    super.key,
    required this.itens,
    required this.onFinalizar,
  });

  final Map<Produto, int> itens;
  final VoidCallback onFinalizar;

  @override
  Widget build(BuildContext context) {
    final total = itens.entries.fold<double>(
      0,
      (soma, item) => soma + item.key.preco * item.value,
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Seu carrinho', style: AppTextos.secao),
            const SizedBox(height: 12),
            if (itens.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Column(
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 48,
                      color: AppColors.textoSecundario,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Seu carrinho está vazio.',
                      style: TextStyle(color: AppColors.textoSecundario),
                    ),
                  ],
                ),
              )
            else ...[
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final item in itens.entries)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            Text(
                              '${item.value}x',
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: AppColors.laranja,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                item.key.nome,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(formatarPreco(item.key.preco * item.value)),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              const Divider(height: 24),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Total',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Text(
                    formatarPreco(total),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onFinalizar,
                child: const Text('Finalizar pedido'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
