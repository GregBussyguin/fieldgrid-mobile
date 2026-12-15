import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelAddressCardVariant { navigation, selectable, selected, disabled }

class CopelAddressCard extends StatelessWidget {
  const CopelAddressCard._({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.variant,
    super.key,
    this.pendingText,
    this.pendingTextColor,
    this.isSelected = false,
    this.onTap,
    this.showBorder = true,
  });

  factory CopelAddressCard.navigation({
    required String title,
    required String subtitle,
    required String description,
    Key? key,
    String? pendingText,
    Color? pendingTextColor,
    VoidCallback? onTap,
    bool showBorder = true,
  }) {
    return CopelAddressCard._(
      key: key,
      title: title,
      subtitle: subtitle,
      description: description,
      pendingText: pendingText,
      pendingTextColor: pendingTextColor,
      variant: CopelAddressCardVariant.navigation,
      onTap: onTap,
      showBorder: showBorder,
    );
  }

  factory CopelAddressCard.selectable({
    required String title,
    required String subtitle,
    required String description,
    required bool isSelected,
    required VoidCallback onTap,
    Key? key,
    String? pendingText,
    Color? pendingTextColor,
    bool showBorder = true,
  }) {
    return CopelAddressCard._(
      key: key,
      title: title,
      subtitle: subtitle,
      description: description,
      pendingText: pendingText,
      pendingTextColor: pendingTextColor,
      variant: CopelAddressCardVariant.selectable,
      isSelected: isSelected,
      onTap: onTap,
      showBorder: showBorder,
    );
  }

  factory CopelAddressCard.selected({
    required String title,
    required String subtitle,
    required String description,
    Key? key,
    String? pendingText,
    Color? pendingTextColor,
    bool showBorder = true,
  }) {
    return CopelAddressCard._(
      key: key,
      title: title,
      subtitle: subtitle,
      description: description,
      pendingText: pendingText,
      pendingTextColor: pendingTextColor,
      variant: CopelAddressCardVariant.selected,
      isSelected: true,
      showBorder: showBorder,
    );
  }

  factory CopelAddressCard.disabled({
    required String title,
    required String subtitle,
    required String description,
    Key? key,
    String? pendingText,
    Color? pendingTextColor,
    bool showBorder = true,
  }) {
    return CopelAddressCard._(
      key: key,
      title: title,
      subtitle: subtitle,
      description: description,
      pendingText: pendingText,
      pendingTextColor: pendingTextColor,
      variant: CopelAddressCardVariant.disabled,
      showBorder: showBorder,
    );
  }

  final String title;
  final String subtitle;
  final String description;
  final String? pendingText;
  final Color? pendingTextColor;
  final CopelAddressCardVariant variant;
  final bool isSelected;
  final VoidCallback? onTap;
  final bool showBorder;

  bool get _isDisabled => variant == CopelAddressCardVariant.disabled;

  bool get _isSelectable => variant == CopelAddressCardVariant.selectable;

  bool get _isNavigation => variant == CopelAddressCardVariant.navigation;

  bool get _isSelectedVariant => variant == CopelAddressCardVariant.selected;

  bool get _showCheckbox => _isSelectable || _isDisabled;

  bool get _showRightIcons => _isNavigation || _isSelectedVariant;

  bool get _showCheckIcon => _showRightIcons && isSelected;

  bool get _showArrow => _showRightIcons && !_isDisabled;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    final borderColor = isSelected ? c.primaryAction : c.borderNeutral;

    final backgroundColor = isSelected && !showBorder
        ? c.primaryAction.withValues(alpha: 0.05)
        : c.pageSurface;

    return Opacity(
      opacity: _isDisabled ? 0.5 : 1,
      child: Material(
        child: InkWell(
          onTap: _isDisabled ? null : onTap,
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadius2xs,
          ),
          child: Container(
            padding: const EdgeInsets.all(CopelSpacings.spacingMd),
            decoration: BoxDecoration(
              border: showBorder
                  ? Border.all(
                      color: borderColor,
                      width: isSelected ? 1.5 : 1.0,
                    )
                  : null,
              borderRadius: BorderRadius.circular(
                CopelBorderRadius.borderRadius2xs,
              ),
              color: backgroundColor,
            ),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_showCheckbox) ...[
                    Center(
                      child: _Checkbox(
                        isSelected: isSelected,
                        selectedColor: c.primaryAction,
                        unselectedBorderColor: c.borderFilled,
                        isDisabled: _isDisabled,
                      ),
                    ),
                    const SizedBox(width: CopelSpacings.spacingMd),
                  ],

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CopelText.bodySemiBoldMd(text: title, context: context),
                        const SizedBox(height: CopelSpacings.spacingXs),
                        CopelText.bodyRegularSm(
                          text: subtitle,
                          context: context,
                        ),
                        if (pendingText != null) ...[
                          const SizedBox(height: CopelSpacings.spacingXs),
                          CopelText.bodyRegularSm(
                            text: pendingText!,
                            context: context,
                            color: pendingTextColor ?? c.borderError,
                          ),
                        ],
                        const SizedBox(height: CopelSpacings.spacingXs),
                        CopelText.bodyRegularSm(
                          text: description,
                          context: context,
                          color: c.textSecondary,
                        ),
                      ],
                    ),
                  ),

                  if (_showRightIcons) ...[
                    const SizedBox(width: CopelSpacings.spacingMd),

                    SizedBox(
                      width: CopelSizes.sizeLg,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (_showCheckIcon)
                            CopelIconsSvg.checkOkCirculo(
                              color: c.primaryAction,
                            )
                          else
                            const SizedBox.shrink(),

                          if (_showArrow)
                            CopelIconsSvg.flexaDireitaSeta(
                              color: c.primaryAction,
                            ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  const _Checkbox({
    required this.isSelected,
    required this.selectedColor,
    required this.unselectedBorderColor,
    this.isDisabled = false,
  });

  final bool isSelected;
  final Color selectedColor;
  final Color unselectedBorderColor;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(
      CopelBorderRadius.borderRadius2xs,
    );

    if (isSelected) {
      return Container(
        width: CopelSizes.sizeMd,
        height: CopelSizes.sizeMd,
        decoration: BoxDecoration(
          color: isDisabled
              ? selectedColor.withValues(alpha: 0.3)
              : selectedColor,
          borderRadius: borderRadius,
        ),
        child: const Icon(
          Icons.check,
          size: CopelSizes.sizeMd,
          color: Colors.white,
        ),
      );
    }

    return Container(
      width: CopelSizes.sizeMd,
      height: CopelSizes.sizeMd,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: borderRadius,
        border: Border.all(
          color: isDisabled
              ? unselectedBorderColor.withValues(alpha: 0.3)
              : unselectedBorderColor,
        ),
      ),
    );
  }
}
