import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum _CopelButtonVariant { primary, secondary, tertiary }

/// Botão do Copel Design System com suporte a três variantes, dois tamanhos,
/// estados de loading, destrutivo e complementar.
///
/// **Factories disponíveis:**
/// - [CopelButtons.primary] — ação principal (fundo sólido).
/// - [CopelButtons.secondary] — ação secundária (borda + fundo transparente).
/// - [CopelButtons.tertiary] — ação terciária (apenas texto).
/// - [CopelButtons.iconPrimary] / [CopelButtons.iconSecondary] /
///   [CopelButtons.iconTertiary] — versão somente ícone (circular).
///
/// **Parâmetros comuns:**
/// - `label` — texto exibido no botão.
/// - `onPressed` — `null` desabilita o botão automaticamente.
/// - `leadingIcon` / `trailingIcon` — ícones opcionais antes/após o label.
/// - `isPill` — borda totalmente arredondada.
/// - `isSmall` — padding vertical reduzido (12 px vs 16 px).
/// - `isDestructive` — paleta de cores de ação destrutiva.
/// - `isComplementary` — paleta de cores complementar.
/// - `isLoading` — exibe spinner e bloqueia `onPressed`.
/// - `foregroundColor` / `backgroundColor` — sobrescrevem a cor padrão do
///   variant (disponíveis em `CopelButtons.primary`).
///
/// **Exemplo:**
/// ```dart
/// CopelButtons.primary(
///   label: 'Salvar',
///   leadingIcon: Icon(Icons.save),
///   onPressed: () {},
/// )
/// ```
class CopelButtons extends StatefulWidget {
  const CopelButtons._({
    required this._variant,
    super.key,
    this.label,
    this.onPressed,
    this.isPill = false,
    this.isSmall = true,
    this.isIconButton = false,
    this.leadingIcon,
    this.trailingIcon,
    this.isDestructive = false,
    this.isLoading = false,
    this.isComplementary = false,
    this.foregroundColor,
    this.pressedForegroundColor,
    this.backgroundColor,
  });

  factory CopelButtons.primary({
    required String label,
    Key? key,
    VoidCallback? onPressed,
    Widget? leadingIcon,
    bool isSmall = true,
    Widget? trailingIcon,
    bool isDestructive = false,
    bool isPill = false,
    bool isLoading = false,
    Color? foregroundColor,
    Color? backgroundColor,
  }) => CopelButtons._(
    key: key,
    label: label,
    onPressed: onPressed,
    variant: _CopelButtonVariant.primary,
    leadingIcon: leadingIcon,
    isSmall: isSmall,
    isPill: isPill,
    trailingIcon: trailingIcon,
    isDestructive: isDestructive,
    isLoading: isLoading,
    foregroundColor: foregroundColor,
    backgroundColor: backgroundColor,
  );

  factory CopelButtons.secondary({
    required String label,
    Key? key,
    VoidCallback? onPressed,
    bool isPill = false,
    bool isSmall = true,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool isDestructive = false,
    bool isLoading = false,
    bool isComplementary = false,
  }) => CopelButtons._(
    key: key,
    label: label,
    onPressed: onPressed,
    variant: _CopelButtonVariant.secondary,
    isPill: isPill,
    isSmall: isSmall,
    leadingIcon: leadingIcon,
    trailingIcon: trailingIcon,
    isDestructive: isDestructive,
    isLoading: isLoading,
    isComplementary: isComplementary,
  );

