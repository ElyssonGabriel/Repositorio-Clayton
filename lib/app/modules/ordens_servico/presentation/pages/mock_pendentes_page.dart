import 'package:flutter/material.dart';

class MockPendentesPage extends StatelessWidget {
  const MockPendentesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pendentes = [
      {'id': 'OS-2026', 'cliente': 'Empresa Alpha Ltda', 'pendencia': 'Aguardando Peça (Placa Mãe)', 'data': '14/05/2026'},
      {'id': 'OS-2021', 'cliente': 'TecnoFix', 'pendencia': 'Aguardando Aprovação do Orçamento', 'data': '12/05/2026'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendências (Demo)'),
        backgroundColor: Colors.amber,
      ),
      body: ListView.builder(
        itemCount: pendentes.length,
        itemBuilder: (context, index) {
          final item = pendentes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.amber,
                child: Icon(Icons.pending_actions, color: Colors.white),
              ),
              title: Text('${item['id']} - ${item['cliente']}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${item['pendencia']}\nDesde: ${item['data']}'),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Visualizando pendência ${item['id']} (Demonstração)')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
