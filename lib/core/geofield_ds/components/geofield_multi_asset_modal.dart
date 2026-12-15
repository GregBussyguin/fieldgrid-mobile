import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';

class GeofieldAssetTabItem {
  final String title;
  final IconData? icon;
  final Color? badgeColor;
  final Widget content;

  const GeofieldAssetTabItem({
    required this.title,
    required this.content,
    this.icon,
    this.badgeColor,
  });
}

class GeofieldMultiAssetModal extends StatelessWidget {
  final List<GeofieldAssetTabItem> items;
  final int initialIndex;

  const GeofieldMultiAssetModal({
    super.key,
    required this.items,
    this.initialIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return DefaultTabController(
      length: items.length,
      initialIndex: initialIndex.clamp(0, items.length - 1),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: context.fieldColors.borderLight,
                  width: 1.0,
                ),
              ),
            ),
            child: TabBar(
              isScrollable: items.length > 2,
              labelColor: context.fieldColors.primaryAction,
              unselectedLabelColor: context.fieldColors.textSecondary,
              indicatorColor: context.fieldColors.primaryAction,
              indicatorWeight: 3.0,
              padding: const EdgeInsets.symmetric(horizontal: FieldSpacings.spacingXs),
              tabs: items.map((item) {
                return Tab(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (item.badgeColor != null) ...[
                        Container(
                          width: FieldSizes.size2xs,
                          height: FieldSizes.size2xs,
                          decoration: BoxDecoration(
                            color: item.badgeColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: FieldSpacings.spacingXs),
                      ],
                      if (item.icon != null) ...[
                        Icon(
                          item.icon,
                          size: FieldSizes.sizeSm,
                          color: context.fieldColors.textPrimary,
                        ),
                        const SizedBox(width: FieldSpacings.spacingXs),
                      ],
                      FieldText.bodyMediumMd(
                        text: item.title,
                        context: context,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: math.min(
                380.0,
                MediaQuery.of(context).size.height * 0.42,
              ),
            ),
            child: TabBarView(
              children: items.map((item) => item.content).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