  factory CopelButtons.tertiary({
    required String label,
    Key? key,
    VoidCallback? onPressed,
    bool isSmall = true,
    bool isPill = false,
    Widget? leadingIcon,
    Widget? trailingIcon,
    bool isDestructive = false,
    bool isLoading = false,
    bool isComplementary = false,
    Color? foregroundColor,
    Color? pressedForegroundColor,
  }) => CopelButtons._(
    key: key,
    label: label,
    onPressed: onPressed,
    isSmall: isSmall,
    isPill: isPill,
    variant: _CopelButtonVariant.tertiary,
    leadingIcon: leadingIcon,
    trailingIcon: trailingIcon,
    isDestructive: isDestructive,
    isLoading: isLoading,
    isComplementary: isComplementary,
    foregroundColor: foregroundColor,
    pressedForegroundColor: pressedForegroundColor,
  );

  factory CopelButtons.iconPrimary({
    required Widget icon,
    Key? key,
    VoidCallback? onPressed,
    bool isSmall = true,
    bool isDestructive = false,
    bool isLoading = false,
  }) => CopelButtons._(
    key: key,
    onPressed: onPressed,
    variant: _CopelButtonVariant.primary,
    leadingIcon: icon,
    isSmall: isSmall,
    isIconButton: true,
    isDestructive: isDestructive,
    isPill: true,
    isLoading: isLoading,
  );

  factory CopelButtons.iconSecondary({
    required Widget icon,
    Key? key,
    VoidCallback? onPressed,
    bool isSmall = true,
    bool isDestructive = false,
    bool isLoading = false,
  }) => CopelButtons._(
    key: key,
    onPressed: onPressed,
    variant: _CopelButtonVariant.secondary,
    leadingIcon: icon,
    isSmall: isSmall,
    isIconButton: true,
    isDestructive: isDestructive,
    isPill: true,
    isLoading: isLoading,
  );

  factory CopelButtons.iconTertiary({
    required Widget icon,
    Key? key,
    VoidCallback? onPressed,
    bool isSmall = true,
    bool isDestructive = false,
    bool isLoading = false,
  }) => CopelButtons._(
    key: key,
    onPressed: onPressed,
    variant: _CopelButtonVariant.tertiary,
    leadingIcon: icon,
    isSmall: isSmall,
    isIconButton: true,
    isDestructive: isDestructive,
    isPill: true,
    isLoading: isLoading,
  );
  final String? label;
  final VoidCallback? onPressed;
  final _CopelButtonVariant _variant;
  final bool isPill;
  final bool isSmall;
  final bool isIconButton;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final bool isDestructive;
  final bool isLoading;
  final bool isComplementary;
  final Color? foregroundColor;
  final Color? pressedForegroundColor;
  final Color? backgroundColor;

  @override
  State<CopelButtons> createState() => _CopelButtonsState();
}

class _CopelButtonsState extends State<CopelButtons> {
  final _statesController = WidgetStatesController();

