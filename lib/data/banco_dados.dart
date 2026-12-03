import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:fominha/data/mock_data.dart';
import 'package:fominha/models/produto.dart';

/// Banco de dados local (SQLite via sqflite) com o cardápio do app.
abstract final class BancoDados {
  static const _arquivo = 'fominha.db';
  static const _versao = 1;
  static const tabelaProdutos = 'produtos';

  static Database? _banco;

  /// Abre o banco uma única vez e reaproveita a conexão.
  static Future<Database> get banco async => _banco ??= await openDatabase(
    // Na web o banco fica no armazenamento do navegador, sem pasta.
    kIsWeb ? _arquivo : join(await getDatabasesPath(), _arquivo),
    version: _versao,
    onCreate: criarTabelas,
  );

  /// Roda só na primeira abertura: cria a tabela e cadastra o cardápio.
  static Future<void> criarTabelas(Database db, int versao) async {
    await db.execute('''
      CREATE TABLE $tabelaProdutos (
        id           INTEGER PRIMARY KEY AUTOINCREMENT,
        nome         TEXT    NOT NULL,
        restaurante  TEXT    NOT NULL,
        categoria    TEXT    NOT NULL,
        preco        REAL    NOT NULL,
        avaliacao    REAL    NOT NULL,
        tempo_min    INTEGER NOT NULL,
        tempo_max    INTEGER NOT NULL,
        distancia_km REAL    NOT NULL,
        imagem       TEXT    NOT NULL
      )
    ''');

    final lote = db.batch();
    for (final produto in produtosIniciais) {
      lote.insert(tabelaProdutos, produto.toMap()..remove('id'));
    }
    await lote.commit(noResult: true);
  }

  /// Lista todos os produtos cadastrados, em ordem de cadastro.
  /// [db] é opcional: o app usa o banco real e os testes passam um em memória.
  static Future<List<Produto>> listarProdutos([Database? db]) async {
    db ??= await banco;
    final linhas = await db.query(tabelaProdutos, orderBy: 'id');
    return linhas.map(Produto.fromMap).toList();
  }

  static Future<int> inserirProduto(Produto produto, [Database? db]) async {
    db ??= await banco;
    return db.insert(tabelaProdutos, produto.toMap()..remove('id'));
  }

  static Future<int> removerProduto(int id, [Database? db]) async {
    db ??= await banco;
    return db.delete(tabelaProdutos, where: 'id = ?', whereArgs: [id]);
  }
}
