import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fominha/main.dart';

/// Abre o app numa tela alta, para os cards caberem sem rolar.
Future<void> abrirApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const FominhaApp());
}

void main() {
  testWidgets('tela inicial segue o esboço', (tester) async {
    await abrirApp(tester);

    expect(find.text('Entregar em'), findsOneWidget);
    expect(find.text('Carrinho'), findsOneWidget);
    expect(find.text('O que você deseja pedir?'), findsOneWidget);
    expect(find.text('DESTAQUE'), findsOneWidget);
    expect(find.text('Categorias'), findsOneWidget);
    expect(find.text('Produtos em destaque'), findsOneWidget);
  });

  testWidgets('categoria filtra os produtos em destaque', (tester) async {
    await abrirApp(tester);
    expect(find.text('X-Burguer Artesanal'), findsOneWidget);

    await tester.tap(find.text('Pizza'));
    await tester.pumpAndSettle();

    expect(find.text('Pizza Margherita'), findsOneWidget);
    expect(find.text('Pizza Pepperoni'), findsOneWidget);
    expect(find.text('X-Burguer Artesanal'), findsNothing);
  });

  testWidgets('adicionar produto atualiza o carrinho', (tester) async {
    await abrirApp(tester);

    await tester.tap(find.text('Adicionar').first);
    await tester.pump();

    expect(find.textContaining('adicionado ao carrinho'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });
}
