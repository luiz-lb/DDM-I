# Fominha

Aplicativo de delivery feito em Flutter para o Projeto Final da faculdade.
É **apenas interface**: não há backend, e todos os dados (usuário, endereços,
restaurantes, produtos e promoções) são fictícios e ficam em
`lib/data/mock_data.dart`.

## Telas

- **Início** (Entrega 1): endereço de entrega, carrinho, saudação, busca,
  card de destaque, categorias e produtos em destaque. O topo fica fixo e só o
  conteúdo abaixo da busca rola.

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
  screens/             # telas (Início, abas provisórias)
  widgets/             # componentes reaproveitados entre as telas
assets/
  images/              # fotos dos produtos e promoções
  fonts/               # fonte Poppins
```

## Créditos

- Fotos: [Unsplash](https://unsplash.com) (Licença Unsplash).
- Fonte: [Poppins](https://fonts.google.com/specimen/Poppins) (SIL Open Font
  License, ver `assets/fonts/OFL.txt`).
- Ícones: Material Icons.
