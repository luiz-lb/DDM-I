class Produto {
  const Produto({
    this.id,
    required this.nome,
    required this.restaurante,
    required this.categoria,
    required this.preco,
    required this.avaliacao,
    required this.tempoMin,
    required this.tempoMax,
    required this.distanciaKm,
    required this.imagem,
  });

  /// Chave no banco local (null enquanto não foi salvo).
  final int? id;
  final String nome;
  final String restaurante;
  final String categoria;
  final double preco;
  final double avaliacao;
  final int tempoMin;
  final int tempoMax;
  final double distanciaKm;
  final String imagem;

  /// Conversão para uma linha da tabela `produtos` do SQLite.
  Map<String, Object?> toMap() => {
    'id': id,
    'nome': nome,
    'restaurante': restaurante,
    'categoria': categoria,
    'preco': preco,
    'avaliacao': avaliacao,
    'tempo_min': tempoMin,
    'tempo_max': tempoMax,
    'distancia_km': distanciaKm,
    'imagem': imagem,
  };

  factory Produto.fromMap(Map<String, Object?> linha) => Produto(
    id: linha['id'] as int,
    nome: linha['nome'] as String,
    restaurante: linha['restaurante'] as String,
    categoria: linha['categoria'] as String,
    preco: (linha['preco'] as num).toDouble(),
    avaliacao: (linha['avaliacao'] as num).toDouble(),
    tempoMin: linha['tempo_min'] as int,
    tempoMax: linha['tempo_max'] as int,
    distanciaKm: (linha['distancia_km'] as num).toDouble(),
    imagem: linha['imagem'] as String,
  );

  String get precoFormatado => formatarPreco(preco);
  String get avaliacaoFormatada => _virgula(avaliacao, 1);
  String get tempoEntrega => '$tempoMin-$tempoMax min';
  String get distanciaFormatada => '${_virgula(distanciaKm, 1)} km';
}

/// Formata no padrão brasileiro, ex.: 32.9 -> "R$ 32,90".
String formatarPreco(double valor) => 'R\$ ${_virgula(valor, 2)}';

String _virgula(double valor, int casas) =>
    valor.toStringAsFixed(casas).replaceAll('.', ',');
