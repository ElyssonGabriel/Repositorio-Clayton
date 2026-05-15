import 'package:flutter/material.dart';

class MockClientesPage extends StatelessWidget {
  const MockClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final clientes = [
      {'nome': 'Empresa Alpha Ltda', 'email': 'contato@alpha.com', 'telefone': '(11) 99999-1111'},
      {'nome': 'Betta Serviços', 'email': 'atendimento@betta.com.br', 'telefone': '(11) 98888-2222'},
      {'nome': 'Gama Indústria', 'email': 'vendas@gama.ind.br', 'telefone': '(11) 97777-3333'},
      {'nome': 'Delta Comércio', 'email': 'sac@delta.com', 'telefone': '(11) 96666-4444'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clientes (Demonstração)'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: clientes.length,
        itemBuilder: (context, index) {
          final cliente = clientes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(cliente['nome']![0], style: const TextStyle(color: Colors.blue)),
              ),
              title: Text(cliente['nome']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${cliente['email']}\n${cliente['telefone']}'),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Detalhes do cliente: ${cliente['nome']} (Visualização)')),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Funcionalidade de adicionar desativada na demonstração.')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
