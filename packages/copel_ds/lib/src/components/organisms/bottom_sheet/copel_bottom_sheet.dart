import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Variantes do [CopelBottomSheet] conforme padrão visual.
enum CopelBottomSheetVariant { standard, image }

/// Bottom Sheet modal padronizado do Copel Design System.
///
/// Segue a mesma identidade visual do CopelDialog, mas ancorado na base da
/// tela.
///
/// **Uso — variante padrão:**
/// ```dart
/// CopelBottomSheet.standard(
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
/// CopelBottomSheet.image(
///   imageWidget: Image.network('https://...', fit: BoxFit.cover),
///   title: 'Título',
///   primaryLabel: 'Salvar',
///   onPrimary: () {},
/// ).show(context);
/// ```
class CopelBottomSheet extends StatelessWidget {
  const CopelBottomSheet._({
    required this._variant,
    super.key,
    this.title,
    this.description,
    this.imageWidget,
    this.primaryLabel,
    this.secondaryLabel,
    this.tertiaryLabel,
    this.widgetList,
    this.onPrimary,
    this.onSecondary,
    this.onTertiary,
    this.canClose = true,
    this.onClose,
    this.barrierDismissible = true,
  });

  /// Variante padrão: título + descrição + botões.
  factory CopelBottomSheet.standard({
    String? title,
    String? description,
    String? primaryLabel,
    String? secondaryLabel,
    String? tertiaryLabel,
    VoidCallback? onPrimary,
    VoidCallback? onSecondary,
    VoidCallback? onTertiary,
    List<Widget>? widgetList,
    bool canClose = true,
    VoidCallback? onClose,
    bool barrierDismissible = true,
    Key? key,
  }) => CopelBottomSheet._(
    key: key,
    variant: CopelBottomSheetVariant.standard,
    title: title,
    description: description,
    primaryLabel: primaryLabel,
    secondaryLabel: secondaryLabel,
    tertiaryLabel: tertiaryLabel,
    widgetList: widgetList,
    onPrimary: onPrimary,
    onSecondary: onSecondary,
    onTertiary: onTertiary,
    canClose: canClose,
    onClose: onClose,
    barrierDismissible: barrierDismissible,
  );

  /// Variante com imagem de topo (full-bleed) e botão de fechar flutuante.
  factory CopelBottomSheet.image({
    required Widget imageWidget,
    String? title,
    String? description,
    String? primaryLabel,
    String? secondaryLabel,
    String? tertiaryLabel,
    VoidCallback? onPrimary,
    VoidCallback? onSecondary,
    VoidCallback? onTertiary,
    bool canClose = true,
    VoidCallback? onClose,
    bool barrierDismissible = true,
    Key? key,
  }) => CopelBottomSheet._(
    key: key,
    variant: CopelBottomSheetVariant.image,
    imageWidget: imageWidget,
    title: title,
    description: description,
    primaryLabel: primaryLabel,
    secondaryLabel: secondaryLabel,
    tertiaryLabel: tertiaryLabel,
    onPrimary: onPrimary,
    onSecondary: onSecondary,
    onTertiary: onTertiary,
    canClose: canClose,
    onClose: onClose,
    barrierDismissible: barrierDismissible,
  );

  final CopelBottomSheetVariant _variant;
  final String? title;
  final String? description;
  final Widget? imageWidget;
  final String? primaryLabel;
  final String? secondaryLabel;
  final String? tertiaryLabel;
  final List<Widget>? widgetList;
  final VoidCallback? onPrimary;
  final VoidCallback? onSecondary;
  final VoidCallback? onTertiary;
  final bool canClose;
  final VoidCallback? onClose;
  final bool barrierDismissible;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.pageSurface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(CopelBorderRadius.borderRadiusMd),
          topRight: Radius.circular(CopelBorderRadius.borderRadiusMd),
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: SafeArea(
        child: PopScope(
          canPop: canClose,
          child: switch (_variant) {
            CopelBottomSheetVariant.standard => _StandardBody(
              bottomSheet: this,
            ),
            CopelBottomSheetVariant.image => _ImageBody(bottomSheet: this),
          },
        ),
      ),
    );
  }

  /// Exibe o bottom sheet e aguarda o resultado.
  Future<T?> show<T>(BuildContext context) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: barrierDismissible,
      enableDrag: canClose,
      isScrollControlled: true,
      backgroundColor:
          Colors.transparent, // Permite que a decoração do container apareça
      builder: (_) => this,
    );
  }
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

