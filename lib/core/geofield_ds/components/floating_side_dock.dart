import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';

class SideDockItem {
  final Widget icon;
  final String label;
  final VoidCallback onTap;

  const SideDockItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}

class FloatingSideDock extends StatefulWidget {
  final List<SideDockItem> items;
  final double topOffset;

  const FloatingSideDock({
    super.key,
    required this.items,
    this.topOffset = 120.0,
  });

  @override
  State<FloatingSideDock> createState() => _FloatingSideDockState();
}

class _FloatingSideDockState extends State<FloatingSideDock> {
  bool _isExpanded = false;

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.fieldColors;
    const borderRadius = BorderRadius.only(
      topRight: Radius.circular(FieldBorderRadius.borderRadiusSm),
      bottomRight: Radius.circular(FieldBorderRadius.borderRadiusSm),
    );

    return Positioned(
      top: widget.topOffset,
      left: FieldDimens.dimension0,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Painel Expandível com os itens do DS
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: _isExpanded ? 220.0 : FieldDimens.dimension0,
            decoration: BoxDecoration(
              color: colors.pageSurface,
              borderRadius: borderRadius,
              boxShadow: [
                BoxShadow(
                  color: colors.borderNeutral.withValues(alpha: 0.3),
                  blurRadius: FieldDimens.dimension8,
                  offset: const Offset(
                    FieldDimens.dimension2,
                    FieldDimens.dimension2,
                  ),
                ),
              ],
            ),
            clipBehavior: Clip.hardEdge,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 220.0,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: FieldSpacings.spacingXs),
                    ...widget.items.map(
                      (item) => Material(
                        type: MaterialType.transparency,
                        child: InkWell(
                          onTap: () {
                            _toggleExpand();
                            item.onTap();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: FieldSpacings.spacingSm,
                              vertical: FieldSpacings.spacingXs,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: FieldSizes.sizeLg,
                                  height: FieldSizes.sizeLg,
                                  child: item.icon,
                                ),
                                const SizedBox(width: FieldSpacings.spacingSm),
                                Expanded(
                                  child: FieldText.bodyMediumMd(
                                    text: item.label,
                                    context: context,
                                    color: colors.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: FieldSpacings.spacingXs),
                  ],
                ),
              ),
            ),
          ),

          // 2. Botão de Pílula (Handle de Abrir/Fechar com Ícones SVG)
          Material(
            elevation: 4,
            borderRadius: borderRadius,
            color: colors.pageSurface,
            child: InkWell(
              onTap: _toggleExpand,
              borderRadius: borderRadius,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: FieldSpacings.spacingSm,
                  horizontal: FieldSpacings.spacing2xs,
                ),
                child: _isExpanded
                    ? FieldIconsSvg.caretEsquerda(color: colors.primaryAction)
                    : FieldIconsSvg.caretDireita(color: colors.primaryAction),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
