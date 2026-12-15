import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Variantes do [CopelDialog] conforme especificação do design system.
///
/// - [standard]: Título + descrição + ações (padrão).
/// - [image]: Imagem no topo com botão de fechar flutuante.
/// - [longContent]: Conteúdo rolável com footer fixo de ações.
enum CopelDialogVariant { standard, image, longContent }

/// Dialog modal padronizado do Copel Design System.
///
/// Segue a especificação visual do Figma com três variantes:
/// `standard`, `image` e `longContent`.
///
/// **Uso — variante padrão:**
/// ```dart
/// CopelDialog.standard(
///   title: 'Confirmar ação',
///   description: 'Deseja prosseguir com esta operação?',
///   primaryLabel: 'Confirmar',
///   onPrimary: () => Navigator.of(context).pop(true),
///   secondaryLabel: 'Cancelar',
///   onSecondary: () => Navigator.of(context).pop(false),
/// ).show(context);
/// ```
///
/// **Uso — variante image:**
/// ```dart
/// CopelDialog.image(
///   imageWidget: Image.network('https://...', fit: BoxFit.cover),
///   title: 'Título',
///   primaryLabel: 'Salvar',
///   onPrimary: () {},
/// ).show(context);
/// ```
///
/// **Uso — variante longContent:**
/// ```dart
/// CopelDialog.longContent(
///   title: 'Termos de uso',
///   content: Text(longText),
///   primaryLabel: 'Salvar',
///   onPrimary: () {},
///   footer: Row(children: [Checkbox(...), Text('Selecionado')]),
/// ).show(context);
/// ```
class CopelDialog extends StatelessWidget {
  const CopelDialog._({
    required this._variant,
    super.key,
    this.title,
    this.description,
    this.imageWidget,
    this.content,
    this.footer,
    this.primaryLabel,
    this.secondaryLabel,
    this.tertiaryLabel,
    this.onPrimary,
    this.onSecondary,
    this.onTertiary,
    this.primaryKey,
    this.secondaryKey,
    this.tertiaryKey,
    this.canClose = true,
    this.onClose,
    this.barrierDismissible = true,
  });

  /// Variante padrão: ícone opcional + título + descrição + botões.
  factory CopelDialog.standard({
    String? title,
    String? description,
    String? primaryLabel,
    String? secondaryLabel,
    String? tertiaryLabel,
    VoidCallback? onPrimary,
    VoidCallback? onSecondary,
    VoidCallback? onTertiary,
    Key? primaryKey,
    Key? secondaryKey,
    Key? tertiaryKey,
    bool canClose = true,
    VoidCallback? onClose,
    bool barrierDismissible = true,
    Key? key,
  }) => CopelDialog._(
    key: key,
    variant: CopelDialogVariant.standard,
    title: title,
    description: description,
    primaryLabel: primaryLabel,
    secondaryLabel: secondaryLabel,
    tertiaryLabel: tertiaryLabel,
    onPrimary: onPrimary,
    onSecondary: onSecondary,
    onTertiary: onTertiary,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
    tertiaryKey: tertiaryKey,
    canClose: canClose,
    onClose: onClose,
    barrierDismissible: barrierDismissible,
  );

  /// Variante com imagem de topo (full-bleed) e botão de fechar flutuante.
  factory CopelDialog.image({
    required Widget imageWidget,
    String? title,
    String? description,
    String? primaryLabel,
    String? secondaryLabel,
    String? tertiaryLabel,
    VoidCallback? onPrimary,
    VoidCallback? onSecondary,
    VoidCallback? onTertiary,
    Key? primaryKey,
    Key? secondaryKey,
    Key? tertiaryKey,
    bool canClose = true,
    VoidCallback? onClose,
    bool barrierDismissible = true,
    Key? key,
  }) => CopelDialog._(
    key: key,
    variant: CopelDialogVariant.image,
    imageWidget: imageWidget,
    title: title,
    description: description,
    primaryLabel: primaryLabel,
    secondaryLabel: secondaryLabel,
    tertiaryLabel: tertiaryLabel,
    onPrimary: onPrimary,
    onSecondary: onSecondary,
    onTertiary: onTertiary,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
    tertiaryKey: tertiaryKey,
    canClose: canClose,
    onClose: onClose,
    barrierDismissible: barrierDismissible,
  );

