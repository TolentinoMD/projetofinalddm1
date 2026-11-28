import 'package:flutter/material.dart';
import '../dados.dart';
import '../widgets/campo_busca.dart';
import '../widgets/produto_card.dart';

// ENTREGA 3 - Tela de listagem e pesquisa (com carrossel)
class BuscaPage extends StatefulWidget {
  const BuscaPage({super.key});

  @override
  State<BuscaPage> createState() => _BuscaPageState();
}

class _BuscaPageState extends State<BuscaPage> {
  final List<String> _filtros = ['Todos', 'Próximos', 'Entrega rápida', 'Melhor avaliação'];
  int _filtroSelecionado = 0;
  String _textoPesquisa = '';

  // Controla o carrossel (viewportFraction 0.9 deixa aparecer um pedaço do próximo banner)
  final PageController _controladorCarrossel = PageController(viewportFraction: 0.9);
  int _paginaCarrossel = 0;

  @override
  void dispose() {
    _controladorCarrossel.dispose();
    super.dispose();
  }

  // Aplica a pesquisa digitada + o filtro escolhido
  List<Produto> _filtrarProdutos() {
    final texto = _textoPesquisa.toLowerCase();

    List<Produto> resultado = produtos.where((p) {
      return p.nome.toLowerCase().contains(texto) ||
          p.restaurante.toLowerCase().contains(texto) ||
          p.categoria.toLowerCase().contains(texto);
    }).toList();

    if (_filtroSelecionado == 1) {
      resultado = resultado.where((p) => p.distanciaKm <= 2).toList(); // Próximos
    } else if (_filtroSelecionado == 2) {
      resultado = resultado.where((p) => p.tempoMin <= 25).toList(); // Entrega rápida
    } else if (_filtroSelecionado == 3) {
      resultado = resultado.where((p) => p.avaliacao >= 4.7).toList(); // Melhor avaliação
    }
    return resultado;
  }

  @override
  Widget build(BuildContext context) {
    final lista = _filtrarProdutos();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('EXPLORAR',
              style: TextStyle(fontSize: 12, letterSpacing: 1.5, color: Colors.grey.shade600, fontWeight: FontWeight.bold)),
          const Text('Buscar', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          CampoBusca(
            dica: 'Produto, categoria ou restaurante',
            onChanged: (texto) {
              setState(() {
                _textoPesquisa = texto;
              });
            },
          ),
          const SizedBox(height: 20),

          // ----- Carrossel -----
          _carrossel(),
          const SizedBox(height: 8),
          _indicadores(),
          const SizedBox(height: 20),

          // ----- Filtros -----
          const Text('Filtros', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(_filtros.length, (i) {
              final selecionado = i == _filtroSelecionado;
              return ChoiceChip(
                label: Text(_filtros[i]),
                selected: selecionado,
                showCheckmark: false,
                selectedColor: corPrincipal,
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: selecionado ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
                shape: StadiumBorder(side: BorderSide(color: Colors.grey.shade300)),
                onSelected: (_) {
                  setState(() {
                    _filtroSelecionado = i;
                  });
                },
              );
            }),
          ),
          const SizedBox(height: 20),

          // ----- Resultados -----
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Resultados', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text('${lista.length} itens', style: TextStyle(color: Colors.grey.shade600)),
            ],
          ),
          const SizedBox(height: 12),
          if (lista.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: Text('Nenhum produto encontrado 😕')),
            ),
          for (final produto in lista) ProdutoCard(produto: produto),
        ],
      ),
    );
  }

  Widget _carrossel() {
    return SizedBox(
      height: 140,
      child: PageView.builder(
        controller: _controladorCarrossel,
        itemCount: promocoes.length,
        onPageChanged: (pagina) {
          setState(() {
            _paginaCarrossel = pagina;
          });
        },
        itemBuilder: (context, i) {
          final promo = promocoes[i];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: promo.cor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(promo.titulo,
                          style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(promo.subtitulo, style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                Icon(promo.icone, size: 64, color: Colors.white),
              ],
            ),
          );
        },
      ),
    );
  }

  // Bolinhas que mostram qual banner está aparecendo
  Widget _indicadores() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(promocoes.length, (i) {
        final ativo = i == _paginaCarrossel;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: ativo ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: ativo ? corPrincipal : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