  @override
  void dispose() {
    _statesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    final isDisabled = widget.onPressed == null;
    final baseColor =
        widget.foregroundColor ??
        _getTextColor(colors, isDisabled, widget.isLoading);

    return ElevatedButton(
      onPressed: widget.isLoading ? null : widget.onPressed,
      statesController: _statesController,
      style: _getButtonStyle(colors, context, widget.isLoading),
      child: Builder(
        builder: (innerContext) {
          final contentColor = IconTheme.of(innerContext).color ?? baseColor;

          Widget content;
          if (widget.isLoading) {
            content = SizedBox(
              width: CopelSizes.sizeLg,
              height: CopelSizes.sizeLg,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(contentColor),
              ),
            );
          } else if (widget.isIconButton) {
            content = ColorFiltered(
              colorFilter: ColorFilter.mode(contentColor, BlendMode.srcIn),
              child: widget.leadingIcon,
            );
          } else {
            content = Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: CopelSpacings.spacingXs,
              children: [
                if (widget.leadingIcon != null)
                  ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      contentColor,
                      BlendMode.srcIn,
                    ),
                    child: widget.leadingIcon,
                  ),
                Flexible(
                  child: CopelText.buttonLg(
                    text: widget.label!,
                    context: context,
                    color: contentColor,
                    textAlign: TextAlign.center,
                    isBold: false,
                    isMedium: true,
                  ),
                ),
                if (widget.trailingIcon != null)
                  ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      contentColor,
                      BlendMode.srcIn,
                    ),
                    child: widget.trailingIcon,
                  ),
              ],
            );
          }

          return IconTheme.merge(
            data: const IconThemeData(size: CopelSizes.sizeLg),
            child: content,
          );
        },
      ),
    );
  }

  ButtonStyle _getButtonStyle(
    CopelColors colors,
    BuildContext context,
    bool isLoading,
  ) {
    return ButtonStyle(
      elevation: WidgetStateProperty.all(0),
      minimumSize: widget.isIconButton
          ? WidgetStateProperty.all(Size.zero)
          : null,
      tapTargetSize: widget.isIconButton
          ? MaterialTapTargetSize.shrinkWrap
          : null,
      padding: WidgetStateProperty.all(
        widget.isIconButton
            ? const EdgeInsets.all(CopelSpacings.spacingXs)
            : EdgeInsets.symmetric(
                horizontal: CopelSpacings.spacingLg,
                vertical: widget.isSmall
                    ? CopelSpacings.spacingSm
                    : CopelSpacings.spacingMd,
              ),
      ),
      shape: WidgetStateProperty.resolveWith((states) {
        final isDisabled = states.contains(WidgetState.disabled);
        final borderRadius = BorderRadius.circular(
          widget.isPill
              ? CopelBorderRadius.borderRadiusFull
              : CopelBorderRadius.borderRadius2xs,
        );
        if (widget.isIconButton) return const CircleBorder();

        final needsBorder = widget._variant == _CopelButtonVariant.secondary;
        if (!needsBorder) {
          return RoundedRectangleBorder(borderRadius: borderRadius);
        }

        final borderColor = isDisabled
            ? colors.buttonDisabledText
            : widget.isDestructive
            ? colors.buttonTertiaryDestructiveText
            : widget.isComplementary
            ? colors.buttonComplementarySecondaryText
            : colors.buttonSecondaryText;

        return RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(color: borderColor),
        );
      }),
      foregroundColor: WidgetStateProperty.resolveWith((states) {
        final isPressed = states.contains(WidgetState.pressed);
        final isHovered = states.contains(WidgetState.hovered);
        final baseColor = _getTextColor(
          colors,
          states.contains(WidgetState.disabled),
          isLoading,
        );

        if (isPressed) {
          if (widget.pressedForegroundColor != null) {
            return widget.pressedForegroundColor;
          }
          if (widget.foregroundColor != null) {
            return widget.foregroundColor;
          }
          if (widget.isDestructive) {
            return widget._variant == _CopelButtonVariant.primary
                ? null
                : colors.buttonTertiaryDestructiveTextHover;
          }
          if (widget.isComplementary) {
            return widget._variant == _CopelButtonVariant.primary
                ? null
                : colors.buttonComplementaryTertiaryTextHover;
          }

          return switch (widget._variant) {
            _CopelButtonVariant.primary => colors.buttonIconPrimaryHover,
            _CopelButtonVariant.secondary => colors.buttonSecondaryTextHover,
            _CopelButtonVariant.tertiary => colors.buttonTertiaryTextHover,
          };
        }

        if (isHovered) {
          if (widget.foregroundColor != null) {
            return widget.foregroundColor;
          }
          if (widget.isDestructive) {
            return widget._variant == _CopelButtonVariant.primary
                ? null
                : colors.buttonTertiaryDestructiveTextHover;
          }
          if (widget.isComplementary) {
            return widget._variant == _CopelButtonVariant.primary
                ? null
                : colors.buttonComplementaryTertiaryTextHover;
          }

          return switch (widget._variant) {
            _CopelButtonVariant.primary => colors.buttonIconPrimaryHover,
            _CopelButtonVariant.secondary => colors.buttonSecondaryTextHover,
            _CopelButtonVariant.tertiary => colors.buttonTertiaryTextHover,
          };
        }

        return baseColor;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        final isStateDisabled = states.contains(WidgetState.disabled);
        final isHovered = states.contains(WidgetState.hovered);

        if (widget.backgroundColor != null) return widget.backgroundColor;

        if (isStateDisabled && !isLoading) return colors.fieldDisabledSurface;

        if (widget.isDestructive) {
          return switch (widget._variant) {
            _CopelButtonVariant.primary => colors.buttonPrimaryDestructiveBg,
            _CopelButtonVariant.secondary =>
              colors.buttonSecondaryDestructiveBg,
            _CopelButtonVariant.tertiary => colors.transparentSurface,
          };
        }

        if (widget.isComplementary) {
          return switch (widget._variant) {
            _CopelButtonVariant.primary => colors.transparentSurface,
            _CopelButtonVariant.secondary =>
              isHovered
                  ? colors.buttonComplementaryPrimaryBgHover
                  : colors.buttonComplementarySecondaryBgHover,
            _CopelButtonVariant.tertiary => colors.transparentSurface,
          };
        }

        return switch (widget._variant) {
          _CopelButtonVariant.primary =>
            isHovered ? colors.primaryActionHover : colors.buttonPrimaryBg,
          _CopelButtonVariant.secondary =>
            isHovered ? colors.buttonSecondaryBgHover : colors.pageSurface,
          _CopelButtonVariant.tertiary => colors.transparentSurface,
        };
      }),
      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (isLoading) return null;
        if (widget.backgroundColor != null) return null;

        final isPressed = states.contains(WidgetState.pressed);
        final isHovered = states.contains(WidgetState.hovered);

        if (isPressed) {
          if (widget.isDestructive) {
            return widget._variant == _CopelButtonVariant.primary
                ? colors.buttonPrimaryDestructiveBgHover
                : colors.buttonPrimaryDestructiveBg;
          }
          if (widget.isComplementary) {
            return colors.buttonComplementaryPrimaryBgHover;
          }
          return switch (widget._variant) {
            _CopelButtonVariant.primary => colors.buttonPrimaryBgHover,
            _CopelButtonVariant.secondary => colors.buttonSecondaryBgHover,
            _CopelButtonVariant.tertiary => colors.buttonSecondaryBgHover,
          };
        }

        if (isHovered) {
          switch (widget._variant) {
            case _CopelButtonVariant.primary:
              return Colors.transparent;
            case _CopelButtonVariant.secondary:
              if (widget.isDestructive) {
                return colors.buttonSecondaryDestructiveBgHover;
              }
              return null;
            case _CopelButtonVariant.tertiary:
              if (widget.isComplementary) {
                return colors.buttonComplementarySecondaryBgHover;
              }
              if (widget.isDestructive) {
                return colors.buttonPrimaryDestructiveBgHover;
              }
              return colors.buttonSecondaryBgHover;
          }
        }

        return null;
      }),
    );
  }

  Color _getTextColor(CopelColors colors, bool isDisabled, bool isLoading) {
    if (widget.foregroundColor != null) return widget.foregroundColor!;
    if (isDisabled && !isLoading) return colors.buttonDisabledText;

    if (widget.isComplementary) {
      return switch (widget._variant) {
        _CopelButtonVariant.primary => Colors.transparent,
        _CopelButtonVariant.secondary =>
          colors.buttonComplementarySecondaryText,
        _CopelButtonVariant.tertiary => colors.buttonComplementaryTertiaryText,
      };
    }

    if (widget.isDestructive) {
      return widget._variant == _CopelButtonVariant.primary
          ? colors.buttonIconPrimaryHover
          : colors.buttonTertiaryDestructiveText;
    }

    return widget._variant == _CopelButtonVariant.primary
        ? colors.buttonIconPrimaryHover
        : colors.buttonSecondaryText;
  }
}
