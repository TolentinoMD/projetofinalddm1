import 'package:flutter/material.dart';
import '../dados.dart';

// Campo de busca reutilizado na Home e na tela Buscar
class CampoBusca extends StatelessWidget {
  final String dica;
  final ValueChanged<String>? onChanged;

  const CampoBusca({super.key, required this.dica, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: corPrincipal),
          const SizedBox(width: 6),
          const Text('Buscar', style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            width: 1,
            height: 20,
            color: Colors.grey.shade400,
            margin: const EdgeInsets.symmetric(horizontal: 10),
          ),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: dica,
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