  /// Variante com conteúdo longo e rolável, footer fixo de ações.
  factory CopelDialog.longContent({
    required Widget content,
    String? title,
    Widget? footer,
    String? primaryLabel,
    String? secondaryLabel,
    String? tertiaryLabel,
    VoidCallback? onPrimary,
    VoidCallback? onSecondary,
    VoidCallback? onTertiary,
    Key? primaryKey,
    Key? secondaryKey,
    Key? tertiaryKey,
    bool canClose = true,
    VoidCallback? onClose,
    bool barrierDismissible = true,
    Key? key,
  }) => CopelDialog._(
    key: key,
    variant: CopelDialogVariant.longContent,
    title: title,
    content: content,
    footer: footer,
    primaryLabel: primaryLabel,
    secondaryLabel: secondaryLabel,
    tertiaryLabel: tertiaryLabel,
    onPrimary: onPrimary,
    onSecondary: onSecondary,
    onTertiary: onTertiary,
    primaryKey: primaryKey,
    secondaryKey: secondaryKey,
    tertiaryKey: tertiaryKey,
    canClose: canClose,
    onClose: onClose,
    barrierDismissible: barrierDismissible,
  );

  final CopelDialogVariant _variant;
  final String? title;
  final String? description;
  final Widget? imageWidget;
  final Widget? content;
  final Widget? footer;
  final String? primaryLabel;
  final String? secondaryLabel;
  final String? tertiaryLabel;
  final VoidCallback? onPrimary;
  final VoidCallback? onSecondary;
  final VoidCallback? onTertiary;

  /// Optional key for the primary action button (e.g. for integration tests).
  final Key? primaryKey;

  /// Optional key for the secondary action button (e.g. for integration tests).
  final Key? secondaryKey;

  /// Optional key for the tertiary action button (e.g. for integration tests).
  final Key? tertiaryKey;

  final bool canClose;
  final VoidCallback? onClose;
  final bool barrierDismissible;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: CopelSpacings.spacingMd,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusMd),
      ),
      clipBehavior: Clip.hardEdge,
      child: PopScope(
        canPop: canClose,
        child: switch (_variant) {
          CopelDialogVariant.standard => _StandardBody(dialog: this),
          CopelDialogVariant.image => _ImageBody(dialog: this),
          CopelDialogVariant.longContent => _LongContentBody(dialog: this),
        },
      ),
    );
  }

  /// Exibe o dialog com [showDialog] e aguarda o resultado.
  Future<void> show(BuildContext context) => showDialog<void>(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (_) => this,
  );
}

// ─── Shared close button ─────────────────────────────────────────────────────

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.onClose, this.elevated = false});

  final VoidCallback? onClose;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    final button = InkResponse(
      onTap: onClose ?? () => Navigator.of(context).pop(),
      borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusFull),
      child: Icon(
        Icons.close,
        size: CopelSizes.sizeLg,
        color: colors.iconNeutralPrimary,
      ),
    );

    if (!elevated) return button;

    return Container(
      padding: const EdgeInsets.all(CopelSpacings.spacingXs),
      decoration: BoxDecoration(
        color: colors.pageSurface.withValues(alpha: 0.9),
        shape: BoxShape.circle,
      ),
      child: button,
    );
  }
}

// ─── Action buttons ──────────────────────────────────────────────────────────

class _DialogActions extends StatelessWidget {
  const _DialogActions({required this.dialog});

  final CopelDialog dialog;

  @override
  Widget build(BuildContext context) {
    if (dialog.primaryLabel == null &&
        dialog.secondaryLabel == null &&
        dialog.tertiaryLabel == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (dialog.secondaryLabel != null)
          CopelButtons.secondary(
            key: dialog.secondaryKey,
            label: dialog.secondaryLabel!,
            onPressed: dialog.onSecondary,
          ),
        if (dialog.primaryLabel != null) ...[
          if (dialog.secondaryLabel != null)
            const SizedBox(height: CopelSpacings.spacingSm),
          CopelButtons.primary(
            key: dialog.primaryKey,
            label: dialog.primaryLabel!,
            onPressed: dialog.onPrimary,
          ),
        ],
        if (dialog.tertiaryLabel != null) ...[
          const SizedBox(height: CopelSpacings.spacingSm),
          CopelButtons.tertiary(
            key: dialog.tertiaryKey,
            label: dialog.tertiaryLabel!,
            onPressed: dialog.onTertiary,
          ),
        ],
      ],
    );
  }
}

