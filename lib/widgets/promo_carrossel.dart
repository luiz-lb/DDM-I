import 'dart:async';

import 'package:flutter/material.dart';

import 'package:fominha/models/promocao.dart';
import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/promo_card.dart';

/// Carrossel de promoções: passa sozinho a cada 4 segundos e também pode
/// ser arrastado. As bolinhas embaixo mostram a página atual.
class PromoCarrossel extends StatefulWidget {
  const PromoCarrossel({
    super.key,
    required this.promocoes,
    required this.onVerPromocao,
  });

  final List<Promocao> promocoes;
  final VoidCallback onVerPromocao;

  @override
  State<PromoCarrossel> createState() => _PromoCarrosselState();
}

class _PromoCarrosselState extends State<PromoCarrossel> {
  static const _intervalo = Duration(seconds: 4);

  // 0.88 deixa aparecer a ponta do próximo card.
  final _controller = PageController(viewportFraction: 0.88);
  Timer? _timer;
  int _paginaAtual = 0;

  @override
  void initState() {
    super.initState();
    _reiniciarTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  // Recomeça a contagem a cada troca de página, inclusive quando o usuário
  // arrasta, para o carrossel não pular logo em seguida.
  void _reiniciarTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(_intervalo, (_) {
      if (!_controller.hasClients) return;
      final proxima = (_paginaAtual + 1) % widget.promocoes.length;
      _controller.animateToPage(
        proxima,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  void _mudouPagina(int pagina) {
    setState(() => _paginaAtual = pagina);
    _reiniciarTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: PromoCard.altura,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: widget.promocoes.length,
            onPageChanged: _mudouPagina,
            itemBuilder: (context, indice) => Padding(
              padding: const EdgeInsets.only(left: 20),
              child: PromoCard(
                promocao: widget.promocoes[indice],
                onVerPromocao: widget.onVerPromocao,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.promocoes.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _paginaAtual ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _paginaAtual
                      ? AppColors.laranja
                      : AppColors.borda,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
