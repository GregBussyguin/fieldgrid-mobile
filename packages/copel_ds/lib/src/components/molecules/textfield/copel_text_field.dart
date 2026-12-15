import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum TextFieldState { active, selected, error, opened, disabled }

class CopelTextField extends StatefulWidget {
  const CopelTextField({
    super.key,
    this.label,
    this.placeholder,
    this.initialValue,
    this.helperText,
    this.state = TextFieldState.active,
    this.errorText,
    this.onChanged,
    this.onTap,
    this.onSubmitted,
    this.controller,
    this.focusNode,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixText,
    this.suffixText,
    this.onPrefixTap,
    this.onSuffixTap,
    this.maxLines = 1,
    this.maxLength,
    this.showCounter = false,
    this.inputFormatters,
    this.enabled = true,
    this.readOnly = false,
  });

  factory CopelTextField.regular({
    required String label,
    Key? key,
    String? placeholder,
    String? initialValue,
    String? helperText,
    TextFieldState state = TextFieldState.active,
    String? errorText,
    ValueChanged<String>? onChanged,
    VoidCallback? onTap,
    ValueChanged<String>? onSubmitted,
    TextEditingController? controller,
    FocusNode? focusNode,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    Widget? leftIcon,
    Widget? rightIcon,
    String? prefixText,
    String? suffixText,
    VoidCallback? onLeftIconTap,
    VoidCallback? onRightIconTap,
    List<TextInputFormatter>? inputFormatters,
    bool enabled = true,
    bool readOnly = false,
    bool obscureText = false,
  }) {
    return CopelTextField(
      key: key,
      label: label,
      placeholder: placeholder,
      initialValue: initialValue,
      helperText: helperText,
      state: state,
      errorText: errorText,
      onChanged: onChanged,
      onTap: onTap,
      onSubmitted: onSubmitted,
      controller: controller,
      focusNode: focusNode,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      prefixIcon: leftIcon,
      suffixIcon: rightIcon,
      prefixText: prefixText,
      suffixText: suffixText,
      onPrefixTap: onLeftIconTap,
      onSuffixTap: onRightIconTap,
      inputFormatters: inputFormatters,
      enabled: enabled,
      readOnly: readOnly,
      obscureText: obscureText,
    );
  }

  factory CopelTextField.long({
    required String label,
    Key? key,
    String? placeholder,
    String? initialValue,
    String? helperText,
    TextFieldState state = TextFieldState.active,
    String? errorText,
    ValueChanged<String>? onChanged,
    ValueChanged<String>? onSubmitted,
    TextEditingController? controller,
    FocusNode? focusNode,
    int maxLength = 300,
    int maxLines = 5,
    bool enabled = true,
  }) {
    return CopelTextField(
      key: key,
      label: label,
      placeholder: placeholder,
      initialValue: initialValue,
      helperText: helperText,
      state: state,
      errorText: errorText,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.multiline,
      maxLines: maxLines,
      maxLength: maxLength,
      showCounter: true,
      enabled: enabled,
    );
  }

  final String? label;
  final String? placeholder;
  final String? initialValue;
  final String? helperText;
  final TextFieldState state;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;

  /// Controla o ícone/ação do botão no teclado virtual
  /// (ex: [TextInputAction.done], [TextInputAction.next]).
  final TextInputAction? textInputAction;

  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? prefixText;
  final String? suffixText;

  /// Callback opcional para tornar
  /// o ícone prefix interativo com hover + ripple.
  final VoidCallback? onPrefixTap;

  /// Callback opcional para tornar
  /// o ícone suffix interativo com hover + ripple.
  final VoidCallback? onSuffixTap;

  final int? maxLines;
  final int? maxLength;
  final bool showCounter;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final bool readOnly;

  @override
  State<CopelTextField> createState() => _CopelTextFieldState();
}

class _CopelTextFieldState extends State<CopelTextField> {
  late TextEditingController _controller;
  FocusNode? _internalFocusNode;
  FocusNode get _effectiveFocusNode => widget.focusNode ?? _internalFocusNode!;
  TextFieldState _currentState = TextFieldState.active;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    if (widget.focusNode == null) {
      _internalFocusNode = FocusNode();
    }
    _currentState = widget.state;

    _effectiveFocusNode.addListener(_handleFocusChange);