// ─── Standard variant ────────────────────────────────────────────────────────

class _StandardBody extends StatelessWidget {
  const _StandardBody({required this.dialog});

  final CopelDialog dialog;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Padding(
      padding: const EdgeInsets.all(CopelSpacings.spacingMd),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header: title + close
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (dialog.title != null)
                Expanded(
                  child: CopelText.headlineLg(
                    text: dialog.title!,
                    context: context,
                  ),
                )
              else
                const Spacer(),
              if (dialog.canClose) ...[
                const SizedBox(width: CopelSpacings.spacingXs),
                _CloseButton(onClose: dialog.onClose),
              ],
            ],
          ),

          // Description
          if (dialog.description != null) ...[
            const SizedBox(height: CopelSpacings.spacingXs),
            CopelText.bodyRegularMd(
              text: dialog.description!,
              context: context,
              color: colors.textSecondary,
            ),
          ],

          // Actions
          if (dialog.primaryLabel != null ||
              dialog.secondaryLabel != null ||
              dialog.tertiaryLabel != null) ...[
            const SizedBox(height: CopelSpacings.spacingLg),
            _DialogActions(dialog: dialog),
          ],
        ],
      ),
    );
  }
}

// ─── Image variant ───────────────────────────────────────────────────────────

class _ImageBody extends StatelessWidget {
  const _ImageBody({required this.dialog});

  final CopelDialog dialog;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Image area with floating close button
        Stack(
          children: [
            AspectRatio(aspectRatio: 16 / 9, child: dialog.imageWidget),
            if (dialog.canClose)
              Positioned(
                top: CopelSpacings.spacingSm,
                right: CopelSpacings.spacingSm,
                child: _CloseButton(onClose: dialog.onClose, elevated: true),
              ),
          ],
        ),

        // Content area
        Padding(
          padding: const EdgeInsets.all(CopelSpacings.spacingMd),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (dialog.title != null)
                CopelText.headlineLg(
                  text: dialog.title!,
                  context: context,
                ),

              if (dialog.description != null) ...[
                const SizedBox(height: CopelSpacings.spacingXs),
                CopelText.bodyRegularMd(
                  text: dialog.description!,
                  context: context,
                  color: colors.textSecondary,
                ),
              ],

              if (dialog.primaryLabel != null ||
                  dialog.secondaryLabel != null ||
                  dialog.tertiaryLabel != null) ...[
                const SizedBox(height: CopelSpacings.spacingLg),
                _DialogActions(dialog: dialog),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

// ─── Long content variant ────────────────────────────────────────────────────

class _LongContentBody extends StatelessWidget {
  const _LongContentBody({required this.dialog});

  final CopelDialog dialog;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Fixed header
          Padding(
            padding: const EdgeInsets.fromLTRB(
              CopelSpacings.spacingMd,
              CopelSpacings.spacingMd,
              CopelSpacings.spacingMd,
              CopelSpacings.spacingSm,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (dialog.title != null)
                  Expanded(
                    child: CopelText.headlineLg(
                      text: dialog.title!,
                      context: context,
                    ),
                  )
                else
                  const Spacer(),
                if (dialog.canClose) ...[
                  const SizedBox(width: CopelSpacings.spacingXs),
                  _CloseButton(onClose: dialog.onClose),
                ],
              ],
            ),
          ),

          // Scrollable content
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: CopelSpacings.spacingMd,
              ),
              child: DefaultTextStyle(
                style: TextStyle(
                  color: colors.textSecondary,
                  fontSize: CopelFontSize.fontSizeMd,
                ),
                child: dialog.content!,
              ),
            ),
          ),

          const SizedBox(height: CopelSpacings.spacingLg),

          // Fixed footer
          Padding(
            padding: const EdgeInsets.fromLTRB(
              CopelSpacings.spacingMd,
              0,
              CopelSpacings.spacingMd,
              CopelSpacings.spacingMd,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (dialog.footer != null) ...[
                  dialog.footer!,
                  const SizedBox(height: CopelSpacings.spacingSm),
                ],
                _DialogActions(dialog: dialog),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
