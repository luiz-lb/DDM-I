import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:fominha/models/produto.dart';
import 'package:fominha/screens/em_breve_screen.dart';
import 'package:fominha/screens/home_screen.dart';
import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/carrinho_sheet.dart';

/// Estrutura principal: abas + barra de navegação inferior.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _abaAtual = 0;

  // Produto -> quantidade. Fica aqui porque mais de uma aba adiciona itens.
  final Map<Produto, int> _carrinho = {};

  int get _itensNoCarrinho =>
      _carrinho.values.fold(0, (soma, quantidade) => soma + quantidade);

  void _irParaAba(int indice) => setState(() => _abaAtual = indice);

  void _avisar(String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(mensagem),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _adicionarAoCarrinho(Produto produto) {
    setState(
      () => _carrinho.update(produto, (qtd) => qtd + 1, ifAbsent: () => 1),
    );
    _avisar('${produto.nome} adicionado ao carrinho');
  }

  void _abrirCarrinho() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => CarrinhoSheet(
        itens: Map.of(_carrinho),
        onFinalizar: () {
          Navigator.pop(context);
          setState(_carrinho.clear);
          _avisar('Pedido realizado com sucesso!');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: IndexedStack(
            index: _abaAtual,
            children: [
              HomeScreen(
                itensNoCarrinho: _itensNoCarrinho,
                onAdicionar: _adicionarAoCarrinho,
                onAbrirCarrinho: _abrirCarrinho,
                onAbrirBusca: () => _irParaAba(1),
              ),
              const EmBreveScreen(titulo: 'Buscar', icone: Icons.search),
              const EmBreveScreen(
                titulo: 'Pedidos',
                icone: Icons.receipt_long_outlined,
              ),
              const EmBreveScreen(titulo: 'Perfil', icone: Icons.person_outline),
            ],
          ),
        ),
        bottomNavigationBar: DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.borda)),
          ),
          child: NavigationBar(
            selectedIndex: _abaAtual,
            onDestinationSelected: _irParaAba,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Início',
              ),
              NavigationDestination(
                icon: Icon(Icons.search),
                label: 'Buscar',
              ),
              NavigationDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: 'Pedidos',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Perfil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
