# Fominha

Aplicativo de delivery feito em Flutter para o Projeto Final da faculdade.
É **apenas interface**: não há backend, e todos os dados (usuário, endereços,
restaurantes, produtos e promoções) são fictícios e ficam em
`lib/data/mock_data.dart`.

## Telas

- **Início**: endereço de entrega, carrinho, saudação, busca, carrossel de
  promoções, categorias e produtos em destaque. O topo fica fixo e só o
  conteúdo abaixo da busca rola.
- **Buscar** (tela de listagem e pesquisa): campo de busca, filtros (Todos,
  Próximos, Entrega rápida, Melhor avaliação) e lista de resultados com
  contador.

## Prints

| Início | Início (rolada) | Buscar |
|:---:|:---:|:---:|
| <img src="docs/prints/inicio.png" width="240"> | <img src="docs/prints/inicio_rolada.png" width="240"> | <img src="docs/prints/busca.png" width="240"> |

| Pesquisa ("doce") | Filtro "Entrega rápida" |
|:---:|:---:|
| <img src="docs/prints/busca_pesquisa.png" width="240"> | <img src="docs/prints/busca_filtro.png" width="240"> |

## O que dá para fazer no app

- Pesquisar por produto, restaurante ou categoria (sem diferenciar acentos).
- Filtrar: Próximos (até 2 km), Entrega rápida (até 30 min), Melhor avaliação.
- Tocar numa categoria da tela inicial para filtrar os destaques.
- Carrossel de promoções que passa sozinho a cada 4 s (também dá para arrastar).
- "Adicionar" coloca o produto no carrinho; o botão Carrinho mostra os itens,
  o total e permite finalizar o pedido (simulado).
- "Alterar" troca o endereço de entrega entre endereços fictícios.
- Tocar no campo de busca da tela inicial abre a aba Buscar pronta para digitar.

## Como rodar

```bash
flutter pub get
flutter run            # celular/emulador
flutter run -d chrome  # navegador
flutter test           # testes de widget
```

## Estrutura

```
lib/
  main.dart            # MaterialApp + tema
  theme/               # cores e estilos da marca
  models/              # Produto, Categoria, Promocao, Endereco
  data/mock_data.dart  # dados fictícios
  screens/             # telas (Início, Buscar e abas provisórias)
  widgets/             # componentes reaproveitados entre as telas
assets/
  images/              # fotos dos produtos e promoções
  fonts/               # fonte Poppins
docs/prints/           # prints das telas usados neste README
```

## Créditos

- Fotos: [Unsplash](https://unsplash.com) (Licença Unsplash).
- Fonte: [Poppins](https://fonts.google.com/specimen/Poppins) (SIL Open Font
  License, ver `assets/fonts/OFL.txt`).
- Ícones: Material Icons.

## Entrega final: cardápio com banco de dados local (Sqflite)

- Na primeira abertura o app cria o arquivo `fominha.db` com a tabela `produtos` e cadastra o cardápio inicial ([lib/data/banco_dados.dart](lib/data/banco_dados.dart)).
- Os produtos mostrados no Início e na Busca são lidos do banco com `BancoDados.listarProdutos()`.
- Funciona no Android/iOS (`flutter run`) e no navegador (`flutter run -d chrome`). Na web o SQLite roda em WebAssembly com o `sqflite_common_ffi_web` (arquivos `web/sqlite3.wasm` e `web/sqflite_sw.js`, gerados por `dart run sqflite_common_ffi_web:setup`).
- `test/banco_dados_test.dart` testa o banco de verdade, num SQLite em memória (`sqflite_common_ffi`).

## Tela Meus pedidos

Abas **Em andamento** e **Anteriores**, com pelo menos 3 pedidos em cada, status coloridos e a marca Fominha.
