import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

/// Uma AppBar customizada com o fundo laranja principal da Copel,
/// o ícone de voltar à esquerda (branco), a logo da Copel no centro (branco)
/// e um slot opcional para um widget de ação/trailing (sino de notificação, etc.).
class CopelLogoAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CopelLogoAppBar({
    this.onBack,
    this.trailing,
    this.hasBottomRadius = true,
    super.key,
  });

  final VoidCallback? onBack;
  final Widget? trailing;
  final bool hasBottomRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.primaryAction,
        borderRadius: hasBottomRadius
            ? const BorderRadius.only(
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(8),
              )
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: preferredSize.height,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: CopelSpacings.spacingSm,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Material(
                    color: Colors.transparent,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: IconButton(
                      onPressed: onBack ?? () => Navigator.maybePop(context),
                      icon: CopelIcons.setaEsquerda(color: Colors.white),
                    ),
                  ),
                ),
                CopelIcons.copelLogo(size: 43, color: Colors.white),
                if (trailing != null)
                  Align(
                    alignment: Alignment.centerRight,
                    child: Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      clipBehavior: Clip.antiAlias,
                      child: trailing,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
