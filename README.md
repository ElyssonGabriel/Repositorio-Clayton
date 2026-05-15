# ServiceNow 🚀

**ServiceNow** (anteriormente ServiceFlow) é uma solução moderna e eficiente para gestão de ordens de serviço e fluxo de trabalho técnico. Desenvolvido em Flutter, o projeto foca em usabilidade, performance e organização para prestadores de serviços, utilizando uma arquitetura robusta **offline-first**.

## ✨ Funcionalidades Principais

### 📊 Dashboard Modular
*   **Acesso Rápido**: Interface organizada em módulos (Clientes, O.S., Relatórios, Laboratório, Estoque e Configurações).
*   **Ações Expressas**: Painel de ações rápidas para criação de novas O.S., buscas e visualização de pendências.
*   **Interface Customizada**: UI moderna com gradientes, cards interativos e navegação fluida.

### 📝 Gestão de Ordens de Serviço (O.S.)
*   **Ciclo de Trabalho**: Módulo dedicado para criar e gerenciar ordens de serviço com status semânticos.
*   **Evidências e Validação**: Suporte planejado para captura de fotos ("Antes" e "Depois") e assinatura digital integrada para formalização do serviço.

### 👥 Gestão de Clientes
*   **Cadastro Offline-First**: Registro completo de clientes (nome, email, telefone, endereço) com persistência local imediata.
*   **Sincronização**: Fluxo de dados preparado para sincronização inteligente com o backend.

### 🔐 Segurança e Feedback
*   **Autenticação**: Sistema de login integrado com Supabase e persistência segura de sessão.
*   **Feedback ao Usuário**: Mixins centralizados para controle de Loading e mensagens de feedback (Sucesso, Erro e Avisos).

### 🔄 Arquitetura Offline-First
*   **SQLite Primary**: Banco de dados local como fonte primária de verdade, garantindo que o app funcione sem internet.
*   **Sync System**: Sistema de sincronização automática (Background Sync) para dados pendentes.

## 🛠️ Arquitetura e Tecnologias

*   **Framework**: [Flutter 3.0+](https://flutter.dev)
*   **Linguagem**: [Dart](https://dart.dev)
*   **Persistência Local**: SQLite (`sqflite`)
*   **Comunicação API**: `Dio` com interceptors customizados para Auth e Erros.
*   **Backend**: Supabase (Auth e Database).
*   **Design Pattern**: Arquitetura em camadas baseada em Generics:
    *   **BaseController**: Orquestração UI com Mixins.
    *   **BaseService**: Regras de negócio.
    *   **BaseRepository**: Persistência SQLite.
    *   **BaseProvider**: Integração com APIs externas.

## 🚀 Como Executar

1.  **Clone o repositório**:
    ```bash
    git clone https://github.com/ElyssonGabriel/Repositorio-Clayton.git
    ```

2.  **Instale as dependências**:
    ```bash
    flutter pub get
    ```

3.  **Execute o projeto**:
    ```bash
    flutter run
    ```

---
*Este projeto utiliza um Framework Base customizado para garantir escalabilidade, com tratamento global de exceções e componentes reutilizáveis.*
