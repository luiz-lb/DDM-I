import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';

/// Topo da tela inicial: endereço de entrega, "Alterar" e "Carrinho".
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.endereco,
    required this.itensNoCarrinho,
    required this.onAlterarEndereco,
    required this.onAbrirCarrinho,
  });

  final String endereco;
  final int itensNoCarrinho;
  final VoidCallback onAlterarEndereco;
  final VoidCallback onAbrirCarrinho;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.location_on, color: AppColors.laranja, size: 22),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Entregar em', style: AppTextos.legenda),
              Text(
                endereco,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.texto,
                ),
              ),
            ],
          ),
        ),
        TextButton(onPressed: onAlterarEndereco, child: const Text('Alterar')),
        const SizedBox(width: 4),
        Badge.count(
          count: itensNoCarrinho,
          isLabelVisible: itensNoCarrinho > 0,
          backgroundColor: AppColors.texto,
          child: OutlinedButton.icon(
            onPressed: onAbrirCarrinho,
            icon: const Icon(Icons.shopping_bag_outlined, size: 18),
            label: const Text('Carrinho'),
          ),
        ),
      ],
    );
  }
}
