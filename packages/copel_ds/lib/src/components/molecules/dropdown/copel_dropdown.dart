import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum CopelDropdownVariant { single, multiCheckbox, multiChips }

class CopelDropdown<T> extends StatefulWidget {
  const CopelDropdown.multiChips({
    required this.items,
    required this.values,
    this.hint,
    this.label,
    this.supportText,
    this.errorText,
    this.enabled = true,
    this.onMultiChanged,
    super.key,
  }) : variant = CopelDropdownVariant.multiChips,
       value = null,
       onChanged = null;

  const CopelDropdown.single({
    required this.items,
    this.value,
    this.hint,
    this.label,
    this.supportText,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    super.key,
  }) : variant = CopelDropdownVariant.single,
       values = null,
       onMultiChanged = null;

  const CopelDropdown.multiCheckbox({
    required this.items,
    required this.values,
    super.key,
    this.hint,
    this.label,
    this.supportText,
    this.errorText,
    this.enabled = true,
    this.onMultiChanged,
  }) : variant = CopelDropdownVariant.multiCheckbox,
       value = null,
       onChanged = null;
  final List<DropdownMenuItem<T>> items;
  final T? value;
  final List<T>? values;
  final CopelDropdownVariant variant;

  final String? hint;
  final String? label;
  final String? supportText;
  final String? errorText;
  final bool enabled;

  final ValueChanged<T?>? onChanged;
  final ValueChanged<List<T>>? onMultiChanged;

  @override
  State<CopelDropdown<T>> createState() => _CopelDropdownState<T>();
}

