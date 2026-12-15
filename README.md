# FieldGrid Mobile ⚡🗺️

**FieldGrid Mobile** é uma aplicação móvel de alta performance voltada para a gestão de ativos geoespaciais, telecomunicações e infraestrutura de distribuição elétrica em campo. Projetada com arquitetura **offline-first**, a solução permite que equipes técnicas em campo naveguem, inspecionem e tracem rotas otimizadas mesmo em cenários sem conectividade de rede.

---

## 🚀 Principais Funcionalidades

- **🗺️ Renderização Vetorial Offline de Alta Performance:**
  - Renderização de malha geográfica vetorial e camadas via MapLibre GL com arquivos `.mbtiles` locais.
  - Suporte a milhares de nós e ativos simultâneos com renderização fluida a 60fps.
- **📍 Telemetria e Gestão de Ativos de Rede:**
  - Visualização categorizada de **Subestações**, **Transformadores**, **Chaves Seccionadoras**, **Postes** e **Bancos de Capacitores**.
  - Inspeção detalhada de nós, alimentadores e unidades consumidoras vinculadas.
- **🧭 Roteamento Híbrido & Navegação Turn-by-Turn:**
  - Motor de cálculo de rotas ponto a ponto e multi-paradas (integração OSRM e fallback offline).
  - Cards de manobra inteligentes (*Maneuver Cards*), alerta de chegada e visão tridimensional dinâmica de percurso.
- **🎨 Design System Modular (`Field DS`):**
  - Paleta técnica moderna (Electric Sky Blue, Slate, Emerald Green e Crimson).
  - Componentes reutilizáveis desacoplados, seguindo rigorosos padrões de acessibilidade e consistência visual.
- **💾 Banco de Dados Espacial Embarcado:**
  - Consultas indexadas e ultra-rápidas via SQLite embarcado (`sqflite`), permitindo geocodificação reversa e busca de ativos instantânea sem consumo de dados móveis.

---

## 🛠️ Tecnologias e Arquitetura

O projeto adota uma arquitetura baseada no padrão **Clean Architecture + Feature-First**:

- **Framework:** [Flutter](https://flutter.dev) (Dart SDK >= 3.7.0)
- **Gerenciamento de Estado Reativo:** [Flutter Riverpod](https://riverpod.dev) com Code Generation (`@riverpod`, `riverpod_generator`)
- **Mapas & GIS:** MapLibre GL (`maplibre_gl`), MBTiles vetoriais locais e OSRM API
- **Imutabilidade & Serialização:** [Freezed](https://pub.dev/packages/freezed) & `json_serializable`
- **Navegação Declarativa:** [GoRouter](https://pub.dev/packages/go_router)
- **Persistência Local & Criptografia:** `sqflite`, `flutter_secure_storage` e `path_provider`

---

## 📂 Estrutura do Projeto

```text
fieldgrid-mobile/
├── assets/                  # MBTiles e bases SQLite embarcadas (datasets sintéticos)
├── packages/
│   └── field_ds/            # Design System desacoplado com tokens, componentes e ícones
├── lib/
│   ├── app/                 # Configurações globais, tema e AppRouter
│   ├── core/                # Rede (Dio), armazenamento, utils e extensões
│   └── features/
│       ├── auth/            # Autenticação offline/mock e controle de sessão
│       └── home/            # Visualizador GIS, camadas, roteamento e modais
└── test/                    # Testes de unidade e widgets
```

---

## 🔒 Dados Sintéticos e Demonstração

Por questões de conformidade, privacidade e confidencialidade técnica:
- **Rede Espacial Sintética:** Os nós geográficos, alimentadores, postes, chaves e transformadores contidos em `assets/` e no arquivo vetorial `geofield_assets.mbtiles` são gerados **sinteticamente** para demonstração de performance e renderização volumétrica.
- **Autenticação Mockada:** O serviço de autenticação opera em modo mock seguro offline, simulando a troca de tokens JWT e perfis operacionais (`FIELD_ENGINEER`).
- **Design System Independente:** A camada visual é 100% suportada pelo pacote modular `field_ds`.

---

## ⚡ Como Executar o Projeto

### Pré-requisitos
- Flutter SDK instalado (versão estável compatível com Dart 3.7+)
- Emulador Android (API 30+) ou Simulador iOS / Dispositivo Físico

### Passos

1. **Clonar o Repositório:**
   ```bash
   git clone https://github.com/SEU_USUARIO/fieldgrid-mobile.git
   cd fieldgrid-mobile
   ```

2. **Instalar Dependências:**
   ```bash
   flutter pub get
   ```

3. **Executar a Aplicação:**
   ```bash
   flutter run
   ```

---

## 📄 Licença & Portfólio

Este projeto foi desenvolvido como demonstração técnica de engenharia de software móvel, arquitetura offline-first e sistemas GIS escaláveis. Código disponível para fins de avaliação técnica e portfólio.
