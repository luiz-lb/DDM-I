// Dados fictícios: o app não tem backend, tudo vem daqui.
import 'package:flutter/material.dart';

import 'package:fominha/models/categoria.dart';
import 'package:fominha/models/endereco.dart';
import 'package:fominha/models/pedido.dart';
import 'package:fominha/models/produto.dart';
import 'package:fominha/models/promocao.dart';
import 'package:fominha/theme/app_theme.dart';

const nomeUsuario = 'Luiz';

const enderecos = [
  Endereco(
    apelido: 'Casa',
    rua: 'Rua das Flores, 120',
    icone: Icons.home_outlined,
  ),
  Endereco(
    apelido: 'Trabalho',
    rua: 'Av. Brasil, 1500',
    icone: Icons.work_outline,
  ),
  Endereco(
    apelido: 'Faculdade',
    rua: 'Rua do Saber, 45',
    icone: Icons.school_outlined,
  ),
];

// A primeira categoria ("Todos") não filtra nada.
const categorias = [
  Categoria(nome: 'Todos', icone: Icons.restaurant_menu),
  Categoria(nome: 'Lanches', icone: Icons.lunch_dining),
  Categoria(nome: 'Pizza', icone: Icons.local_pizza),
  Categoria(nome: 'Japonesa', icone: Icons.set_meal),
  Categoria(nome: 'Saudável', icone: Icons.eco),
  Categoria(nome: 'Doces', icone: Icons.cake),
];

const promocoes = [
  Promocao(
    titulo: 'Terça da pizza',
    descricao: 'Pizzas grandes com 30% off no Forno da Nonna.',
    imagem: 'assets/images/pizza_promo.jpg',
    corFundo: AppColors.laranjaClaro,
  ),
  Promocao(
    titulo: 'Festival japonês',
    descricao: 'Combinados a partir de R\$ 39,90.',
    imagem: 'assets/images/combinado.jpg',
    corFundo: AppColors.amareloClaro,
  ),
  Promocao(
    titulo: 'Frete grátis',
    descricao: 'Em pedidos acima de R\$ 50 na Brasa Burger.',
    imagem: 'assets/images/x_salada.jpg',
    corFundo: AppColors.verdeClaro,
  ),
];

// Cardápio inicial: gravado no SQLite na primeira vez que o app abre.
const produtosIniciais = [
  Produto(
    nome: 'X-Burguer Artesanal',
    restaurante: 'Brasa Burger',
    categoria: 'Lanches',
    preco: 32.90,
    avaliacao: 4.8,
    tempoMin: 25,
    tempoMax: 35,
    distanciaKm: 1.2,
    imagem: 'assets/images/x_burguer.jpg',
  ),
  Produto(
    nome: 'Smash Duplo Bacon',
    restaurante: 'Brasa Burger',
    categoria: 'Lanches',
    preco: 38.90,
    avaliacao: 4.7,
    tempoMin: 25,
    tempoMax: 35,
    distanciaKm: 1.2,
    imagem: 'assets/images/smash_bacon.jpg',
  ),
  Produto(
    nome: 'X-Salada Clássico',
    restaurante: 'Lanchonete do Bairro',
    categoria: 'Lanches',
    preco: 24.90,
    avaliacao: 4.5,
    tempoMin: 15,
    tempoMax: 25,
    distanciaKm: 0.7,
    imagem: 'assets/images/x_salada.jpg',
  ),
  Produto(
    nome: 'Pizza Margherita',
    restaurante: 'Forno da Nonna',
    categoria: 'Pizza',
    preco: 54.90,
    avaliacao: 4.9,
    tempoMin: 35,
    tempoMax: 45,
    distanciaKm: 2.8,
    imagem: 'assets/images/pizza_margherita.jpg',
  ),
  Produto(
    nome: 'Pizza Pepperoni',
    restaurante: 'Forno da Nonna',
    categoria: 'Pizza',
    preco: 59.90,
    avaliacao: 4.7,
    tempoMin: 35,
    tempoMax: 45,
    distanciaKm: 2.8,
    imagem: 'assets/images/pizza_pepperoni.jpg',
  ),
  Produto(
    nome: 'Uramaki 16 peças',
    restaurante: 'Sakura Sushi',
    categoria: 'Japonesa',
    preco: 49.90,
    avaliacao: 4.8,
    tempoMin: 40,
    tempoMax: 50,
    distanciaKm: 3.5,
    imagem: 'assets/images/uramaki.jpg',
  ),
  Produto(
    nome: 'Combinado Nigiri',
    restaurante: 'Sakura Sushi',
    categoria: 'Japonesa',
    preco: 44.90,
    avaliacao: 4.6,
    tempoMin: 40,
    tempoMax: 50,
    distanciaKm: 3.5,
    imagem: 'assets/images/nigiri.jpg',
  ),
  Produto(
    nome: 'Buddha Bowl',
    restaurante: 'Verde Vida',
    categoria: 'Saudável',
    preco: 34.90,
    avaliacao: 4.7,
    tempoMin: 15,
    tempoMax: 25,
    distanciaKm: 0.9,
    imagem: 'assets/images/buddha_bowl.jpg',
  ),
  Produto(
    nome: 'Poke de Salmão',
    restaurante: 'Verde Vida',
    categoria: 'Saudável',
    preco: 42.90,
    avaliacao: 4.9,
    tempoMin: 20,
    tempoMax: 30,
    distanciaKm: 0.9,
    imagem: 'assets/images/poke.jpg',
  ),
  Produto(
    nome: 'Brownie Recheado',
    restaurante: 'Doce Encanto',
    categoria: 'Doces',
    preco: 16.90,
    avaliacao: 4.8,
    tempoMin: 20,
    tempoMax: 30,
    distanciaKm: 1.6,
    imagem: 'assets/images/brownie.jpg',
  ),
  Produto(
    nome: 'Copo da Felicidade',
    restaurante: 'Doce Encanto',
    categoria: 'Doces',
    preco: 22.90,
    avaliacao: 4.9,
    tempoMin: 20,
    tempoMax: 30,
    distanciaKm: 1.6,
    imagem: 'assets/images/copo_felicidade.jpg',
  ),
  Produto(
    nome: 'Petit Gâteau',
    restaurante: 'Doce Encanto',
    categoria: 'Doces',
    preco: 26.90,
    avaliacao: 4.6,
    tempoMin: 20,
    tempoMax: 30,
    distanciaKm: 1.6,
    imagem: 'assets/images/petit_gateau.jpg',
  ),
];

