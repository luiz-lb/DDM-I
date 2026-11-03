import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';

/// Título de seção com algo à direita: um botão ("Ver todos")
/// ou um texto simples ("3 itens").
class SecaoTitulo extends StatelessWidget {
  const SecaoTitulo({
    super.key,
    required this.titulo,
    this.acao,
    this.onAcao,
    this.detalhe,
  });

  final String titulo;
  final String? acao;
  final VoidCallback? onAcao;
  final String? detalhe;

  @override
  Widget build(BuildContext context) {
    final acao = this.acao;
    final detalhe = this.detalhe;

    return Row(
      children: [
        Expanded(
          child: Text(
            titulo,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextos.secao,
          ),
        ),
        if (acao != null)
          TextButton(
            onPressed: onAcao,
            // Sem recuo à direita, para alinhar com a borda dos cards.
            style: TextButton.styleFrom(
              padding: const EdgeInsets.only(left: 8),
            ),
            child: Text(acao),
          )
        else if (detalhe != null)
          Text(detalhe, style: AppTextos.legenda),
      ],
    );
  }
}
