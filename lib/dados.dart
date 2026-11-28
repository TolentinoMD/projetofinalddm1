import 'package:flutter/material.dart';

// ===== IDENTIDADE DO APP =====
const Color corPrincipal = Color(0xFFE6461E); // laranja "Sabor Já"
const String nomeApp = 'Sabor Já';

// ===== DADOS FICTÍCIOS DO USUÁRIO =====
const String usuarioNome = 'Mariana';
const String usuarioEndereco = 'Rua das Flores, 123 - Centro';

// ===== MODELOS (classes que representam os dados) =====
class Produto {
  final String nome;
  final String restaurante;
  final String categoria;
  final double preco;
  final double avaliacao;
  final int tempoMin; // tempo de entrega em minutos
  final double distanciaKm;
  final String imagem;

  const Produto({
    required this.nome,
    required this.restaurante,
    required this.categoria,
    required this.preco,
    required this.avaliacao,
    required this.tempoMin,
    required this.distanciaKm,
    required this.imagem,
  });
}

class Categoria {
  final String nome;
  final IconData icone;

  const Categoria(this.nome, this.icone);
}

class Promocao {
  final String titulo;
  final String subtitulo;
  final IconData icone;
  final Color cor;

  const Promocao(this.titulo, this.subtitulo, this.icone, this.cor);
}

// ===== LISTAS FICTÍCIAS =====
const List<Categoria> categorias = [
  Categoria('Lanches', Icons.lunch_dining),
  Categoria('Pizza', Icons.local_pizza),
  Categoria('Japonesa', Icons.set_meal),
  Categoria('Doces', Icons.icecream),
  Categoria('Bebidas', Icons.local_drink),
];

const List<Produto> produtos = [
  Produto(
    nome: 'X-Burguer Artesanal',
    restaurante: 'Burguer da Vila',
    categoria: 'Lanches',
    preco: 29.90,
    avaliacao: 4.8,
    tempoMin: 25,
    distanciaKm: 1.2,
    imagem: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
  ),
  Produto(
    nome: 'Pizza Margherita',
    restaurante: 'Forno Italiano',
    categoria: 'Pizza',
    preco: 54.00,
    avaliacao: 4.6,
    tempoMin: 40,
    distanciaKm: 3.5,
    imagem: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400',
  ),
  Produto(
    nome: 'Combo Sushi 20 peças',
    restaurante: 'Sushi Kento',
    categoria: 'Japonesa',
    preco: 69.90,
    avaliacao: 4.9,
    tempoMin: 35,
    distanciaKm: 2.0,
    imagem: 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=400',
  ),
  Produto(
    nome: 'Salada Caesar',
    restaurante: 'Verde Vida',
    categoria: 'Saudável',
    preco: 24.50,
    avaliacao: 4.5,
    tempoMin: 20,
    distanciaKm: 0.8,
    imagem: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400',
  ),
  Produto(
    nome: 'Macarrão à Bolonhesa',
    restaurante: 'Cantina da Nonna',
    categoria: 'Massas',
    preco: 32.00,
    avaliacao: 4.7,
    tempoMin: 30,
    distanciaKm: 4.1,
    imagem: 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=400',
  ),
];

const List<Promocao> promocoes = [
  Promocao('Frete grátis', 'Em pedidos acima de R\$ 50', Icons.delivery_dining, corPrincipal),
  Promocao('20% OFF em pizzas', 'Só hoje no Forno Italiano', Icons.local_pizza, Color(0xFF2E7D32)),
  Promocao('Sobremesa grátis', 'Na compra de um combo', Icons.icecream, Color(0xFF6A1B9A)),
];

// Converte 29.9 em "R$ 29,90"
String formatarPreco(double valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}