const pedidos = [
  Pedido(
    numero: 1042,
    restaurante: 'Brasa Burger',
    imagem: 'assets/images/x_burguer.jpg',
    itens: [
      ItemPedido(2, 'X-Burguer Artesanal'),
      ItemPedido(1, 'Smash Duplo Bacon'),
    ],
    total: 104.70,
    status: StatusPedido.aCaminho,
    horario: 'Previsão: 19:40',
  ),
  Pedido(
    numero: 1041,
    restaurante: 'Forno da Nonna',
    imagem: 'assets/images/pizza_pepperoni.jpg',
    itens: [
      ItemPedido(1, 'Pizza Pepperoni'),
      ItemPedido(1, 'Pizza Margherita'),
    ],
    total: 114.80,
    status: StatusPedido.emPreparo,
    horario: 'Previsão: 20:05',
  ),
  Pedido(
    numero: 1040,
    restaurante: 'Doce Encanto',
    imagem: 'assets/images/copo_felicidade.jpg',
    itens: [
      ItemPedido(2, 'Copo da Felicidade'),
      ItemPedido(1, 'Brownie Recheado'),
    ],
    total: 62.70,
    status: StatusPedido.confirmado,
    horario: 'Previsão: 20:20',
  ),
  Pedido(
    numero: 1035,
    restaurante: 'Sakura Sushi',
    imagem: 'assets/images/uramaki.jpg',
    itens: [
      ItemPedido(1, 'Uramaki 16 peças'),
      ItemPedido(1, 'Combinado Nigiri'),
    ],
    total: 94.80,
    status: StatusPedido.entregue,
    horario: '28/11 às 20:14',
  ),
  Pedido(
    numero: 1029,
    restaurante: 'Verde Vida',
    imagem: 'assets/images/poke.jpg',
    itens: [ItemPedido(1, 'Poke de Salmão'), ItemPedido(1, 'Buddha Bowl')],
    total: 77.80,
    status: StatusPedido.entregue,
    horario: '24/11 às 12:31',
  ),
  Pedido(
    numero: 1021,
    restaurante: 'Lanchonete do Bairro',
    imagem: 'assets/images/x_salada.jpg',
    itens: [ItemPedido(2, 'X-Salada Clássico')],
    total: 49.80,
    status: StatusPedido.cancelado,
    horario: '19/11 às 21:02',
  ),
  Pedido(
    numero: 1017,
    restaurante: 'Doce Encanto',
    imagem: 'assets/images/petit_gateau.jpg',
    itens: [ItemPedido(1, 'Petit Gâteau')],
    total: 26.90,
    status: StatusPedido.entregue,
    horario: '15/11 às 22:10',
  ),
];
