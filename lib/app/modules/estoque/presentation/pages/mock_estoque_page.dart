import 'package:flutter/material.dart';

class MockEstoquePage extends StatelessWidget {
  const MockEstoquePage({super.key});

  @override
  Widget build(BuildContext context) {
    final itens = [
      {'nome': 'Memória RAM 8GB DDR4', 'qtd': '15', 'status': 'Normal', 'cor': Colors.green},
      {'nome': 'SSD 500GB NVMe', 'qtd': '4', 'status': 'Baixo', 'cor': Colors.orange},
      {'nome': 'Placa Mãe LGA 1200', 'qtd': '0', 'status': 'Esgotado', 'cor': Colors.red},
      {'nome': 'Fonte 500W 80 Plus', 'qtd': '8', 'status': 'Normal', 'cor': Colors.green},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estoque (Demo)'),
        backgroundColor: Colors.teal,
      ),
      body: ListView.builder(
        itemCount: itens.length,
        itemBuilder: (context, index) {
          final item = itens[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(Icons.memory, color: item['cor'] as Color, size: 32),
              title: Text(item['nome'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Status: ${item['status']}'),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Qtd', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  Text(item['qtd'] as String, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: item['cor'] as Color)),
                ],
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Detalhes de ${item['nome']} (Demonstração)')),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Adicionar novo item desativado na demonstração.')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
