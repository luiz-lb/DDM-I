import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:fominha/data/banco_dados.dart';
import 'package:fominha/data/mock_data.dart';
import 'package:fominha/models/produto.dart';

/// Testa o SQLite de verdade, num banco em memória no computador.
void main() {
  sqfliteFfiInit();
  late Database banco;

  setUp(() async {
    banco = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: BancoDados.criarTabelas,
      ),
    );
  });

  tearDown(() => banco.close());

  test('banco novo já vem com o cardápio inicial', () async {
    final produtos = await BancoDados.listarProdutos(banco);

    expect(produtos.length, produtosIniciais.length);
    expect(produtos.first.nome, produtosIniciais.first.nome);
    expect(produtos.first.id, isNotNull);
    expect(produtos.first.preco, produtosIniciais.first.preco);
  });

  test('produto inserido aparece na listagem e pode ser removido', () async {
    const novo = Produto(
      nome: 'Coxinha',
      restaurante: 'Lanchonete do Bairro',
      categoria: 'Lanches',
      preco: 8.5,
      avaliacao: 5,
      tempoMin: 15,
      tempoMax: 25,
      distanciaKm: 1,
      imagem: 'assets/images/x_salada.jpg',
    );

    final id = await BancoDados.inserirProduto(novo, banco);
    var produtos = await BancoDados.listarProdutos(banco);
    expect(produtos.any((p) => p.id == id && p.nome == 'Coxinha'), isTrue);

    await BancoDados.removerProduto(id, banco);
    produtos = await BancoDados.listarProdutos(banco);
    expect(produtos.length, produtosIniciais.length);
  });
}
