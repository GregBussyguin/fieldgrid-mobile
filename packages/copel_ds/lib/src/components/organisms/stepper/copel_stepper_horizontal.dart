import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelStepperHorizontal extends StatelessWidget {
  const CopelStepperHorizontal({
    required this.steps,
    required this.currentStep,
    super.key,
  });

  final List<String> steps;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(steps.length * 2 - 1, (index) {
          if (index.isEven) {
            final stepIndex = index ~/ 2;

            return SizedBox(
              height: 92,
              width: 92,
              child: Column(
                children: [
                  _StepCircle(index: stepIndex, currentStep: currentStep),

                  const SizedBox(height: CopelSpacings.spacing2xs),

                  CopelText.bodyRegularSm(
                    text: steps[stepIndex],
                    context: context,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return const SizedBox(
            width: CopelSpacings.spacing3xl,
            height: 92 / 2,
            child: Center(
              child: CopelDivider(),
            ),
          );
        }),
      ),
    );
  }
}

class _StepCircle extends StatelessWidget {
  const _StepCircle({required this.index, required this.currentStep});

  final int index;
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    final isDone = index < currentStep;
    final isActive = index == currentStep;

    final background = (isDone || isActive) ? c.primaryAction : c.greySurface;

    return Container(
      width: CopelSizes.size2xl,
      height: CopelSizes.size2xl,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: CopelText.bodyRegularMd(
        text: '${index + 1}'.padLeft(2, '0'),
        context: context,
        color: const Color(0xFFFAFAFA),
      ),
    );
  }
}
