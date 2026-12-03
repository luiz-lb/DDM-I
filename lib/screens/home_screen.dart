import 'package:flutter/material.dart';

import 'package:fominha/data/mock_data.dart';
import 'package:fominha/models/endereco.dart';
import 'package:fominha/models/produto.dart';
import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/campo_busca.dart';
import 'package:fominha/widgets/categoria_item.dart';
import 'package:fominha/widgets/home_header.dart';
import 'package:fominha/widgets/marca_fominha.dart';
import 'package:fominha/widgets/produto_card.dart';
import 'package:fominha/widgets/promo_carrossel.dart';
import 'package:fominha/widgets/secao_titulo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.produtos,
    required this.itensNoCarrinho,
    required this.onAdicionar,
    required this.onAbrirCarrinho,
    required this.onAbrirBusca,
    required this.onVerTodos,
  });

  /// Produtos lidos do banco local.
  final List<Produto> produtos;
  final int itensNoCarrinho;
  final ValueChanged<Produto> onAdicionar;
  final VoidCallback onAbrirCarrinho;

  /// Toque no campo de busca: abre a aba Buscar já pronta para digitar.
  final VoidCallback onAbrirBusca;

  /// "Ver todos" e "Ver promoção": abre a aba Buscar com a lista completa.
  final VoidCallback onVerTodos;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Endereco _endereco = enderecos.first;
  int _categoriaSelecionada = 0;

  // "Todos" mostra os mais bem avaliados; uma categoria mostra todos os itens dela.
  List<Produto> get _destaques {
    if (_categoriaSelecionada == 0) {
      final ordenados = [...widget.produtos]
        ..sort((a, b) {
          final porNota = b.avaliacao.compareTo(a.avaliacao);
          return porNota != 0 ? porNota : a.nome.compareTo(b.nome);
        });
      return ordenados.take(6).toList();
    }
    final categoria = categorias[_categoriaSelecionada].nome;
    return widget.produtos.where((p) => p.categoria == categoria).toList();
  }

  Future<void> _escolherEndereco() async {
    final escolhido = await showModalBottomSheet<Endereco>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text('Entregar em', style: AppTextos.secao),
            ),
            for (final endereco in enderecos)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                leading: Icon(endereco.icone, color: AppColors.laranja),
                title: Text(endereco.apelido),
                subtitle: Text(endereco.rua),
                trailing: endereco == _endereco
                    ? const Icon(Icons.check_circle, color: AppColors.laranja)
                    : null,
                onTap: () => Navigator.pop(context, endereco),
              ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
    if (escolhido != null) setState(() => _endereco = escolhido);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Topo fixo: só o conteúdo abaixo da busca rola (igual ao esboço).
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                endereco: _endereco.rua,
                itensNoCarrinho: widget.itensNoCarrinho,
                onAlterarEndereco: _escolherEndereco,
                onAbrirCarrinho: widget.onAbrirCarrinho,
              ),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Olá, $nomeUsuario!',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textoSecundario,
                      ),
                    ),
                  ),
                  MarcaFominha(tamanho: 24),
                ],
              ),
              const SizedBox(height: 2),
              const Text('O que você deseja pedir?', style: AppTextos.titulo),
              const SizedBox(height: 16),
              CampoBusca(
                dica: 'Digite um produto ou restaurante',
                somenteLeitura: true,
                onTap: widget.onAbrirBusca,
              ),
            ],
          ),
        ),
        Expanded(
          // Sem margem lateral aqui para a lista de categorias ir até a
          // borda da tela; as outras seções usam _comMargem.
          child: ListView(
            padding: const EdgeInsets.only(top: 4, bottom: 24),
            children: [
              PromoCarrossel(
                promocoes: promocoes,
                onVerPromocao: widget.onVerTodos,
              ),
              const SizedBox(height: 20),
              _comMargem(
                SecaoTitulo(
                  titulo: 'Categorias',
                  acao: 'Ver todos',
                  onAcao: widget.onVerTodos,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 84,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: categorias.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, indice) => CategoriaItem(
                    categoria: categorias[indice],
                    selecionada: indice == _categoriaSelecionada,
                    onTap: () => setState(() => _categoriaSelecionada = indice),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _comMargem(
                SecaoTitulo(
                  titulo: 'Produtos em destaque',
                  acao: 'Ver todos',
                  onAcao: widget.onVerTodos,
                ),
              ),
              const SizedBox(height: 12),
              for (final produto in _destaques) ...[
                _comMargem(
                  ProdutoCard(
                    produto: produto,
                    onAdicionar: () => widget.onAdicionar(produto),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _comMargem(Widget child) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: child,
  );
}
