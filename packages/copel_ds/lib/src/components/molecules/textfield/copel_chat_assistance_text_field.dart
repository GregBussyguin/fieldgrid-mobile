import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CopelChatAssistanceTextField extends StatefulWidget {
  const CopelChatAssistanceTextField({
    super.key,
    this.placeholder,
    this.state = TextFieldState.active,
    this.errorText,
    this.onChanged,
    this.controller,
    this.keyboardType,
    this.suffixIcon,
    this.minLines = 2,
    this.maxLines = 1,
    this.maxLength,
    this.inputFormatters,
    this.enabled = true,
    this.readOnly = false,
  });

  factory CopelChatAssistanceTextField.regular({
    Key? key,
    String? placeholder,
    TextFieldState state = TextFieldState.active,
    String? errorText,
    ValueChanged<String>? onChanged,
    TextEditingController? controller,
    TextInputType? keyboardType,
    Widget? rightIcon,
    List<TextInputFormatter>? inputFormatters,
    bool enabled = true,
    bool readOnly = false,
  }) {
    return CopelChatAssistanceTextField(
      key: key,
      placeholder: placeholder,
      state: state,
      errorText: errorText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: keyboardType,
      suffixIcon: rightIcon,
      inputFormatters: inputFormatters,
      enabled: enabled,
      readOnly: readOnly,
    );
  }

  factory CopelChatAssistanceTextField.long({
    Key? key,
    String? placeholder,
    TextFieldState state = TextFieldState.active,
    String? errorText,
    ValueChanged<String>? onChanged,
    TextEditingController? controller,
    int maxLength = 300,
    int minLines = 2,
    int maxLines = 5,
    bool enabled = true,
  }) {
    return CopelChatAssistanceTextField(
      key: key,
      placeholder: placeholder,
      state: state,
      errorText: errorText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: TextInputType.multiline,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      enabled: enabled,
    );
  }

  final String? placeholder;
  final TextFieldState state;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final bool readOnly;

  @override
  State<CopelChatAssistanceTextField> createState() =>
      _CopelChatAssistanceTextFieldState();
}

class _CopelChatAssistanceTextFieldState
    extends State<CopelChatAssistanceTextField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  TextFieldState _currentState = TextFieldState.active;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController(text: '');
    _focusNode = FocusNode();
    _currentState = widget.state;

    _focusNode.addListener(() {
      setState(() {
        if (_focusNode.hasFocus) {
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
    });

    _controller.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(CopelChatAssistanceTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state != oldWidget.state) {
      setState(() => _currentState = widget.state);
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Color _getBackgroundColor() {
    return Colors.white;
  }

  Color _getTextColor(BuildContext context) {
    final colors = context.copelColors;
    if (_currentState == TextFieldState.disabled) {
      return colors.textDisabled;
    }
    return colors.textPrimary;
  }

  Widget _buildIcon(Widget icon) {
    return icon;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F030712),
            blurRadius: 11.8,
            offset: Offset(0, 4),
          ),
        ],
        border: _currentState == TextFieldState.selected
            ? Border.all(color: colors.borderNeutral)
            : Border.all(color: colors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: widget.enabled && _currentState != TextFieldState.disabled,
            readOnly: widget.readOnly,
            keyboardType: widget.keyboardType,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            maxLength: widget.maxLength,
            onChanged: widget.onChanged,
            inputFormatters: widget.inputFormatters,
            style: TextStyle(
              fontSize: 14,
              fontFamily: 'inter',
              fontWeight: FontWeight.w500,
              color: _getTextColor(context),
              height: 1.5,
            ),
            decoration: InputDecoration(
              hintText: widget.placeholder,
              hintStyle: TextStyle(
                color: colors.textTertiary,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: 'inter',
              ),
              contentPadding: const EdgeInsets.only(
                left: CopelSpacings.spacingMd,
                right: CopelSpacings.spacingMd,
                top: CopelSpacings.spacingSm,
                bottom: CopelSpacings.spacingXs,
              ),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              counterText: '',
            ),
          ),
          if (widget.suffixIcon != null)
            Padding(
              padding: const EdgeInsets.only(
                right: CopelSpacings.spacingMd,
                bottom: CopelSpacings.spacingMd,
              ),
              child: _buildActionButton(),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    if (widget.suffixIcon != null) {
      return _buildIcon(widget.suffixIcon!);
    }

    return const SizedBox.shrink();
  }
}
