class Produto {
  const Produto({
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

  final String nome;
  final String restaurante;
  final String categoria;
  final double preco;
  final double avaliacao;
  final int tempoMin;
  final int tempoMax;
  final double distanciaKm;
  final String imagem;

  String get precoFormatado => formatarPreco(preco);
  String get avaliacaoFormatada => _virgula(avaliacao, 1);
  String get tempoEntrega => '$tempoMin-$tempoMax min';
  String get distanciaFormatada => '${_virgula(distanciaKm, 1)} km';
}

/// Formata no padrão brasileiro, ex.: 32.9 -> "R$ 32,90".
String formatarPreco(double valor) => 'R\$ ${_virgula(valor, 2)}';

String _virgula(double valor, int casas) =>
    valor.toStringAsFixed(casas).replaceAll('.', ',');
