# `copel_ds` — Copel Design System

> **Design System oficial da Copel**, construído em Flutter com a metodologia **Atomic Design** de Brad Frost, suporte nativo a **light / dark / system mode** e geração automática de assets via `flutter_gen`.

---

## 🧠 Metodologia: Atomic Design

O Atomic Design organiza a UI em camadas progressivas de complexidade. Quanto menor o nível, mais reutilizável e independente o componente.

```
Tokens → Atoms → Molecules → Organisms
```

| Camada | Definição | Regra |
|---|---|---|
| **Tokens** | Constantes de cor, espaçamento, tipografia e bordas | Nunca são widgets |
| **Atoms** | Widget mínimo indivisível | Sem dependência de outros componentes |
| **Molecules** | Composição de 2+ atoms com responsabilidade clara | Não conhece regras de negócio |
| **Organisms** | Seção funcional completa, pode ter estado | Pode compor molecules e atoms |

> **Regra de ouro:** uma camada só pode depender de camadas abaixo dela. Um Atom não conhece uma Molecule. Uma Molecule não conhece um Organism.

---

## 📦 Estrutura: `copel_ds` (pacote)

```
lib/
├── copel_ds.dart               # Barrel — único ponto de importação
├── gen/
│   └── assets.gen.dart         # ⚙️  Gerado automaticamente (não editar)
└── src/
    ├── theme/                  # Paleta global + CopelTheme (light/dark)
    ├── dimensions/             # Tokens: CopelSpacings, CopelSizes, CopelBorders
    ├── typograph/              # Tokens tipográficos + CopelText widget
    ├── icongraph/              # Ícones SVG da marca (CopelIconsSvg)
    ├── extensions/             # Extensões de BuildContext (context.copelColors)
    └── components/
        ├── atoms/
        │   ├── divider/        # CopelDivider
        │   ├── spinner/        # CopelSpinner
        │   ├── switch/         # CopelSwitch
        │   └── progress_indicator/ # CopelAnimatedProgressIndicator
        ├── molecules/
        │   ├── appbar/         # CopelAppBar , CopelChatAssistanceAppBar
        │   ├── badge/          # CopelBadge
        │   ├── banner/         # CopelBanner
        │   ├── button/         # CopelButtons (primary, secondary, tertiary…)
        │   ├── dropdown/       # CopelDropdown
        │   ├── progress_indicator/ # CopelLinearProgressIndicator
        │   ├── slider/         # CopelSlider
        │   ├── tab/            # CopelTabs
        │   └── textfield/      # CopelTextField, CopelOTPTextField , CopelChatAssistanceTextField
        └── organisms/
            ├── card/           # CopelAddressCard, CopelBasicCard, CopelFeatureCard…
            ├── dialog/         # CopelDialog
            └── stepper/        # CopelStepper
assets/
└── icons/                      # SVGs otimizados gerenciados pelo flutter_gen
```

### Barrel file

Todo consumidor importa **apenas um arquivo**:

```dart
import 'package:copel_ds/copel_ds.dart';
```

Isso inclui tokens, componentes, extensões de contexto e re-exports de terceiros (`skeletonizer`).

---

## 🖥️ Estrutura: `copel_ds_showcase` (app de demonstração)

O showcase segue a **mesma hierarquia Atomic Design** do pacote — tornando trivial para novos devs encontrar a page correspondente ao componente que querem explorar.

```
lib/
├── main.dart                   # Entrada do app — inicializa tema persitido
├── theme/
│   └── theme_manager.dart      # ValueNotifier<ThemeMode> + toggleTheme() + initTheme()
├── widgets/
│   └── code_dialog.dart        # Widget compartilhado: exibe snippet de código
└── pages/
    ├── foundations/            # 🏛️  Pages das Foundations (tokens)
    │   ├── colors_page.dart
    │   ├── typograph_page.dart
    │   ├── icongraph_page.dart
    │   ├── theme_page.dart
    │   ├── font_size_page.dart
    │   ├── grid_page.dart
    │   └── dimensions_pages/
    │       ├── borders_page.dart
    │       ├── border_sizes_tab.dart
    │       ├── border_widths_tab.dart
    │       ├── dimensions_page.dart
    │       ├── sizes_tab.dart
    │       └── spacings_tab.dart
    ├── atoms/                  # ⚛️  Pages dos Atoms
    │   ├── divider_page.dart
    │   ├── progress_indicator_page.dart
    │   ├── spinner_page.dart
    │   └── switch_page.dart
    ├── molecules/              # 🔗 Pages das Molecules
    │   ├── badge_page.dart
    │   ├── buttons_page.dart
    │   ├── card_page.dart
    │   ├── dropdown_page.dart
    │   ├── slider_page.dart
    │   ├── tabs_page.dart
    │   └── text_field_page.dart
    └── organisms/              # 🦠 Pages dos Organisms
        ├── addresses_cards_page.dart
        ├── copel_items_page.dart
        ├── dialog_page.dart
        ├── feature_card_page.dart
        └── stepper_page.dart
```

