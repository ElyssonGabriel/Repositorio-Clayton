import 'package:flutter/material.dart';
import 'package:servicenow/demo_camera_page.dart';
import 'package:servicenow/demo_signature_page.dart';
import 'package:servicenow/menu_laboratorio_page.dart';
import 'package:servicenow/test_icons_page.dart';

import 'modules/splash/presentation/pages/splash_page.dart';
import 'modules/auth/presentation/pages/login_page.dart';
import 'modules/home/presentation/pages/home_page.dart';
import 'shared/pages/em_desenvolvimento_page.dart';

import 'modules/clientes/presentation/pages/mock_clientes_page.dart';
import 'modules/ordens_servico/presentation/pages/mock_ordens_servico_page.dart';
import 'modules/relatorios/presentation/pages/mock_relatorios_page.dart';
import 'modules/estoque/presentation/pages/mock_estoque_page.dart';
import 'modules/configuracoes/presentation/pages/mock_configuracoes_page.dart';
import 'modules/ordens_servico/presentation/pages/mock_nova_os_page.dart';
import 'modules/home/presentation/pages/mock_buscar_page.dart';
import 'modules/ordens_servico/presentation/pages/mock_pendentes_page.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/auth/login';
  static const home = '/home';
  static const clientes = '/clientes';
  static const ordensServico = '/ordens-servico';
  static const relatorios = '/relatorios';
  static const novaOs = '/nova-os';
  static const buscar = '/buscar';
  static const pendentes = '/pendentes';
  static const configuracoes = '/configuracoes';
  static const estoque = '/estoque';
  static const fornecedores = '/fornecedores';
  static const menuLab = '/menu-lab';
  static const demoCamera = '/demo-camera';
  static const demoSignature = '/demo-signature';
  static const testIcons = '/test-icons';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashPage(),
        login: (_) => const LoginPage(),
        home: (_) => const HomePage(),
        clientes: (_) => const MockClientesPage(),
        ordensServico: (_) => const MockOrdensServicoPage(),
        relatorios: (_) => const MockRelatoriosPage(),
        novaOs: (_) => const MockNovaOsPage(),
        buscar: (_) => const MockBuscarPage(),
        pendentes: (_) => const MockPendentesPage(),
        configuracoes: (_) => const MockConfiguracoesPage(),
        estoque: (_) => const MockEstoquePage(),
        fornecedores: (_) => const EmDesenvolvimentoPage(
              titulo: 'Fornecedores',
              icone: Icons.business,
              cor: Colors.indigo,
              descricao: 'Funcionalidade para cadastro de fornecedores.\n'
                  'Gerencie contatos e produtos\n'
                  'de seus parceiros comerciais.',
            ),
        menuLab: (context) => const MenuLaboratorioPage(),
        demoCamera: (context) => const DemoCameraPage(),
        demoSignature: (context) => const DemoSignaturePage(),
        testIcons: (context) => const TestIconsPage(),
      };
}
