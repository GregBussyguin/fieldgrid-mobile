import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelIconAccordion extends StatefulWidget {
  const CopelIconAccordion({
    required this.title,
    required this.content,
    this.icon,
    this.listView,
    this.isSubItem = false,
    this.onTap,
    super.key,
  });

  final String title;
  final String content;
  final Widget? icon;
  final Widget? listView;
  final bool isSubItem;
  final VoidCallback? onTap;

  @override
  State<CopelIconAccordion> createState() => _CopelIconAccordionState();
}

class _CopelIconAccordionState extends State<CopelIconAccordion> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() => _isOpen = !_isOpen);
        widget.onTap?.call();
      },
      child: Container(
        color: context.copelColors.fieldSurface,
        padding: EdgeInsets.symmetric(
          vertical: CopelSpacings.spacingSm,
          horizontal: widget.isSubItem ? 0 : CopelSpacings.spacingLg,
        ),
        child: Column(
          children: [
            Row(
              children: [
                SizedBox(
                  height: CopelSizes.size3xl,
                  width: CopelSizes.size3xl,
                  child: Center(
                    child: SizedBox(
                      height: CopelSizes.sizeXl,
                      width: CopelSizes.sizeXl,
                      child: ColorFiltered(
                        colorFilter: const ColorFilter.mode(
                          Color.fromARGB(255, 3, 3, 3),
                          BlendMode.srcIn,
                        ),
                        child: widget.icon,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: CopelSpacings.spacingXs),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CopelText.bodyMediumMd(
                        text: widget.title,
                        context: context,
                        color: context.copelColors.textPrimary,
                      ),
                      const SizedBox(height: CopelSpacings.spacing2xs),
                      CopelText.bodyRegularSm(
                        text: widget.content,
                        context: context,
                        color: context.copelColors.textTertiary,
                      ),
                    ],
                  ),
                ),
                if (!widget.isSubItem)
                  _isOpen
                      ? CopelIconsSvg.setaCima()
                      : CopelIconsSvg.setaBaixo(),
                if (widget.isSubItem) CopelIconsSvg.setaDireita(),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: SizedBox(
                height: _isOpen ? null : 0,
                child: widget.listView,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
