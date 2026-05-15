import 'package:flutter/material.dart';

class MockOrdensServicoPage extends StatelessWidget {
  const MockOrdensServicoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ordens = [
      {'id': 'OS-2026', 'cliente': 'Empresa Alpha Ltda', 'status': 'Pendente', 'data': '14/05/2026', 'cor': Colors.orange},
      {'id': 'OS-2025', 'cliente': 'Betta Serviços', 'status': 'Em Andamento', 'data': '13/05/2026', 'cor': Colors.blue},
      {'id': 'OS-2024', 'cliente': 'Gama Indústria', 'status': 'Concluído', 'data': '10/05/2026', 'cor': Colors.green},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ordens de Serviço (Demo)'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: ordens.length,
        itemBuilder: (context, index) {
          final os = ordens[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (os['cor'] as Color).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.build, color: os['cor'] as Color),
              ),
              title: Text('${os['id']} - ${os['cliente']}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Data: ${os['data']}\nStatus: ${os['status']}'),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Visualizando ${os['id']} (Demonstração)')),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Adicionar nova OS desativado na demonstração.')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
