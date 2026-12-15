import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelDataCard extends StatefulWidget {
  const CopelDataCard({
    this.icon,
    this.label,
    super.key,
    this.onTap,
    this.hasBorder = true,
    this.backgroundColor,
    this.iconBackgroundColor,
    this.borderColor,
    this.textColor,
    this.iconColor,
    this.initiallyExpanded = false,
    this.isExpandable = true,
    this.widgetList
  });

  final Widget? icon;
  final String? label;
  final VoidCallback? onTap;
  final bool hasBorder;

  final Color? backgroundColor;
  final Color? iconBackgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final Color? iconColor;

  final List<Widget>? widgetList;

  final bool initiallyExpanded;
  final bool isExpandable;

  @override
  State<CopelDataCard> createState() => _CopelDataCardState();
}

class _CopelDataCardState extends State<CopelDataCard> {
  late bool _isOpen;

  @override
  void initState() {
    super.initState();
    _isOpen = !widget.isExpandable || widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;
    final cardBorderColor = widget.borderColor ?? c.borderNeutral;
    final cardBackgroundColor = widget.backgroundColor ?? c.fieldSurface;

    return Container(
      padding: const EdgeInsets.all(CopelSpacings.spacingMd),
      decoration: BoxDecoration(
        color: cardBackgroundColor,
        borderRadius: BorderRadius.circular(
          CopelBorderRadius.borderRadius2xs,
        ),
        border: widget.hasBorder
            ? Border.all(
                color: cardBorderColor,
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.icon != null && widget.label != null) ...[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (widget.isExpandable) {
                setState(() {
                  _isOpen = !_isOpen;
                });
              }
              widget.onTap?.call();
            },
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: widget.iconBackgroundColor ?? c.lightBrandSurface,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: widget.iconColor != null
                          ? ColorFiltered(
                              colorFilter: ColorFilter.mode(
                                widget.iconColor!,
                                BlendMode.srcIn,
                              ),
                              child: widget.icon,
                            )
                          : widget.icon,
                    ),
                  ),
                ),
                const SizedBox(width: CopelSpacings.spacingMd),
                Expanded(
                  child: CopelText.headlineLg(
                    text: widget.label!,
                    context: context,
                    color: widget.textColor ?? c.textPrimary,
                  ),
                ),
                if (widget.isExpandable) ...[
                  const SizedBox(width: CopelSpacings.spacingMd),
                  if (_isOpen)
                    CopelIconsSvg.setaCima(
                      color: widget.iconColor ?? c.primaryAction,
                    )
                  else
                    CopelIconsSvg.setaBaixo(
                      color: widget.iconColor ?? c.primaryAction,
                    ),
                ],
              ],
            ),
          ),
          ],
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: Align(
              alignment: Alignment.topLeft,
              child: _isOpen
                  ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: widget.widgetList ?? [],
                  )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
          ),
        ],
      ),
    );
  }
}
