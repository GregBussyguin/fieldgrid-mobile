import 'dart:typed_data';

import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelBanner extends StatelessWidget {
  const CopelBanner({
    required this.title,
    required this.description,
    required this.buttonText,
    super.key,
    this.image,
    this.imageUrl,
    this.onPressed,
  });
  static const double width = 220;

  final Uint8List? image;
  final String? imageUrl;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.copelColors;

    return SizedBox(
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: c.borderNeutral),
          color: c.pageSurface,
          borderRadius: BorderRadius.circular(
            CopelBorderRadius.borderRadius2xs,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: _buildImage(c),
              ),

              Padding(
                padding: const EdgeInsets.all(CopelSpacings.spacingMd),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CopelText.bodyBoldMd(
                      text: title,
                      context: context,
                      color: c.textPrimary,
                      maxLines: 1,
                      overflowText: true,
                    ),

                    const SizedBox(height: 8),

                    CopelText.bodyRegularMd(
                      text: description,
                      context: context,
                      color: c.textSecondary,
                      maxLines: 3,
                      overflowText: true,
                    ),

                    const SizedBox(height: 12),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton(
                        onPressed: onPressed,
                        style: FilledButton.styleFrom(
                          backgroundColor: c.pageSurface,
                          foregroundColor: c.buttonSecondaryText,
                          padding: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 10,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                            side: BorderSide(color: c.borderSelected),
                          ),
                        ),
                        child: CopelText.buttonLg(
                          text: buttonText,
                          context: context,
                          color: c.buttonSecondaryText,
                          maxLines: 1,
                          overflowText: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage(CopelColors c) {
    if (image != null) {
      return Image.memory(
        image!,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return Image.network(
        imageUrl!,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(color: c.fieldDisabledSurface),
      );
    }

    return Container(
      color: c.fieldDisabledSurface,
      alignment: Alignment.center,
      child: const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    );
  }
}
