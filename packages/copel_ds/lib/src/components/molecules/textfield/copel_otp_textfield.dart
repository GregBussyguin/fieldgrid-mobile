import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CopelOTPTextField extends StatefulWidget {
  const CopelOTPTextField({
    super.key,
    this.label,
    this.length = 6,
    this.obscureText = false,
    this.onChanged,
    this.onCompleted,
    this.state = TextFieldState.active,
    this.errorText,
    this.helperText,
  });
  final String? label;
  final int length;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onCompleted;
  final TextFieldState state;
  final String? errorText;
  final String? helperText;

  @override
  State<CopelOTPTextField> createState() => _CopelOTPTextFieldState();
}

class _CopelOTPTextFieldState extends State<CopelOTPTextField> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  late List<TextFieldState> _boxStates;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.length,
      (index) => TextEditingController(),
    );
    _focusNodes = List.generate(
      widget.length,
      (index) => FocusNode(),
    );
    _boxStates = List.generate(
      widget.length,
      (index) => TextFieldState.active,
    );

    for (var i = 0; i < widget.length; i++) {
      _focusNodes[i].addListener(() {
        setState(() {
          if (_focusNodes[i].hasFocus) {
            if (widget.state != TextFieldState.error &&
                widget.state != TextFieldState.disabled) {
              _boxStates[i] = TextFieldState.selected;
            }
          } else {
            if (_boxStates[i] == TextFieldState.selected) {
              _boxStates[i] = widget.state;
            }
          }
        });
      });
    }
  }

  @override
  void didUpdateWidget(CopelOTPTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state != oldWidget.state) {
      setState(() {
        for (var i = 0; i < widget.length; i++) {
          if (!_focusNodes[i].hasFocus) {
            _boxStates[i] = widget.state;
          }
        }
      });
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty && index < widget.length - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    final otp = _controllers.map((c) => c.text).join();
    widget.onChanged?.call(otp);

    if (otp.length == widget.length) {
      widget.onCompleted?.call(otp);
      _focusNodes[index].unfocus();
    }
  }

  void _onBackspace(int index) {
    if (_controllers[index].text.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
      _controllers[index - 1].clear();
    }
  }

  Color _getBorderColor(BuildContext context, int index) {
    final colors = context.copelColors;
    final state = _boxStates[index];
    switch (state) {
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

  Color _getBackgroundColor(BuildContext context, int index) {
    final colors = context.copelColors;
    if (_boxStates[index] == TextFieldState.disabled) {
      return colors.fieldDisabledSurface;
    }
    return colors.pageSurface;
  }

  Color _getHelperTextColor(BuildContext context) {
    final colors = context.copelColors;
    if (widget.state == TextFieldState.error) {
      return colors.negativePrimary;
    }
    return colors.textTertiary;
  }

  String? _getHelperText() {
    if (widget.state == TextFieldState.error && widget.errorText != null) {
      return widget.errorText;
    }
    return widget.helperText;
  }

  Widget _buildOTPBox(int index) {
    final colors = context.copelColors;
    final isFirstInGroup = index == 0 || index == 3;
    final isLastInGroup = index == 2 || index == 5;
    final borderColor = _getBorderColor(context, index);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: _getBackgroundColor(context, index),
        border: Border(
          left: BorderSide(
            color: isFirstInGroup ? borderColor : colors.borderNeutral,
            width: isFirstInGroup ? 2 : 1,
          ),
          right: BorderSide(
            color: isLastInGroup ? borderColor : colors.borderNeutral,
            width: isLastInGroup ? 2 : 1,
          ),
          top: BorderSide(
            color: borderColor,
            width: 2,
          ),
          bottom: BorderSide(
            color: borderColor,
            width: 2,
          ),
        ),
        borderRadius: BorderRadius.only(
          topLeft: isFirstInGroup
              ? const Radius.circular(CopelBorderRadius.borderRadiusSm)
              : Radius.zero,
          bottomLeft: isFirstInGroup
              ? const Radius.circular(CopelBorderRadius.borderRadiusSm)
              : Radius.zero,
          topRight: isLastInGroup
              ? const Radius.circular(CopelBorderRadius.borderRadiusSm)
              : Radius.zero,
          bottomRight: isLastInGroup
              ? const Radius.circular(CopelBorderRadius.borderRadiusSm)
              : Radius.zero,
        ),
      ),
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: (event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace) {
            _onBackspace(index);
          }
        },
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          enabled: widget.state != TextFieldState.disabled,
          obscureText: widget.obscureText,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: TextStyle(
            fontSize: CopelSizes.sizeXl,
            fontWeight: FontWeight.w600,
            color: widget.state == TextFieldState.disabled
                ? colors.textDisabled
                : colors.textPrimary,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(1),
          ],
          onChanged: (value) => _onChanged(value, index),
          decoration: const InputDecoration(
            counterText: '',
            filled: false,
            contentPadding: EdgeInsets.symmetric(
              vertical: CopelSpacings.spacingMd,
            ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: CopelSpacings.spacingXs),
            child: CopelText.bodyBoldMd(
              text: widget.label!,
              context: context,
              color: widget.state == TextFieldState.disabled
                  ? colors.textDisabled
                  : colors.textSecondary,
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (int i = 0; i < 3; i++) Expanded(child: _buildOTPBox(i)),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: CopelSpacings.spacingMd,
              ),
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: colors.textSecondary,
                  shape: BoxShape.circle,
                ),
              ),
            ),

            for (int i = 3; i < 6; i++) Expanded(child: _buildOTPBox(i)),
          ],
        ),
        if (_getHelperText() != null)
          Padding(
            padding: const EdgeInsets.only(top: CopelSpacings.spacingXs),
            child: CopelText.bodyRegularMd(
              text: _getHelperText()!,
              context: context,
              color: _getHelperTextColor(context),
            ),
          ),
      ],
    );
  }
}
