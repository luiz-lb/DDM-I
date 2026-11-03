import 'package:flutter/material.dart';

import 'package:fominha/theme/app_theme.dart';

/// Campo "Buscar | ..." usado na tela inicial e na tela de busca.
class CampoBusca extends StatelessWidget {
  const CampoBusca({
    super.key,
    required this.dica,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.sufixo,
    this.somenteLeitura = false,
  });

  final String dica;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final Widget? sufixo;

  /// Na tela inicial o campo só serve de atalho para a aba Buscar.
  final bool somenteLeitura;

  @override
  Widget build(BuildContext context) {
    final borda = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.borda),
    );

    return TextField(
      controller: controller,
      focusNode: focusNode,
      readOnly: somenteLeitura,
      canRequestFocus: !somenteLeitura,
      onTap: onTap,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: const TextStyle(fontSize: 14, color: AppColors.texto),
      decoration: InputDecoration(
        hintText: dica,
        hintStyle: const TextStyle(
          fontSize: 12.5,
          color: AppColors.textoSecundario,
        ),
        filled: true,
        fillColor: AppColors.cinzaCampo,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 12, right: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.search, size: 20, color: AppColors.laranja),
              SizedBox(width: 4),
              Text(
                'Buscar',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.texto,
                ),
              ),
              SizedBox(width: 10),
              SizedBox(
                width: 1,
                height: 20,
                child: ColoredBox(color: Color(0xFFD5D5D5)),
              ),
            ],
          ),
        ),
        suffixIcon: sufixo,
        border: borda,
        enabledBorder: borda,
        focusedBorder: borda.copyWith(
          borderSide: const BorderSide(color: AppColors.laranja, width: 1.5),
        ),
      ),
    );
  }
}
