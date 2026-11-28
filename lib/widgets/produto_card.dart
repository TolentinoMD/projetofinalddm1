import 'package:flutter/material.dart';
import '../dados.dart';
import 'imagem_rede.dart';

// Card de produto usado na Home e na Busca
class ProdutoCard extends StatelessWidget {
  final Produto produto;

  const ProdutoCard({super.key, required this.produto});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          ImagemRede(url: produto.imagem, largura: 100, altura: 100),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produto.restaurante,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                Text(
                  produto.nome,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  '⭐ ${produto.avaliacao} • ${produto.tempoMin} min',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatarPreco(produto.preco),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: corPrincipal,
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        // Sem backend: só mostra uma mensagem
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${produto.nome} adicionado ao carrinho!')),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: corPrincipal,
                        side: const BorderSide(color: corPrincipal),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: const Text('Adicionar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
