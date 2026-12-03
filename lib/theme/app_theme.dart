import 'package:flutter/material.dart';

/// Cores da marca Fominha.
abstract final class AppColors {
  static const laranja = Color(0xFFF2611D);
  static const laranjaClaro = Color(0xFFFFF1E9);
  static const amareloClaro = Color(0xFFFFF6DC);
  static const verdeClaro = Color(0xFFEAF6EC);
  static const texto = Color(0xFF1E1E1E);
  static const textoSecundario = Color(0xFF7A7A7A);
  static const cinzaCampo = Color(0xFFF5F5F5);
  static const borda = Color(0xFFE8E8E8);
  static const estrela = Color(0xFFFFB400);
  static const verde = Color(0xFF2E9E4F);
  static const azul = Color(0xFF2F6FDB);
  static const azulClaro = Color(0xFFE8F0FD);
  static const roxo = Color(0xFF7B4FD6);
  static const roxoClaro = Color(0xFFF1ECFC);
  static const vermelho = Color(0xFFD64545);
  static const vermelhoClaro = Color(0xFFFCECEC);
}

/// Estilos de texto reaproveitados nas telas.
abstract final class AppTextos {
  static const sobretitulo = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.4,
    color: AppColors.textoSecundario,
  );
  static const titulo = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.2,
    color: AppColors.texto,
  );
  static const secao = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.texto,
  );
  static const legenda = TextStyle(
    fontSize: 11,
    height: 1.3,
    color: AppColors.textoSecundario,
  );
}

abstract final class AppTheme {
  static const _fonte = 'Poppins';

  static ThemeData get claro {
    final esquema = ColorScheme.fromSeed(seedColor: AppColors.laranja).copyWith(
      primary: AppColors.laranja,
      onPrimary: Colors.white,
      surface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: esquema,
      fontFamily: _fonte,
      scaffoldBackgroundColor: Colors.white,
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.laranja,
          side: const BorderSide(color: AppColors.laranja),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          minimumSize: const Size(0, 34),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          textStyle: const TextStyle(
            fontFamily: _fonte,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.laranja,
          minimumSize: const Size(0, 32),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          textStyle: const TextStyle(
            fontFamily: _fonte,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.laranja,
          minimumSize: const Size.fromHeight(50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: _fonte,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppColors.laranjaClaro,
        height: 68,
        iconTheme: WidgetStateProperty.resolveWith(
          (estados) => IconThemeData(
            color: estados.contains(WidgetState.selected)
                ? AppColors.laranja
                : AppColors.textoSecundario,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (estados) => TextStyle(
            fontFamily: _fonte,
            fontSize: 11,
            fontWeight: estados.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: estados.contains(WidgetState.selected)
                ? AppColors.laranja
                : AppColors.textoSecundario,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.texto,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }
}