### Convenção de nomes

| Padrão | Exemplo |
|---|---|
| Page de atom | `{atom}_page.dart` → `switch_page.dart` |
| Page de molecule | `{molecule}_page.dart` → `buttons_page.dart` |
| Page de organism | `{organism}_page.dart` → `dialog_page.dart` |
| Widget compartilhado | `lib/widgets/{widget}.dart` |

---

## ⚙️ Code Generation — `flutter_gen`

Os assets (ícones SVG) são acessados via código tipado gerado pelo `flutter_gen`. **Nunca edite `lib/gen/assets.gen.dart` manualmente.**

### Configuração (`pubspec.yaml`)

```yaml
flutter_gen:
  output: lib/gen/          # destino do arquivo gerado
  assets:
    outputs:
      package_parameter_enabled: true  # habilita uso como pacote externo
  fonts:
    enabled: false
```

### Comandos

**Gerar uma vez** (ao adicionar/remover assets):

```bash
# No diretório raiz do pacote (copel_ds/)
dart run build_runner build --delete-conflicting-outputs
```

**Modo watch** (regenera automaticamente ao salvar):

```bash
dart run build_runner watch --delete-conflicting-outputs
```

**Limpar cache e regenerar do zero:**

```bash
dart run build_runner clean
dart run build_runner build --delete-conflicting-outputs
```

### Como adicionar um novo ícone SVG

1. Coloque o arquivo `.svg` em `assets/icons/`
2. Execute o comando de geração acima
3. O ícone estará disponível em `CopelIconsSvg` automaticamente:

```dart
CopelIconsSvg.meuIcone(size: 24, color: context.copelColors.iconPrimary)
```

---

## 🎨 Sistema de Temas

### Usando tokens no app consumidor

```dart
// Acesso via BuildContext extension
final colors = context.copelColors;

Container(
  color: colors.pageSurface,        // Fundo da página
  child: Text(
    'Exemplo',
    style: TextStyle(color: colors.textPrimary),
  ),
)
```

### Configuração no MaterialApp

```dart
MaterialApp(
  theme: ThemeData(
    extensions: const [CopelTheme.light],
  ),
  darkTheme: ThemeData(
    extensions: const [CopelTheme.dark],
  ),
  themeMode: ThemeMode.system, // ou .light / .dark
)
```

### Showcase — alternância de tema

O showcase implementa um toggle de 3 estados persitido em `SharedPreferences`:

```
System → Light → Dark → System → …
```

O `themeNotifier` (`ValueNotifier<ThemeMode>`) é global e acessível de qualquer widget via import:

```dart
import 'package:copel_ds_showcase/theme/theme_manager.dart';

// Ler o modo atual
themeNotifier.value

// Alternar para o próximo modo (e salvar)
await toggleTheme();
```

---

## 🚀 Como consumir o `copel_ds`

No `pubspec.yaml` do app consumidor:

```yaml
dependencies:
  copel_ds:
    path: ../copel-ds/fonte   # caminho relativo ao pacote
```

Depois, basta importar:

```dart
import 'package:copel_ds/copel_ds.dart';
```

---

## 🤖 Antigravity Kit (AI-Assisted Development)

Este repositório utiliza o **Antigravity Kit** para acelerar o desenvolvimento via IA. A pasta `.agent/` contém as configurações de agentes especialistas, módulos de conhecimento (skills) e procedimentos automatizados (workflows).

### O que é?
O kit expande as capacidades da IA (como o Antigravity) permitindo que ela entenda profundamente a arquitetura **Atomic Design** deste projeto, execute auditorias de segurança e UX, e gere código que segue estritamente os tokens do Copel DS.

### Como usar:
Você pode invocar comandos diretamente no chat com a IA:
- `/plan`: Criar um plano de implementação detalhado.
- `/create`: Gerar novos componentes seguindo os padrões do projeto.
- `/debug`: Investigar bugs complexos com metodologia sistemática.
- `/ui-ux-pro-max`: Aplicar design avançado e acessível.
- `/status`: Verificar o quadro de progresso das tarefas.

### Validação Automática:
O kit inclui scripts de auditoria que podem ser rodados localmente (requer Python 3):

```bash
# Executa verificações de segurança, lint, testes e UX
python .agent/scripts/checklist.py .
```

---

## 🔗 Referências

- [Atomic Design — Brad Frost](https://atomicdesign.bradfrost.com/chapter-2/)
- [flutter_gen — pub.dev](https://pub.dev/packages/flutter_gen)
- [Antigravity Kit — Documentação Oficial](https://antigravity-kit.unikorn.vn/docs)

---

*`copel_ds` é um pacote interno. Não publicar no pub.dev (`publish_to: none`).*
