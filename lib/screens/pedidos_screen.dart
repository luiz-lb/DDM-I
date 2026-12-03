import 'package:flutter/material.dart';

import 'package:fominha/data/mock_data.dart';
import 'package:fominha/models/pedido.dart';
import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/marca_fominha.dart';
import 'package:fominha/widgets/pedido_card.dart';

/// Tela "Meus pedidos" com as abas Em andamento e Anteriores.
class PedidosScreen extends StatelessWidget {
  const PedidosScreen({super.key});

  void _avisar(BuildContext context, String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(mensagem), duration: const Duration(seconds: 2)),
      );
  }

  @override
  Widget build(BuildContext context) {
    final emAndamento = pedidos.where((p) => p.status.emAndamento).toList();
    final anteriores = pedidos.where((p) => !p.status.emAndamento).toList();

    return DefaultTabController(
      length: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ACOMPANHAMENTO', style: AppTextos.sobretitulo),
                      SizedBox(height: 2),
                      Text('Meus pedidos', style: AppTextos.titulo),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 6),
                  child: MarcaFominha(tamanho: 22),
                ),
              ],
            ),
          ),
          const Divider(height: 32, color: AppColors.borda),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.cinzaCampo,
              borderRadius: BorderRadius.circular(14),
            ),
            child: TabBar(
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: AppColors.laranja,
                borderRadius: BorderRadius.circular(10),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.textoSecundario,
              labelStyle: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              tabs: [
                Tab(height: 40, text: 'Em andamento (${emAndamento.length})'),
                const Tab(height: 40, text: 'Anteriores'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: TabBarView(
              children: [
                _ListaPedidos(
                  pedidos: emAndamento,
                  onAcao: (p) => _avisar(
                    context,
                    'Pedido ${p.numeroFormatado}: ${p.status.rotulo.toLowerCase()}',
                  ),
                ),
                _ListaPedidos(
                  pedidos: anteriores,
                  onAcao: (p) => _avisar(
                    context,
                    'Pedido de ${p.restaurante} adicionado novamente',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ListaPedidos extends StatelessWidget {
  const _ListaPedidos({required this.pedidos, required this.onAcao});

  final List<Pedido> pedidos;
  final ValueChanged<Pedido> onAcao;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      itemCount: pedidos.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, i) =>
          PedidoCard(pedido: pedidos[i], onAcao: () => onAcao(pedidos[i])),
    );
  }
}
