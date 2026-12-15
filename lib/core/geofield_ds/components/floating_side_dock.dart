import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';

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
    final colors = context.copelColors;
    const borderRadius = BorderRadius.only(
      topRight: Radius.circular(CopelBorderRadius.borderRadiusSm),
      bottomRight: Radius.circular(CopelBorderRadius.borderRadiusSm),
    );

    return Positioned(
      top: widget.topOffset,
      left: CopelDimens.dimension0,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Painel Expandível com os itens do DS
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            width: _isExpanded ? 220.0 : CopelDimens.dimension0,
            decoration: BoxDecoration(
              color: colors.pageSurface,
              borderRadius: borderRadius,
              boxShadow: [
                BoxShadow(
                  color: colors.borderNeutral.withValues(alpha: 0.3),
                  blurRadius: CopelDimens.dimension8,
                  offset: const Offset(
                    CopelDimens.dimension2,
                    CopelDimens.dimension2,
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
                    const SizedBox(height: CopelSpacings.spacingXs),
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
                              horizontal: CopelSpacings.spacingSm,
                              vertical: CopelSpacings.spacingXs,
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: CopelSizes.sizeLg,
                                  height: CopelSizes.sizeLg,
                                  child: item.icon,
                                ),
                                const SizedBox(width: CopelSpacings.spacingSm),
                                Expanded(
                                  child: CopelText.bodyMediumMd(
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
                    const SizedBox(height: CopelSpacings.spacingXs),
                  ],
                ),
              ),
            ),
          ),

          // 2. Botão de Pílula (Handle de Abrir/Fechar com Ícones SVG da Copel)
          Material(
            elevation: 4,
            borderRadius: borderRadius,
            color: colors.pageSurface,
            child: InkWell(
              onTap: _toggleExpand,
              borderRadius: borderRadius,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: CopelSpacings.spacingSm,
                  horizontal: CopelSpacings.spacing2xs,
                ),
                child: _isExpanded
                    ? CopelIconsSvg.caretEsquerda(color: colors.primaryAction)
                    : CopelIconsSvg.caretDireita(color: colors.primaryAction),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
