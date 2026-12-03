import 'package:flutter/material.dart';

import 'package:fominha/models/produto.dart';
import 'package:fominha/theme/app_theme.dart';
import 'package:fominha/widgets/campo_busca.dart';
import 'package:fominha/widgets/filtro_chips.dart';
import 'package:fominha/widgets/produto_card.dart';
import 'package:fominha/widgets/secao_titulo.dart';

class BuscaScreen extends StatefulWidget {
  const BuscaScreen({
    super.key,
    required this.produtos,
    required this.onAdicionar,
    this.focoBusca,
  });

  /// Produtos lidos do banco local.
  final List<Produto> produtos;

  final ValueChanged<Produto> onAdicionar;

  /// Permite que a tela inicial abra esta aba já com o teclado aberto.
  final FocusNode? focoBusca;

  @override
  State<BuscaScreen> createState() => _BuscaScreenState();
}

class _BuscaScreenState extends State<BuscaScreen> {
  final _controller = TextEditingController();
  FiltroBusca _filtro = FiltroBusca.todos;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Produto> get _resultados {
    final termo = _semAcentos(_controller.text.trim());

    final lista = widget.produtos.where((p) {
      final texto = _semAcentos('${p.nome} ${p.restaurante} ${p.categoria}');
      final passaNoFiltro = switch (_filtro) {
        FiltroBusca.proximos => p.distanciaKm <= 2,
        FiltroBusca.entregaRapida => p.tempoMax <= 30,
        FiltroBusca.todos || FiltroBusca.melhorAvaliacao => true,
      };
      return texto.contains(termo) && passaNoFiltro;
    }).toList();

    if (_filtro == FiltroBusca.melhorAvaliacao) {
      lista.sort((a, b) {
        final porNota = b.avaliacao.compareTo(a.avaliacao);
        return porNota != 0 ? porNota : a.nome.compareTo(b.nome);
      });
    }
    return lista;
  }

  @override
  Widget build(BuildContext context) {
    final resultados = _resultados;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Topo fixo: só a lista de resultados rola.
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('EXPLORAR', style: AppTextos.sobretitulo),
              const SizedBox(height: 2),
              const Text('Buscar', style: AppTextos.titulo),
              const SizedBox(height: 16),
              CampoBusca(
                dica: 'Produto, categoria ou restaurante',
                controller: _controller,
                focusNode: widget.focoBusca,
                onChanged: (_) => setState(() {}),
                sufixo: _controller.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Limpar busca',
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => setState(_controller.clear),
                      ),
              ),
              const SizedBox(height: 20),
              const Text('Filtros', style: AppTextos.secao),
              const SizedBox(height: 10),
            ],
          ),
        ),
        FiltroChips(
          selecionado: _filtro,
          onSelecionar: (filtro) => setState(() => _filtro = filtro),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SecaoTitulo(
            titulo: 'Resultados',
            detalhe: resultados.length == 1
                ? '1 item'
                : '${resultados.length} itens',
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: resultados.isEmpty
              ? const _SemResultados()
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  itemCount: resultados.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, indice) {
                    final produto = resultados[indice];
                    return ProdutoCard(
                      produto: produto,
                      onAdicionar: () => widget.onAdicionar(produto),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _SemResultados extends StatelessWidget {
  const _SemResultados();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
      children: const [
        Icon(Icons.search_off, size: 56, color: AppColors.laranja),
        SizedBox(height: 12),
        Text(
          'Nenhum resultado',
          textAlign: TextAlign.center,
          style: AppTextos.secao,
        ),
        SizedBox(height: 4),
        Text(
          'Tente outro produto, restaurante ou mude o filtro.',
          textAlign: TextAlign.center,
          style: AppTextos.legenda,
        ),
      ],
    );
  }
}

/// Deixa a busca ignorar acentos: "salmao" encontra "Salmão".
String _semAcentos(String texto) {
  const comAcento = 'áàâãäéèêëíìîïóòôõöúùûüç';
  const semAcento = 'aaaaaeeeeiiiiooooouuuuc';
  var resultado = texto.toLowerCase();
  for (var i = 0; i < comAcento.length; i++) {
    resultado = resultado.replaceAll(comAcento[i], semAcento[i]);
  }
  return resultado;
}
