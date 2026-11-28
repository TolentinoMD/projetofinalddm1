import 'package:flutter/material.dart';
import '../dados.dart';
import '../widgets/campo_busca.dart';
import '../widgets/imagem_rede.dart';
import '../widgets/produto_card.dart';

// ENTREGA 1 - Página inicial
class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  int _categoriaSelecionada = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----- Parte FIXA (não rola) -----
            const SizedBox(height: 12),
            _cabecalho(),
            const SizedBox(height: 16),
            Text('Olá, $usuarioNome 👋', style: TextStyle(color: Colors.grey.shade600)),
            const Text(
              'O que você deseja\npedir?',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const CampoBusca(dica: 'Digite um produto ou restaurante'),
            const SizedBox(height: 12),

            // ----- Parte que ROLA -----
            Expanded(
              child: ListView(
                children: [
                  _cardDestaque(),
                  const SizedBox(height: 20),
                  _titulo('Categorias', 'Ver todas'),
                  _listaCategorias(),
                  const SizedBox(height: 20),
                  _titulo('Produtos em destaque', 'Ver todos'),
                  for (final produto in produtos) ProdutoCard(produto: produto),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Endereço + botões Alterar e Carrinho
  Widget _cabecalho() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Entregar em', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              const Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: corPrincipal),
                  Flexible(
                    child: Text(
                      usuarioEndereco,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        TextButton(onPressed: () {}, child: const Text('Alterar')),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag_outlined, size: 18),
          label: const Text('Carrinho'),
          style: OutlinedButton.styleFrom(foregroundColor: corPrincipal),
        ),
      ],
    );
  }

  // Card laranja da promoção em destaque
  Widget _cardDestaque() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1EC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFF5B7A5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'DESTAQUE',
                  style: TextStyle(
                      fontSize: 11, letterSpacing: 1.5, color: corPrincipal, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text('Combo Burguer em Dobro', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('2 burguers + fritas por R\$ 39,90.',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(foregroundColor: corPrincipal),
                  child: const Text('Ver promoção'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ImagemRede(url: produtos[0].imagem, largura: 110, altura: 100),
        ],
      ),
    );
  }

  // Título de seção com botão à direita ("Ver todas")
  Widget _titulo(String titulo, String acao) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(onPressed: () {}, child: Text(acao)),
      ],
    );
  }

  // Lista horizontal de categorias
  Widget _listaCategorias() {
    return SizedBox(
      height: 92,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categorias.length,
        separatorBuilder: (context, i) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final categoria = categorias[i];
          final selecionada = i == _categoriaSelecionada;
          return GestureDetector(
            onTap: () {
              setState(() {
                _categoriaSelecionada = i;
              });
            },
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: selecionada ? corPrincipal : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: selecionada ? corPrincipal : Colors.grey.shade300),
                  ),
                  child: Icon(
                    categoria.icone,
                    size: 30,
                    color: selecionada ? Colors.white : Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  categoria.nome,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: selecionada ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
