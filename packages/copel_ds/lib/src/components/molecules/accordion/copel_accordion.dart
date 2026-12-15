import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelAccordionType { standard, hover }

class CopelAccordion extends StatefulWidget {
  const CopelAccordion._({
    required this.title,
    required this.content,
    required this.showDivider,
    required this.type,
    this.onExpansionChanged,
    super.key,
  });

  factory CopelAccordion.standard({
    required String title,
    required Widget content,
    bool? showDivider = true,
    ValueChanged<bool>? onExpansionChanged,
    Key? key,
  }) => CopelAccordion._(
    key: key,
    title: title,
    content: content,
    showDivider: showDivider,
    type: CopelAccordionType.standard,
    onExpansionChanged: onExpansionChanged,
  );

  factory CopelAccordion.hover({
    required String title,
    required Widget content,
    bool? showDivider = true,
    ValueChanged<bool>? onExpansionChanged,
    Key? key,
  }) => CopelAccordion._(
    key: key,
    title: title,
    content: content,
    showDivider: showDivider,
    type: CopelAccordionType.hover,
    onExpansionChanged: onExpansionChanged,
  );

  final String title;
  final Widget content;
  final CopelAccordionType type;
  final bool? showDivider;
  final ValueChanged<bool>? onExpansionChanged;

  @override
  State<CopelAccordion> createState() => _CopelAccordionState();
}

class _CopelAccordionState extends State<CopelAccordion> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() => _isOpen = !_isOpen);
            widget.onExpansionChanged?.call(_isOpen);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: CopelSpacings.spacingMd,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: widget.type == CopelAccordionType.hover
                      ? CopelText.bodySemiBoldUnderMd(
                          text: widget.title,
                          context: context,
                        )
                      : CopelText.bodySemiBoldMd(
                          text: widget.title,
                          context: context,
                        ),
                ),
                if (_isOpen)
                  CopelIconsSvg.setaCima()
                else
                  CopelIconsSvg.setaBaixo(),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              height: _isOpen ? null : 0,
              child: Padding(
                padding: const EdgeInsets.only(
                  bottom: CopelSpacings.spacingMd,
                ),
                child: widget.content,
              ),
            ),
          ),
        ),
        if (widget.showDivider ?? true)
          const CopelDivider(size: CopelDividerSize.medium),
      ],
    );
  }
}
