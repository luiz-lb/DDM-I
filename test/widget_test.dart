import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:fominha/data/mock_data.dart';
import 'package:fominha/main.dart';

/// Abre o app numa tela alta, para os cards caberem sem rolar.
Future<void> abrirApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // Sem SQLite no ambiente de teste: usa a mesma lista que semeia o banco.
  await tester.pumpWidget(
    FominhaApp(carregarProdutos: () async => produtosIniciais),
  );
  await tester.pump();
}

Future<void> irParaBusca(WidgetTester tester) async {
  await tester.tap(
    find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Buscar'),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('Início', () {
    testWidgets('segue o esboço', (tester) async {
      await abrirApp(tester);

      expect(find.text('Entregar em'), findsOneWidget);
      expect(find.text('Carrinho'), findsOneWidget);
      expect(find.text('O que você deseja pedir?'), findsOneWidget);
      expect(find.text('DESTAQUE'), findsWidgets);
      expect(find.text('Categorias'), findsOneWidget);
      expect(find.text('Produtos em destaque'), findsOneWidget);
    });

    testWidgets('carrossel passa sozinho', (tester) async {
      await abrirApp(tester);
      final controller = tester
          .widget<PageView>(find.byType(PageView))
          .controller!;
      expect(controller.page, 0);

      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();

      expect(controller.page, 1);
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

    testWidgets('tocar na busca abre a aba Buscar pronta para digitar', (
      tester,
    ) async {
      await abrirApp(tester);

      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();

      expect(find.text('EXPLORAR'), findsOneWidget);
      final campo = tester.widget<TextField>(find.byType(TextField));
      expect(campo.focusNode!.hasFocus, isTrue);
    });
  });

  group('Buscar', () {
    testWidgets('lista todos os produtos ao abrir', (tester) async {
      await abrirApp(tester);
      await irParaBusca(tester);

      expect(find.text('Filtros'), findsOneWidget);
      expect(find.text('12 itens'), findsOneWidget);
    });

    testWidgets('pesquisa por nome, ignorando acentos', (tester) async {
      await abrirApp(tester);
      await irParaBusca(tester);

      await tester.enterText(find.byType(TextField), 'pizza');
      await tester.pump();
      expect(find.text('2 itens'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'salmao');
      await tester.pump();
      expect(find.text('1 item'), findsOneWidget);
      expect(find.text('Poke de Salmão'), findsOneWidget);
    });

    testWidgets('filtro de entrega rápida', (tester) async {
      await abrirApp(tester);
      await irParaBusca(tester);

      await tester.tap(find.text('Entrega rápida'));
      await tester.pump();

      expect(find.text('6 itens'), findsOneWidget);
      expect(find.text('Pizza Margherita'), findsNothing);
    });

    testWidgets('mostra aviso quando nada é encontrado', (tester) async {
      await abrirApp(tester);
      await irParaBusca(tester);

      await tester.enterText(find.byType(TextField), 'lasanha');
      await tester.pump();

      expect(find.text('0 itens'), findsOneWidget);
      expect(find.text('Nenhum resultado'), findsOneWidget);
    });
  });

  group('Pedidos', () {
    testWidgets('abas com pelo menos 3 pedidos cada', (tester) async {
      await abrirApp(tester);
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Pedidos'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Meus pedidos'), findsOneWidget);
      expect(
        find.text('Acompanhar pedido', skipOffstage: false),
        findsNWidgets(3),
      );

      await tester.tap(find.text('Anteriores'));
      await tester.pumpAndSettle();
      expect(
        find.text('Pedir novamente', skipOffstage: false),
        findsAtLeastNWidgets(3),
      );
    });
  });
}
