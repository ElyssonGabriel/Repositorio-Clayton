import 'package:flutter/material.dart';

class MockRelatoriosPage extends StatelessWidget {
  const MockRelatoriosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Relatórios (Demo)'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildStatCard('Total de OS', '145', Colors.green)),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard('OS Pendentes', '12', Colors.orange)),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildStatCard('Clientes Ativos', '48', Colors.blue)),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard('Receita do Mês', 'R\$ 12k', Colors.purple)),
              ],
            ),
            const SizedBox(height: 40),
            const Icon(Icons.bar_chart, size: 100, color: Colors.grey),
            const SizedBox(height: 16),
            const Text('Gráficos detalhados estarão disponíveis na versão final.', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(title, style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}
