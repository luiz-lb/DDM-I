import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';

enum FiltroBusca {
  todos('Todos', Icons.apps),
  proximos('Próximos', Icons.near_me_outlined),
  entregaRapida('Entrega rápida', Icons.bolt),
  melhorAvaliacao('Melhor avaliação', Icons.star_outline_rounded);

  const FiltroBusca(this.rotulo, this.icone);

  final String rotulo;
  final IconData icone;
}

/// Linha de filtros da tela de busca (rola na horizontal).
class FiltroChips extends StatelessWidget {
  const FiltroChips({
    super.key,
    required this.selecionado,
    required this.onSelecionar,
  });

  final FiltroBusca selecionado;
  final ValueChanged<FiltroBusca> onSelecionar;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        spacing: 8,
        children: [
          for (final filtro in FiltroBusca.values)
            _chip(filtro, ativo: filtro == selecionado),
        ],
      ),
    );
  }

  Widget _chip(FiltroBusca filtro, {required bool ativo}) {
    return ChoiceChip(
      label: Text(filtro.rotulo),
      avatar: Icon(
        filtro.icone,
        size: 16,
        color: ativo ? Colors.white : AppColors.laranja,
      ),
      selected: ativo,
      showCheckmark: false,
      onSelected: (_) => onSelecionar(filtro),
      selectedColor: AppColors.laranja,
      backgroundColor: Colors.white,
      side: BorderSide(color: ativo ? AppColors.laranja : AppColors.borda),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: ativo ? Colors.white : AppColors.texto,
      ),
    );
  }
}
