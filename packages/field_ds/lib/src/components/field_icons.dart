import 'package:flutter/material.dart';

abstract class FieldIconsSvg {
  static Widget _icon(IconData iconData, {Color? color, double? size}) {
    return Icon(
      iconData,
      color: color ?? const Color(0xFF0F172A),
      size: size ?? 24.0,
    );
  }

  static Widget caretDireita({Color? color, double? size}) =>
      _icon(Icons.chevron_right_rounded, color: color, size: size);

  static Widget caretEsquerda({Color? color, double? size}) =>
      _icon(Icons.chevron_left_rounded, color: color, size: size);

  static Widget usuarioUser({Color? color, double? size}) =>
      _icon(Icons.account_circle_outlined, color: color, size: size);

  static Widget fecharX({Color? color, double? size}) =>
      _icon(Icons.close_rounded, color: color, size: size);

  static Widget alvoObjetivoDardo({Color? color, double? size}) =>
      _icon(Icons.my_location_rounded, color: color, size: size);

  static Widget caminhaoServicoTecnico({Color? color, double? size}) =>
      _icon(Icons.local_shipping_outlined, color: color, size: size);

  static Widget checkOkCirculo({Color? color, double? size}) =>
      _icon(Icons.check_circle_outline_rounded, color: color, size: size);

  static Widget configuracoesCog({Color? color, double? size}) =>
      _icon(Icons.settings_outlined, color: color, size: size);

  static Widget logoutSair({Color? color, double? size}) =>
      _icon(Icons.logout_rounded, color: color, size: size);

  static Widget loopRefresh({Color? color, double? size}) =>
      _icon(Icons.sync_rounded, color: color, size: size);

  static Widget posteLuzIluminacaoPublica({Color? color, double? size}) =>
      _icon(Icons.electric_bolt_rounded, color: color, size: size);

  static Widget pranchetaRelatorio({Color? color, double? size}) =>
      _icon(Icons.assignment_outlined, color: color, size: size);

  static Widget toolFerramentaFixConsertarReparo({Color? color, double? size}) =>
      _icon(Icons.handyman_outlined, color: color, size: size);

  static Widget menuHamburguer({Color? color, double? size}) =>
      _icon(Icons.menu_rounded, color: color, size: size);

  static Widget copelLogo({Color? color, double? size, double? width, double? height}) =>
      FieldGridLogo(size: size ?? width ?? 48.0, color: color);
}

class FieldGridLogo extends StatelessWidget {
  const FieldGridLogo({
    super.key,
    this.size = 48.0,
    this.color,
  });

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final primaryColor = color ?? const Color(0xFF0284C7);
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0284C7), Color(0xFF2563EB)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(size * 0.22),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0284C7).withValues(alpha: 0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Icon(
              Icons.bolt_rounded,
              size: size * 0.65,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FieldGrid',
              style: TextStyle(
                fontSize: size * 0.5,
                fontWeight: FontWeight.w800,
                color: primaryColor,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              'UTILITY TELEMETRY',
              style: TextStyle(
                fontSize: size * 0.2,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF64748B),
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Backward compatibility alias
typedef CopelIconsSvg = FieldIconsSvg;