class _BottomSheetActions extends StatelessWidget {
  const _BottomSheetActions({required this.bottomSheet});

  final CopelBottomSheet bottomSheet;

  @override
  Widget build(BuildContext context) {
    if (bottomSheet.primaryLabel == null &&
        bottomSheet.secondaryLabel == null &&
        bottomSheet.tertiaryLabel == null) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (bottomSheet.secondaryLabel != null)
          CopelButtons.secondary(
            label: bottomSheet.secondaryLabel!,
            onPressed: bottomSheet.onSecondary,
          ),
        if (bottomSheet.primaryLabel != null) ...[
          if (bottomSheet.secondaryLabel != null)
            const SizedBox(height: CopelSpacings.spacingSm),
          CopelButtons.primary(
            label: bottomSheet.primaryLabel!,
            onPressed: bottomSheet.onPrimary,
          ),
        ],
        if (bottomSheet.tertiaryLabel != null) ...[
          const SizedBox(height: CopelSpacings.spacingSm),
          CopelButtons.tertiary(
            label: bottomSheet.tertiaryLabel!,
            onPressed: bottomSheet.onTertiary,
          ),
        ],
      ],
    );
  }
}

// ─── Standard variant ────────────────────────────────────────────────────────

class _StandardBody extends StatelessWidget {
  const _StandardBody({required this.bottomSheet});

  final CopelBottomSheet bottomSheet;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Padding(
      padding: const EdgeInsets.all(CopelSpacings.spacingMd),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (bottomSheet.title != null)
                  Expanded(
                    child: CopelText.headlineLg(
                      text: bottomSheet.title!,
                      context: context,
                    ),
                  )
                else
                  const Spacer(),
                if (bottomSheet.canClose) ...[
                  const SizedBox(width: CopelSpacings.spacingXs),
                  _CloseButton(onClose: bottomSheet.onClose),
                ],
              ],
            ),
            if (bottomSheet.description != null) ...[
              const SizedBox(height: CopelSpacings.spacingXs),
              CopelText.bodyRegularSm(
                text: bottomSheet.description!,
                context: context,
                color: colors.textSecondary,
              ),
            ],
        
            if (bottomSheet.widgetList != null) ...[
              const SizedBox(height: CopelSpacings.spacingMd),
              ...bottomSheet.widgetList!,
            ],
        
            if (bottomSheet.primaryLabel != null ||
                bottomSheet.secondaryLabel != null ||
                bottomSheet.tertiaryLabel != null) ...[
              const SizedBox(height: CopelSpacings.spacingLg),
              _BottomSheetActions(bottomSheet: bottomSheet),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── Image variant ───────────────────────────────────────────────────────────

class _ImageBody extends StatelessWidget {
  const _ImageBody({required this.bottomSheet});

  final CopelBottomSheet bottomSheet;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            AspectRatio(aspectRatio: 16 / 9, child: bottomSheet.imageWidget),
            if (bottomSheet.canClose)
              Positioned(
                top: CopelSpacings.spacingSm,
                right: CopelSpacings.spacingSm,
                child: _CloseButton(
                  onClose: bottomSheet.onClose,
                  elevated: true,
                ),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(CopelSpacings.spacingMd),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (bottomSheet.title != null)
                CopelText.headlineLg(
                  text: bottomSheet.title!,
                  context: context,
                ),
              if (bottomSheet.description != null) ...[
                const SizedBox(height: CopelSpacings.spacingXs),
                CopelText.bodyRegularMd(
                  text: bottomSheet.description!,
                  context: context,
                  color: colors.textSecondary,
                ),
              ],
              if (bottomSheet.primaryLabel != null ||
                  bottomSheet.secondaryLabel != null ||
                  bottomSheet.tertiaryLabel != null) ...[
                const SizedBox(height: CopelSpacings.spacingLg),
                _BottomSheetActions(bottomSheet: bottomSheet),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
