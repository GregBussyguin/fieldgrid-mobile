import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelTabVariant { pill, underline }

class CopelTabItem {
  const CopelTabItem({
    required this.label,
    this.icon,
    this.disabled = false,
    this.iconTrailing = false,
    this.key,
  });

  final String label;
  final Widget? icon;
  final bool disabled;
  final bool iconTrailing;
  final Key? key;
}

class CopelTabs extends StatelessWidget {
  const CopelTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChanged,
    this.variant = CopelTabVariant.pill,
    this.controller,
    super.key,
  });

  factory CopelTabs.pill({
    required List<CopelTabItem> tabs,
    required int selectedIndex,
    required ValueChanged<int> onTabChanged,
    Key? key,
  }) {
    return CopelTabs(
      key: key,
      tabs: tabs,
      selectedIndex: selectedIndex,
      onTabChanged: onTabChanged,
    );
  }

  factory CopelTabs.underline({
    required List<CopelTabItem> tabs,
    required int selectedIndex,
    required ValueChanged<int> onTabChanged,
    Key? key,
    TabController? controller,
  }) {
    return CopelTabs(
      key: key,
      tabs: tabs,
      selectedIndex: selectedIndex,
      onTabChanged: onTabChanged,
      variant: CopelTabVariant.underline,
      controller: controller,
    );
  }

  final List<CopelTabItem> tabs;
  final CopelTabVariant variant;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;
  final TabController? controller;

  void _handleTap(int index) {
    if (tabs[index].disabled) return;
    onTabChanged(index);
  }

  @override
  Widget build(BuildContext context) {
    if (variant == CopelTabVariant.pill) {
      return _PillTabBar(
        tabs: tabs,
        selectedIndex: selectedIndex,
        onTap: _handleTap,
      );
    }
    return _UnderlineTabBar(
      tabs: tabs,
      selectedIndex: selectedIndex,
      onTap: _handleTap,
      controller: controller,
    );
  }
}

class _PillTabBar extends StatelessWidget {
  const _PillTabBar({
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
  });

  final List<CopelTabItem> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    return Container(
      padding: const EdgeInsets.all(CopelSpacings.spacing2xs),
      decoration: BoxDecoration(
        color: c.fieldDisabledSurface,
        borderRadius: BorderRadius.circular(CopelBorderRadius.borderRadiusXs),
        border: Border.all(color: c.borderNeutral),
      ),
      child: Row(
        children: List.generate(tabs.length, (i) {
          final item = tabs[i];
          final isSelected = i == selectedIndex;

          return Expanded(
            child: GestureDetector(
              key: item.key,
              onTap: item.disabled ? null : () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                curve: Curves.easeOut,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  horizontal: CopelSpacings.spacingLg,
                  vertical: CopelSpacings.spacingSm,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? c.pageSurface
                      : c.pageSurface.withValues(alpha: 0),
                  borderRadius: BorderRadius.circular(
                    CopelBorderRadius.borderRadius2xs,
                  ),
                ),
                child: _TabContent(
                  item: item,
                  color: item.disabled ? c.textDisabled : c.textPrimary,
                  iconColor: item.disabled ? c.textDisabled : c.textPrimary,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _UnderlineTabBar extends StatelessWidget {
  const _UnderlineTabBar({
    required this.tabs,
    required this.selectedIndex,
    required this.onTap,
    this.controller,
  });

  final List<CopelTabItem> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final TabController? controller;

  Widget _buildRow(BuildContext context, double? animValue) {
    final c = context.copelColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(tabs.length, (i) {
            final item = tabs[i];

            final Color textColor;
            final Color borderColor;

            if (item.disabled) {
              textColor = c.textDisabled;
              borderColor = c.borderNeutral;
            } else if (animValue != null) {
              final weight = (1.0 - (animValue - i).abs()).clamp(0.0, 1.0);
              textColor = Color.lerp(c.textPrimary, c.primaryAction, weight)!;
              borderColor = Color.lerp(
                c.borderNeutral,
                c.primaryAction,
                weight,
              )!;
            } else {
              final isSelected = i == selectedIndex;
              textColor = isSelected ? c.primaryAction : c.textPrimary;
              borderColor = isSelected ? c.primaryAction : c.borderNeutral;
            }

            return Expanded(
              child: GestureDetector(
                key: item.key,
                onTap: item.disabled ? null : () => onTap(i),
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 2,
                        color: borderColor,
                      ),
                    ),
                  ),
                  child: _TabContent(
                    item: item,
                    color: textColor,
                    iconColor: textColor,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (controller != null) {
      return AnimatedBuilder(
        animation: controller!.animation!,
        builder: (context, _) =>
            _buildRow(context, controller!.animation!.value),
      );
    }
    return _buildRow(context, null);
  }
}

class _TabContent extends StatelessWidget {
  const _TabContent({
    required this.item,
    required this.color,
    required this.iconColor,
  });

  final CopelTabItem item;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (item.icon != null && !item.iconTrailing) ...[
          SizedBox(
            width: CopelSizes.sizeSm,
            height: CopelSizes.sizeSm,
            child: item.icon,
          ),
          const SizedBox(width: CopelSizes.size2xs),
        ],
        Flexible(
          child: CopelText.bodyRegularMd(
            text: item.label,
            context: context,
            color: color,
            maxLines: 1,
            overflowText: true,
          ),
        ),
        if (item.icon != null && item.iconTrailing) ...[
          const SizedBox(width: CopelSizes.size2xs),
          SizedBox(
            width: CopelSizes.sizeSm,
            height: CopelSizes.sizeSm,
            child: item.icon,
          ),
        ],
      ],
    );
  }
}
