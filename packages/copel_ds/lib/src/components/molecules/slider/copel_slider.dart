import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelStepSlider extends StatelessWidget {
  const CopelStepSlider({
    required this.value,
    required this.max,
    required this.onChanged,
    super.key,
    this.color,
    this.backgroundTrackColor,
    this.showLabels = true,
  });

  final int value;
  final int max;
  final Color? color;
  final Color? backgroundTrackColor;
  final ValueChanged<int> onChanged;
  final bool showLabels;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    const trackHeight = CopelSpacings.spacingXs;
    final radius = BorderRadius.circular(trackHeight / 2);

    const thumbSize = CopelSizes.sizeMd;
    const thumbRadius = thumbSize / 2;

    const sideInset = thumbRadius * 0.6;

    final progressColor = color ?? colors.primaryAction;
    final trackColor = backgroundTrackColor ?? colors.tertiaryAction;

    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final totalWidth = constraints.maxWidth;

            final usableWidth =
                totalWidth - (thumbRadius * 2) - (sideInset * 2);

            double stepToX(int index) {
              final progress = index / (max - 1);
              return thumbRadius + sideInset + (usableWidth * progress);
            }

            int positionToIndex(double dx) {
              final local = (dx - thumbRadius - sideInset).clamp(
                0.0,
                usableWidth,
              );
              final progress = local / usableWidth;
              return (progress * (max - 1)).round();
            }

            return GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanUpdate: (details) {
                final box = context.findRenderObject()! as RenderBox;
                final local = box.globalToLocal(details.globalPosition);

                final newIndex = positionToIndex(local.dx);
                if (newIndex != value) {
                  onChanged(newIndex);
                }
              },
              onTapDown: (details) {
                final box = context.findRenderObject()! as RenderBox;
                final local = box.globalToLocal(details.globalPosition);

                final newIndex = positionToIndex(local.dx);
                onChanged(newIndex);
              },
              child: SizedBox(
                height: CopelSizes.size2xl,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Positioned(
                      left: thumbRadius + sideInset,
                      right: thumbRadius + sideInset,
                      child: Container(
                        height: trackHeight,
                        decoration: BoxDecoration(
                          color: trackColor,
                          borderRadius: radius,
                        ),
                      ),
                    ),

                    Positioned(
                      left: thumbRadius + sideInset,
                      width: stepToX(value) - (thumbRadius + sideInset),
                      child: Container(
                        height: trackHeight,
                        decoration: BoxDecoration(
                          color: progressColor,
                          borderRadius: radius,
                        ),
                      ),
                    ),

                    Positioned(
                      left: stepToX(value) - thumbRadius,
                      child: Container(
                        width: thumbSize,
                        height: thumbSize,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colors.borderNeutral,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        if (showLabels) ...[
          LayoutBuilder(
            builder: (context, constraints) {
              final totalWidth = constraints.maxWidth;

              const thumbSize = CopelSizes.sizeLg;
              const thumbRadius = thumbSize / 2;
              const sideInset = thumbRadius * 0.6;

              final usableWidth =
                  totalWidth - (thumbRadius * 2) - (sideInset * 2);

              double stepToX(int index) {
                final progress = index / (max - 1);
                return thumbRadius + sideInset + (usableWidth * progress);
              }

              return SizedBox(
                height: 30,
                child: Stack(
                  children: List.generate(max, (i) {
                    final number = i + 1;

                    final isEvenMax = max.isEven;

                    final shouldShow =
                        max <= 5 || (isEvenMax ? number.isEven : number.isOdd);

                    final x = stepToX(i);

                    return Positioned(
                      left: x - 8,
                      child: Column(
                        children: [
                          Container(
                            width: 1,
                            height: 4,
                            color: context.copelColors.borderNeutral,
                          ),
                          const SizedBox(height: CopelSpacings.spacingXs),

                          if (shouldShow)
                            SizedBox(
                              width: 16,
                              child: Center(
                                child: CopelText.bodyRegularSm(
                                  text: number.toString(),
                                  context: context,
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}