class _CopelDropdownState<T> extends State<CopelDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  final ScrollController _scrollController = ScrollController();
  OverlayEntry? _overlayEntry;

  late List<T> _localValues;

  bool get _isOpen => _overlayEntry != null;

  bool get _hasError =>
      widget.errorText != null && widget.errorText!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _localValues = List<T>.from(widget.values ?? []);
  }

  @override
  void didUpdateWidget(CopelDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.values != oldWidget.values) {
      _localValues = List<T>.from(widget.values ?? []);
    }
  }

  bool _isSelected() {
    if (widget.variant == CopelDropdownVariant.single) {
      return widget.value != null;
    }
    return _localValues.isNotEmpty;
  }

  @override
  void dispose() {
    _closeMenu();
    _scrollController.dispose();
    super.dispose();
  }

  void _openMenu() {
    if (_overlayEntry != null || !widget.enabled) return;

    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject();
    if (renderBox == null) return;
    final size = (renderBox as RenderBox).size;

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _closeMenu,
        child: Stack(
          children: [
            Positioned.fill(child: Container(color: Colors.transparent)),
            CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: Offset(0, size.height + CopelSpacings.spacing2xs),
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(
                  CopelBorderRadius.borderRadiusXs,
                ),
                child: SizedBox(
                  width: size.width,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 300),
                    child: _menuContent(context),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
    setState(() {});
  }

  void _closeMenu() {
    if (_overlayEntry == null) return;
    _overlayEntry!.remove();
    _overlayEntry = null;
    if (mounted) setState(() {});
  }

  void _toggleMenu() {
    if (!widget.enabled) return;
    _isOpen ? _closeMenu() : _openMenu();
  }

  void _rebuildOverlay() {
    _overlayEntry?.markNeedsBuild();
  }

  void _toggleItem(T? value) {
    if (value == null) return;
    setState(() {
      if (_localValues.contains(value)) {
        _localValues.remove(value);
      } else {
        _localValues.add(value);
      }
    });
    widget.onMultiChanged?.call(List<T>.from(_localValues));
    _rebuildOverlay();
  }

  Color _borderColor(CopelColors c) {
    if (_hasError) return c.borderError;
    if (!widget.enabled) return c.borderNeutral;
    if (_isOpen) return c.borderSelected;
    if (_isSelected()) return c.borderFilled;
    return c.borderNeutral;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    return CompositedTransformTarget(
      link: _layerLink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.label != null) ...[
            CopelText.bodyRegularMd(
              text: widget.label!,
              context: context,
              color: widget.enabled ? c.textPrimary : c.textTertiary,
            ),
            const SizedBox(height: CopelSpacings.spacingXs),
          ],

          Opacity(
            opacity: widget.enabled ? 1.0 : 0.5,
            child: IgnorePointer(
              ignoring: !widget.enabled,
              child: SizedBox(
                height: CopelSizes.size5xl,
                width: double.infinity,
                child: InkWell(
                  onTap: _toggleMenu,
                  borderRadius: BorderRadius.circular(
                    CopelBorderRadius.borderRadiusSm,
                  ),
                  child: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: CopelSpacings.spacingSm,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        CopelBorderRadius.borderRadiusXs,
                      ),
                      border: Border.all(color: _borderColor(c)),
                      color: c.pageSurface,
                    ),
                    child: Row(
                      children: [
                        Expanded(child: _summary(context)),
                        AnimatedRotation(
                          turns: _isOpen ? 0.5 : 0,
                          duration: const Duration(milliseconds: 200),
                          child: Icon(
                            Icons.keyboard_arrow_down,
                            color: widget.enabled
                                ? c.textPrimary
                                : c.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          if (_hasError) ...[
            const SizedBox(height: CopelSpacings.spacing2xs),
            CopelText.bodyRegularSm(
              text: widget.errorText!,
              context: context,
              color: c.borderError,
            ),
          ] else if (widget.supportText != null) ...[
            const SizedBox(height: CopelSpacings.spacing2xs),
            CopelText.bodyRegularSm(
              text: widget.supportText!,
              context: context,
              color: c.textTertiary,
            ),
          ],
        ],
      ),
    );
  }

  Widget _summary(BuildContext context) {
    final c = context.copelColors;

    if (widget.variant == CopelDropdownVariant.single) {
      if (widget.value == null) {
        return CopelText.bodyRegularSm(
          text: widget.hint ?? '',
          context: context,
          color: c.textTertiary,
        );
      }
      final item = widget.items.firstWhere(
        (e) => e.value == widget.value,
        orElse: () => const DropdownMenuItem(child: Text('')),
      );
      return item.child;
    }

    if (_localValues.isEmpty) {
      return CopelText.bodyRegularSm(
        text: widget.hint ?? '',
        context: context,
        color: c.textTertiary,
      );
    }

    if (widget.variant == CopelDropdownVariant.multiChips) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _localValues.map((v) {
            final item = widget.items.firstWhere(
              (e) => e.value == v,
              orElse: () => const DropdownMenuItem(child: Text('')),
            );
            return Padding(
              padding: const EdgeInsets.only(right: CopelSpacings.spacingXs),
              child: Chip(
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: VisualDensity.compact,
                label: DefaultTextStyle.merge(
                  style: const TextStyle(fontSize: CopelSizes.sizeSm),
                  child: item.child,
                ),
                deleteIcon: const Icon(Icons.close, size: CopelSizes.sizeSm),
                onDeleted: () => _toggleItem(v),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(CopelSizes.sizeLg),
                  side: BorderSide(color: c.borderNeutral),
                ),
                backgroundColor: c.pageSurface,
                padding: const EdgeInsets.symmetric(
                  horizontal: CopelSpacings.spacing2xs,
                ),
              ),
            );
          }).toList(),
        ),
      );
    }

    final labels = _localValues
        .map((v) {
          final item = widget.items.firstWhere(
            (e) => e.value == v,
            orElse: () => const DropdownMenuItem(child: Text('')),
          );
          final child = item.child;
          if (child is Text) return child.data ?? '';
          return v.toString();
        })
        .join(', ');

    return Text(labels, overflow: TextOverflow.ellipsis);
  }

  Widget _menuContent(BuildContext context) {
    final c = context.copelColors;

    Widget withScrollbar(Widget child) {
      return RawScrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        thickness: 8,
        minThumbLength: 120,
        radius: const Radius.circular(CopelBorderRadius.borderRadiusXs),
        thumbColor: c.borderHover,
        child: child,
      );
    }

    switch (widget.variant) {
      case CopelDropdownVariant.single:
        return withScrollbar(
          ListView(
            controller: _scrollController,
            primary: false,
            shrinkWrap: true,
            children: widget.items.map((e) {
              return ListTile(
                title: e.child,
                onTap: () {
                  widget.onChanged?.call(e.value);
                  _closeMenu();
                },
              );
            }).toList(),
          ),
        );

      case CopelDropdownVariant.multiCheckbox:
        return withScrollbar(
          StatefulBuilder(
            builder: (context, setMenuState) {
              return ListView(
                controller: _scrollController,
                primary: false,
                shrinkWrap: true,
                children: widget.items.map((e) {
                  final selected = _localValues.contains(e.value);
                  return CheckboxListTile(
                    value: selected,
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: context.copelColors.primaryAction,
                    title: e.child,
                    onChanged: (_) {
                      _toggleItem(e.value);
                      setMenuState(() {});
                    },
                  );
                }).toList(),
              );
            },
          ),
        );

      case CopelDropdownVariant.multiChips:
        return withScrollbar(
          StatefulBuilder(
            builder: (context, setMenuState) {
              final items = widget.items.toList();
              return ListView.separated(
                controller: _scrollController,
                primary: false,
                shrinkWrap: true,
                itemCount: items.length,
                separatorBuilder: (_, _) => const CopelDivider(),
                itemBuilder: (context, index) {
                  final e = items[index];
                  final selected = _localValues.contains(e.value);
                  return InkWell(
                    onTap: () {
                      _toggleItem(e.value);
                      setMenuState(() {});
                    },
                    child: Container(
                      color: selected
                          ? context.copelColors.fieldDisabledSurface
                          : Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                        horizontal: CopelSpacings.spacingMd,
                        vertical: CopelSpacings.spacingSm,
                      ),
                      child: DefaultTextStyle.merge(
                        style: TextStyle(
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: selected
                              ? context.copelColors.textPrimary
                              : context.copelColors.textSecondary,
                        ),
                        child: e.child,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
    }
  }
}
