import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:fominha/data/banco_dados.dart';
import 'package:fominha/models/produto.dart';
import 'package:fominha/screens/busca_screen.dart';
import 'package:fominha/screens/em_breve_screen.dart';
import 'package:fominha/screens/home_screen.dart';
import 'package:fominha/screens/pedidos_screen.dart';
import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/carrinho_sheet.dart';

/// Estrutura principal: abas + barra de navegação inferior.
class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    this.carregarProdutos = BancoDados.listarProdutos,
  });

  /// De onde vêm os produtos. Por padrão, do SQLite; os testes trocam isso.
  final Future<List<Produto>> Function() carregarProdutos;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _abaAtual = 0;
  final _focoBusca = FocusNode();
  late Future<List<Produto>> _produtos;

  @override
  void initState() {
    super.initState();
    _produtos = widget.carregarProdutos();
  }

  void _recarregar() => setState(() => _produtos = widget.carregarProdutos());

  // Produto -> quantidade. Fica aqui porque mais de uma aba adiciona itens.
  final Map<Produto, int> _carrinho = {};

  int get _itensNoCarrinho =>
      _carrinho.values.fold(0, (soma, quantidade) => soma + quantidade);

  @override
  void dispose() {
    _focoBusca.dispose();
    super.dispose();
  }

  void _irParaAba(int indice) => setState(() => _abaAtual = indice);

  void _abrirBuscaDigitando() {
    _irParaAba(1);
    // Espera a aba aparecer na tela antes de focar o campo.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _focoBusca.requestFocus(),
    );
  }

  void _avisar(String mensagem) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(mensagem), duration: const Duration(seconds: 2)),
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
          child: FutureBuilder<List<Produto>>(
            future: _produtos,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return _ErroBanco(onTentarDeNovo: _recarregar);
              }
              if (!snapshot.hasData) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.laranja),
                );
              }
              final produtos = snapshot.data!;
              return IndexedStack(
                index: _abaAtual,
                children: [
                  HomeScreen(
                    produtos: produtos,
                    itensNoCarrinho: _itensNoCarrinho,
                    onAdicionar: _adicionarAoCarrinho,
                    onAbrirCarrinho: _abrirCarrinho,
                    onAbrirBusca: _abrirBuscaDigitando,
                    onVerTodos: () => _irParaAba(1),
                  ),
                  BuscaScreen(
                    produtos: produtos,
                    onAdicionar: _adicionarAoCarrinho,
                    focoBusca: _focoBusca,
                  ),
                  const PedidosScreen(),
                  const EmBreveScreen(
                    titulo: 'Perfil',
                    icone: Icons.person_outline,
                  ),
                ],
              );
            },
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
              NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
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

class _ErroBanco extends StatelessWidget {
  const _ErroBanco({required this.onTentarDeNovo});

  final VoidCallback onTentarDeNovo;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.storage, size: 56, color: AppColors.laranja),
            const SizedBox(height: 12),
            const Text(
              'Não foi possível abrir o cardápio',
              style: AppTextos.secao,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onTentarDeNovo,
              child: const Text('Tentar de novo'),
            ),
          ],
        ),
      ),
    );
  }
}
