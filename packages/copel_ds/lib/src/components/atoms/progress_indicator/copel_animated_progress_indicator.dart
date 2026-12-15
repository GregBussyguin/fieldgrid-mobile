import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Versão animada do [CopelLinearProgressIndicator] com CustomPaint
/// e TweenAnimationBuilder.
///
/// Anima o progresso de 0 até o valor fornecido ao ser construído.
/// Suporta [height] e duração de animação customizáveis.
/// Usa a curva easeOutCubic para suavidade.
/// As cores vêm do tema via [CopelColors.primaryAction].
///
class AnimatedCopelLinearProgressIndicator extends StatelessWidget {
  const AnimatedCopelLinearProgressIndicator({
    required this.value,
    super.key,
    this.height = 12.0,
    this.duration = const Duration(milliseconds: 500),
    this.progressColor,
  });

  final double value;
  final double height;
  final Duration duration;
  final Color? progressColor;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : 250.0;

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: value.clamp(0.0, 1.0)),
          duration: duration,
          curve: Curves.easeOutCubic,
          builder: (context, animatedValue, _) {
            return RepaintBoundary(
              child: CustomPaint(
                size: Size(width, height),
                painter: ProgressBarPainter(
                  progress: animatedValue,
                  backgroundColor: Colors.grey.withAlpha(50),
                  progressColor:
                      progressColor ?? context.copelColors.primaryAction,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class ProgressBarPainter extends CustomPainter {
  const ProgressBarPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
  });

  final double progress;
  final Color backgroundColor;
  final Color progressColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paintBase = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    final paintProgress = Paint()
      ..color = progressColor
      ..style = PaintingStyle.fill;

    final radius = Radius.circular(size.height / 2);

    // desenha o fundo (track)
    canvas
      ..drawRRect(
        RRect.fromRectAndRadius(Offset.zero & size, radius),
        paintBase,
      )
      // desenha o progresso
      ..drawRRect(
        RRect.fromRectAndRadius(
          Offset.zero & Size(size.width * progress, size.height),
          radius,
        ),
        paintProgress,
      );
  }

  @override
  bool shouldRepaint(covariant ProgressBarPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
