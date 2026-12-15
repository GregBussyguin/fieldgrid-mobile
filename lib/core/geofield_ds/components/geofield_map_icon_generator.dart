import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';

/// Class responsible for generating custom Canvas map icons and markers
/// for Geofield DS.
abstract class GeofieldMapIconGenerator {
  static final Map<String, Uint8List> _iconCache = {};

  static void clearCache() => _iconCache.clear();

  static Future<Uint8List> getIconBytes({
    required Color color,
    required String type,
    String label = '',
    double width = 120.0,
    double height = 120.0,
  }) async {
    final cacheKey = '$type-$label-${color.toARGB32()}-$width-$height';
    if (_iconCache.containsKey(cacheKey)) {
      return _iconCache[cacheKey]!;
    }

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final cx = width / 2;
    final cy = height / 2;

    final bgPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.5);

    final whiteFill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    void drawCenterText(String text, {double fontSize = 16.0}) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: Colors.white,
            fontSize: fontSize,
            fontWeight: FontWeight.w800,
            fontFamily: 'sans-serif',
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(
        canvas,
        Offset(cx - textPainter.width / 2, cy - textPainter.height / 2),
      );
    }

    void drawPin({required Color pinColor}) {
      const double headY = 32.0;
      const double radius = 22.0;
      const double tipY = 104.0;

      // Ground shadow beneath tip
      final shadowOval = Rect.fromCenter(
        center: Offset(cx, tipY + 4),
        width: radius * 1.5,
        height: 8.0,
      );
      final shadowFloorPaint = Paint()
        ..color = Colors.black.withValues(alpha: 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);
      canvas.drawOval(shadowOval, shadowFloorPaint);

      final pinPath = Path();
      pinPath.moveTo(cx - radius, headY);

      // Top arc (head of pin)
      pinPath.arcTo(
        Rect.fromCircle(center: Offset(cx, headY), radius: radius),
        math.pi,
        math.pi,
        false,
      );

      // Right side curve to tip
      pinPath.cubicTo(
        cx + radius, headY + radius * 0.85,
        cx + radius * 0.35, tipY - 10,
        cx, tipY,
      );

      // Left side curve back to head
      pinPath.cubicTo(
        cx - radius * 0.35, tipY - 10,
        cx - radius, headY + radius * 0.85,
        cx - radius, headY,
      );

      pinPath.close();

      final fillPaint = Paint()
        ..color = pinColor
        ..style = PaintingStyle.fill;

      final pinBorderPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;

      canvas.drawPath(pinPath, fillPaint);
      canvas.drawPath(pinPath, pinBorderPaint);

      // Inner white dot
      canvas.drawCircle(Offset(cx, headY), 8.5, whiteFill);

      if (label.isNotEmpty) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.0,
              fontWeight: FontWeight.w800,
              fontFamily: 'sans-serif',
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();

        textPainter.paint(
          canvas,
          Offset(cx - textPainter.width / 2, headY - textPainter.height / 2),
        );
      }
    }

    switch (type) {
      case 'subestacao':
        const size = 32.0;
        final path = Path();
        for (int i = 0; i < 6; i++) {
          final angle = (i * 60 - 30) * math.pi / 180;
          final x = cx + size * math.cos(angle);
          final y = cy + size * math.sin(angle);
          if (i == 0) {
            path.moveTo(x, y);
          } else {
            path.lineTo(x, y);
          }
        }
        path.close();

        canvas.drawPath(path.shift(const Offset(0, 2.5)), shadowPaint);
        canvas.drawPath(path, bgPaint);
        canvas.drawPath(path, borderPaint);
        drawCenterText('SE', fontSize: 17.0);
        break;

      case 'chave':
        const sizeX = 28.0;
        const sizeY = 34.0;
        final path = Path()
          ..moveTo(cx, cy - sizeY)
          ..lineTo(cx + sizeX, cy)
          ..lineTo(cx, cy + sizeY)
          ..lineTo(cx - sizeX, cy)
          ..close();

        canvas.drawPath(path.shift(const Offset(0, 2.5)), shadowPaint);
        canvas.drawPath(path, bgPaint);
        canvas.drawPath(path, borderPaint);
        drawCenterText('C', fontSize: 22.0);
        break;

      case 'transformador':
        const size = 52.0;
        final rect = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, cy), width: size, height: size),
          const Radius.circular(10.0),
        );

        canvas.drawRRect(rect.shift(const Offset(0, 2.5)), shadowPaint);
        canvas.drawRRect(rect, bgPaint);
        canvas.drawRRect(rect, borderPaint);
        drawCenterText('T', fontSize: 24.0);
        break;

      case 'poste':
        const radius = 24.0;
        canvas.drawCircle(Offset(cx, cy + 2.5), radius, shadowPaint);
        canvas.drawCircle(Offset(cx, cy), radius, bgPaint);
        canvas.drawCircle(Offset(cx, cy), radius, borderPaint);
        drawCenterText('P', fontSize: 20.0);
        break;

      case 'outros-pontos':
        const radius = 22.0;
        canvas.drawCircle(Offset(cx, cy + 2.5), radius, shadowPaint);
        canvas.drawCircle(Offset(cx, cy), radius, bgPaint);
        canvas.drawCircle(Offset(cx, cy), radius, borderPaint);
        canvas.drawCircle(Offset(cx, cy), 7.0, whiteFill);
        break;

      case 'capacitores':
        final path = Path();
        const double outerR = 32.0;
        const double innerR = 15.0;
        for (int i = 0; i < 5; i++) {
          final double a1 = (i * 72 - 90) * math.pi / 180;
          final double a2 = ((i * 72 + 36) - 90) * math.pi / 180;
          if (i == 0) {
            path.moveTo(cx + outerR * math.cos(a1), cy + outerR * math.sin(a1));
          } else {
            path.lineTo(cx + outerR * math.cos(a1), cy + outerR * math.sin(a1));
          }
          path.lineTo(cx + innerR * math.cos(a2), cy + innerR * math.sin(a2));
        }
        path.close();

        canvas.drawPath(path.shift(const Offset(0, 2.5)), shadowPaint);
        canvas.drawPath(path, bgPaint);
        canvas.drawPath(path, borderPaint);

        final bolt = Path()
          ..moveTo(cx + 2.5, cy - 10)
          ..lineTo(cx - 6, cy + 1)
          ..lineTo(cx - 1, cy + 1)
          ..lineTo(cx - 4, cy + 10)
          ..lineTo(cx + 6, cy - 1)
          ..lineTo(cx + 1, cy - 1)
          ..close();
        canvas.drawPath(bolt, whiteFill);
        break;

      case 'copel-truck':
      case 'field-truck':
        // Veículo de Navegação de Campo (Visão Superior Canvas - Ciano Elétrico / Navy)
        const primaryColor = Color(0xFF0284C7); // Sky Blue / Cyan
        const darkGlassColor = Color(0xFF0F172A); // Vidros escuros
        const roofDetailsColor = Color(0xFFE2E8F0); // Teto / Detalhes brancos

        // 1. Sombra do veículo no chão
        final truckShadow = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx + 2.0, cy + 4.0), width: 48, height: 96),
          const Radius.circular(12.0),
        );
        canvas.drawRRect(truckShadow, shadowPaint);

        // 2. Corpo Principal do Veículo (Sky Blue FieldGrid)
        final bodyPaint = Paint()
          ..color = primaryColor
          ..style = PaintingStyle.fill;

        final truckBody = RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(cx, cy), width: 44, height: 92),
          const Radius.circular(10.0),
        );
        canvas.drawRRect(truckBody, bodyPaint);

        // 3. Pára-brisa Dianteiro (Vidro escuro)
        final glassPaint = Paint()
          ..color = darkGlassColor
          ..style = PaintingStyle.fill;

        final windshieldRect = RRect.fromRectAndCorners(
          Rect.fromLTRB(cx - 17, cy - 34, cx + 17, cy - 20),
          topLeft: const Radius.circular(5.0),
          topRight: const Radius.circular(5.0),
          bottomLeft: const Radius.circular(3.0),
          bottomRight: const Radius.circular(3.0),
        );
        canvas.drawRRect(windshieldRect, glassPaint);

        // 4. Vidro Traseiro
        final rearWindowRect = RRect.fromRectAndRadius(
          Rect.fromLTRB(cx - 15, cy + 28, cx + 15, cy + 36),
          const Radius.circular(3.0),
        );
        canvas.drawRRect(rearWindowRect, glassPaint);

        // 5. Teto Solar / Marcação Superior (Branco/Cinza Claro)
        final roofPaint = Paint()
          ..color = roofDetailsColor
          ..style = PaintingStyle.fill;

        final roofRect = RRect.fromRectAndRadius(
          Rect.fromLTRB(cx - 14, cy - 14, cx + 14, cy + 22),
          const Radius.circular(4.0),
        );
        canvas.drawRRect(roofRect, roofPaint);

        // Texto COPEL no Teto
        final textPainter = TextPainter(
          text: const TextSpan(
            text: 'COPEL',
            style: TextStyle(
              color: Color(0xFF0F172A),
              fontSize: 7.5,
              fontWeight: FontWeight.w900,
              fontFamily: 'sans-serif',
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        textPainter.paint(
          canvas,
          Offset(cx - textPainter.width / 2, cy + 2 - textPainter.height / 2),
        );

        // 6. Retrovisores
        final leftMirror = RRect.fromRectAndRadius(
          Rect.fromLTRB(cx - 24, cy - 28, cx - 21, cy - 18),
          const Radius.circular(2.0),
        );
        final rightMirror = RRect.fromRectAndRadius(
          Rect.fromLTRB(cx + 21, cy - 28, cx + 24, cy - 18),
          const Radius.circular(2.0),
        );
        canvas.drawRRect(leftMirror, bodyPaint);
        canvas.drawRRect(rightMirror, bodyPaint);

        // 7. Borda Externa Branca do Veículo (Contorno)
        final carBorderPaint = Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;

        canvas.drawRRect(truckBody, carBorderPaint);
        break;

      case 'pin-origin':
        drawPin(pinColor: const Color(0xFF10B981));
        break;

      case 'pin-destination':
        drawPin(pinColor: const Color(0xFFEF4444));
        break;

      case 'pin-waypoint':
        drawPin(pinColor: const Color(0xFFF97316));
        break;

      case 'polyline-arrow':
        final arrowPath = Path()
          ..moveTo(cx - 10, cy - 12)
          ..lineTo(cx + 8, cy)
          ..lineTo(cx - 10, cy + 12)
          ..lineTo(cx - 4, cy);

        final arrowPaint = Paint()
          ..color = Colors.white
          ..style = PaintingStyle.fill;

        final arrowStroke = Paint()
          ..color = const Color(0xFF0369A1)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;

        canvas.drawPath(arrowPath, arrowStroke);
        canvas.drawPath(arrowPath, arrowPaint);
        break;

      case 'highlight':
      default:
        drawPin(pinColor: const Color(0xFFEF4444));
        break;
    }

    final picture = recorder.endRecording();
    final img = await picture.toImage(width.toInt(), height.toInt());
    final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    _iconCache[cacheKey] = bytes;
    return bytes;
  }
}
