import 'package:flutter/material.dart';

// Mostra uma imagem da internet com cantos arredondados.
// Se não houver internet, mostra um ícone no lugar.
class ImagemRede extends StatelessWidget {
  final String url;
  final double largura;
  final double altura;

  const ImagemRede({
    super.key,
    required this.url,
    required this.largura,
    required this.altura,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        width: largura,
        height: altura,
        fit: BoxFit.cover,
        errorBuilder: (context, erro, stackTrace) => Container(
          width: largura,
          height: altura,
          color: Colors.grey.shade200,
          child: const Icon(Icons.fastfood, color: Colors.grey),
        ),
      ),
    );
  }
}