    _controller.addListener(() {
      if (!mounted) return;
      setState(() {});
    });
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() {
      if (_effectiveFocusNode.hasFocus) {
        if (_currentState != TextFieldState.error &&
            _currentState != TextFieldState.disabled) {
          _currentState = TextFieldState.selected;
        }
      } else {
        if (_currentState == TextFieldState.selected) {
          _currentState = TextFieldState.active;
        }
      }
    });

    _controller.addListener(() {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  void didUpdateWidget(CopelTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state != oldWidget.state) {
      setState(() {
        _currentState = widget.state;
      });
    }

    if (widget.focusNode != oldWidget.focusNode) {
      oldWidget.focusNode?.removeListener(_handleFocusChange);
      _internalFocusNode?.removeListener(_handleFocusChange);

      if (widget.focusNode == null) {
        _internalFocusNode ??= FocusNode();
      } else {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _effectiveFocusNode.addListener(_handleFocusChange);
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _effectiveFocusNode.removeListener(_handleFocusChange);
    _internalFocusNode?.dispose();
    super.dispose();
  }

  Color _getBorderColor(BuildContext context) {
    final colors = context.copelColors;
    switch (_currentState) {
      case TextFieldState.active:
        return colors.borderNeutral;
      case TextFieldState.selected:
        return colors.borderSelected;
      case TextFieldState.error:
        return colors.borderError;
      case TextFieldState.opened:
        return colors.borderSelected;
      case TextFieldState.disabled:
        return colors.borderNeutral;
    }
  }

  Color _getBackgroundColor(BuildContext context) {
    final colors = context.copelColors;
    if (_currentState == TextFieldState.disabled) {
      return colors.fieldDisabledSurface;
    }
    return colors.fieldSurface;
  }

  Color _getTextColor(BuildContext context) {
    final colors = context.copelColors;
    if (_currentState == TextFieldState.disabled) {
      return colors.textDisabled;
    }
    return colors.textPrimary;
  }

  String? _getHelperText() {
    if (_currentState == TextFieldState.error && widget.errorText != null) {
      return widget.errorText;
    }
    return widget.helperText;
  }

  Color _getHelperTextColor(BuildContext context) {
    final colors = context.copelColors;
    if (_currentState == TextFieldState.error) {
      return colors.negativePrimary;
    }
    return colors.textTertiary;
  }

  /// Embrulha [icon] com interatividade (ripple circular + cursor de ponteiro)
  /// quando [onTap] é fornecido — sem [onTap] o ícone é apenas decorativo.
  Widget _buildIcon(Widget icon, {VoidCallback? onTap}) {
    if (onTap == null) return icon;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadiusFull,
          ),
          child: Padding(
            padding: const EdgeInsets.all(CopelSpacings.spacing2xs),
            child: icon,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    final borderRadius = BorderRadius.circular(
      CopelBorderRadius.borderRadius2xs,
    );
    final borderColor = _getBorderColor(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: CopelSpacings.spacingXs),
            child: CopelText.bodyMediumMd(
              text: widget.label!,
              context: context,
              color: colors.textPrimary,
            ),
          ),
        TextField(
          controller: _controller,
          focusNode: _effectiveFocusNode,
          enabled: widget.enabled && _currentState != TextFieldState.disabled,
          readOnly: widget.readOnly,
          obscureText: widget.obscureText,
          obscuringCharacter: widget.obscureText ? '*' : '•',
          enableSuggestions: !widget.obscureText,
          autocorrect: !widget.obscureText,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          onChanged: widget.onChanged,
          onTap: widget.onTap,
          onSubmitted: widget.onSubmitted,
          inputFormatters: widget.inputFormatters,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: _getTextColor(context),
            height: 1.5,
          ),
          decoration: InputDecoration(
            hintText: widget.placeholder,
            hintStyle: TextStyle(
              color: colors.textDisabled,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: widget.prefixIcon != null
                ? Padding(
                    padding: const EdgeInsets.only(
                      left: CopelSpacings.spacingMd,
                      right: CopelSpacings.spacingSm,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildIcon(
                          widget.prefixIcon!,
                          onTap: widget.onPrefixTap,
                        ),
                        if (widget.prefixText != null) ...[
                          const SizedBox(width: CopelSpacings.spacingSm),
                          CopelText.bodyRegularMd(
                            text: widget.prefixText!,
                            context: context,
                            color: colors.textPrimary,
                          ),
                        ],
                      ],
                    ),
                  )
                : null,
            prefixIconConstraints: const BoxConstraints(),
            suffixIcon: widget.suffixIcon != null || widget.suffixText != null
                ? Padding(
                    padding: const EdgeInsets.only(
                      right: CopelSpacings.spacingMd,
                      left: CopelSpacings.spacingSm,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.suffixText != null)
                          CopelText.bodyRegularMd(
                            text: widget.suffixText!,
                            context: context,
                            color: colors.textTertiary,
                          ),
                        if (widget.suffixIcon != null) ...[
                          if (widget.suffixText != null)
                            const SizedBox(width: CopelSpacings.spacingSm),
                          _buildIcon(
                            widget.suffixIcon!,
                            onTap: widget.onSuffixTap,
                          ),
                        ],
                      ],
                    ),
                  )
                : null,
            suffixIconConstraints: const BoxConstraints(),
            filled: true,
            fillColor: _getBackgroundColor(context),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: CopelSpacings.spacingMd,
              vertical: CopelSpacings.spacingSm,
            ),
            border: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide(color: borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide(color: borderColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide(color: colors.borderError),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide(color: borderColor),
            ),
            counterText: '',
          ),
        ),

        if (_getHelperText() != null || widget.showCounter)
          Padding(
            padding: const EdgeInsets.only(top: CopelSpacings.spacingXs),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_getHelperText() != null)
                  Expanded(
                    child: CopelText.bodyRegularMd(
                      text: _getHelperText()!,
                      context: context,
                      color: _getHelperTextColor(context),
                    ),
                  ),
                if (widget.showCounter && widget.maxLength != null)
                  CopelText.bodyRegularMd(
                    text: '${_controller.text.length}/${widget.maxLength}',
                    context: context,
                    color: colors.textTertiary,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
