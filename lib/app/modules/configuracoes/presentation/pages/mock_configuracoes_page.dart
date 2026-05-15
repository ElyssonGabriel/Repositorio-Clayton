import 'package:flutter/material.dart';

class MockConfiguracoesPage extends StatefulWidget {
  const MockConfiguracoesPage({super.key});

  @override
  State<MockConfiguracoesPage> createState() => _MockConfiguracoesPageState();
}

class _MockConfiguracoesPageState extends State<MockConfiguracoesPage> {
  bool notificacoes = true;
  bool modoEscuro = false;
  bool sincronizar = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações (Demo)'),
        backgroundColor: Colors.grey,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Preferências do App', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue)),
          const SizedBox(height: 10),
          SwitchListTile(
            title: const Text('Notificações Push'),
            subtitle: const Text('Receber alertas de novas OS'),
            value: notificacoes,
            onChanged: (val) => setState(() => notificacoes = val),
          ),
          SwitchListTile(
            title: const Text('Modo Escuro'),
            subtitle: const Text('Alterar tema visual (apenas demonstração)'),
            value: modoEscuro,
            onChanged: (val) => setState(() => modoEscuro = val),
          ),
          SwitchListTile(
            title: const Text('Sincronização Automática'),
            subtitle: const Text('Sincronizar em background'),
            value: sincronizar,
            onChanged: (val) => setState(() => sincronizar = val),
          ),
          const Divider(height: 30),
          const Text('Conta', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue)),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Editar Perfil'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Funcionalidade desativada.')),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Alterar Senha'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Funcionalidade desativada.')),
              );
            },
          ),
        ],
      ),
    );
  }
}
