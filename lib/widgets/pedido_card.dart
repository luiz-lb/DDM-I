import 'package:flutter/material.dart';

import 'package:fominha/models/pedido.dart';
import 'package:fominha/models/produto.dart';
import 'package:fominha/theme/app_theme.dart';

/// Card de pedido, seguindo o esboço da tela "Meus pedidos".
class PedidoCard extends StatelessWidget {
  const PedidoCard({super.key, required this.pedido, required this.onAcao});

  final Pedido pedido;
  final VoidCallback onAcao;

  @override
  Widget build(BuildContext context) {
    final andamento = pedido.status.emAndamento;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borda),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pedido ${pedido.numeroFormatado}',
                  style: AppTextos.legenda,
                ),
              ),
              _StatusChip(status: pedido.status),
            ],
          ),
          const SizedBox(height: 4),
          Text(pedido.restaurante, style: AppTextos.secao),
          const Divider(height: 24, color: AppColors.borda),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  pedido.imagem,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final item in pedido.itens)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          '${item.quantidade}x ${item.nome}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.texto,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: AppColors.borda),
          Row(
            children: [
              Icon(
                andamento ? Icons.schedule : Icons.event_available,
                size: 14,
                color: AppColors.textoSecundario,
              ),
              const SizedBox(width: 4),
              Expanded(child: Text(pedido.horario, style: AppTextos.legenda)),
              Text(
                formatarPreco(pedido.total),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.texto,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onAcao,
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 42)),
            icon: Icon(
              andamento ? Icons.location_on_outlined : Icons.replay,
              size: 18,
            ),
            label: Text(andamento ? 'Acompanhar pedido' : 'Pedir novamente'),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final StatusPedido status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: status.corFundo,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icone, size: 14, color: status.cor),
          const SizedBox(width: 4),
          Text(
            status.rotulo,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: status.cor,
            ),
          ),
        ],
      ),
    );
  }
}
