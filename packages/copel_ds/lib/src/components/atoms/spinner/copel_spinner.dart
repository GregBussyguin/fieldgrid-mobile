import 'dart:async';
import 'dart:math';
import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

enum SpinnerSize { small, medium, large, extraLarge }

class CopelSpinner extends StatefulWidget {
  const CopelSpinner._({required this.sizeType, this.title, this.subtitle});

  factory CopelSpinner.small() {
    return const CopelSpinner._(sizeType: SpinnerSize.small);
  }

  factory CopelSpinner.medium() {
    return const CopelSpinner._(sizeType: SpinnerSize.medium);
  }

  factory CopelSpinner.large({String? title, String? subtitle}) {
    return CopelSpinner._(
      sizeType: SpinnerSize.large,
      title: title,
      subtitle: subtitle,
    );
  }

  factory CopelSpinner.extraLarge({String? title, String? subtitle}) {
    return CopelSpinner._(
      sizeType: SpinnerSize.extraLarge,
      title: title,
      subtitle: subtitle,
    );
  }

  final SpinnerSize sizeType;
  final String? title;
  final String? subtitle;

  @override
  State<CopelSpinner> createState() => _CopelSpinnerState();
}

class _CopelSpinnerState extends State<CopelSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  double get _size {
    switch (widget.sizeType) {
      case SpinnerSize.small:
        return 20;
      case SpinnerSize.medium:
        return 40;
      case SpinnerSize.large:
        return 72;
      case SpinnerSize.extraLarge:
        return 96;
    }
  }

  double get _stroke {
    switch (widget.sizeType) {
      case SpinnerSize.small:
        return 2;
      case SpinnerSize.medium:
        return 4;
      case SpinnerSize.large:
        return 6;
      case SpinnerSize.extraLarge:
        return 8;
    }
  }

  bool get _showText =>
      widget.sizeType == SpinnerSize.large ||
      widget.sizeType == SpinnerSize.extraLarge;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat().ignore();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Color> _buildColors(Color base) => [
    base.withValues(alpha: 0),
    base.withValues(alpha: 0),
    base.withValues(alpha: 0.33),
    base.withValues(alpha: 0.66),
    base,
  ];

  @override
  Widget build(BuildContext context) {
    final baseColor = context.copelColors.primaryAction;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: _size,
          height: _size,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, _) {
              return CustomPaint(
                painter: _SpinnerPainter(
                  progress: _controller.value,
                  strokeWidth: _stroke,
                  colors: _buildColors(baseColor),
                ),
              );
            },
          ),
        ),

        if (_showText && widget.title != null) ...[
          const SizedBox(height: CopelSpacings.spacing2xs),
          CopelText.headlineLg(text: widget.title!, context: context),
        ],

        if (_showText && widget.subtitle != null) ...[
          const SizedBox(height: CopelSpacings.spacing2xs),
          CopelText.bodyRegularMd(text: widget.subtitle!, context: context),
        ],
      ],
    );
  }
}

class _SpinnerPainter extends CustomPainter {
  _SpinnerPainter({
    required this.progress,
    required this.strokeWidth,
    required this.colors,
  });

  final double progress;
  final double strokeWidth;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    const startAngle = -pi / 2;
    const sweepAngle = 2 * pi;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt
      ..shader = SweepGradient(
        colors: colors,
        stops: const [0.0, 0.2, 0.5, 0.8, 1.0],
        transform: GradientRotation(progress * 2 * pi),
      ).createShader(rect);

    canvas.drawArc(
      rect.deflate(strokeWidth / 2),
      startAngle,
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _SpinnerPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
