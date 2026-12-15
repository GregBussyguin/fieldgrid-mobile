import 'package:flutter/material.dart';
import 'package:copel_ds/copel_ds.dart';

///TODO SEE IF EVERYTHING IS DS CONSISTENT

class GeofieldDrawerItem {
  final Widget icon;
  final String title;
  final VoidCallback? onTap;
  final Color? textColor;
  final List<GeofieldDrawerItem>? subItems;

  const GeofieldDrawerItem({
    required this.icon,
    required this.title,
    this.onTap,
    this.textColor,
    this.subItems,
  });
}

class GeofieldDrawer extends StatelessWidget {
  final String headerTitle;
  final String? headerSubtitle;
  final Widget? headerAvatar;
  final List<GeofieldDrawerItem> items;
  final List<GeofieldDrawerItem>? footerItems;

  const GeofieldDrawer({
    super.key,
    required this.headerTitle,
    this.headerSubtitle,
    this.headerAvatar,
    required this.items,
    this.footerItems,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    return Drawer(
      backgroundColor: colors.pageSurface,
      child: Column(
        children: [
          // 1. Cabeçalho do Drawer
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + CopelSpacings.spacingMd,
              bottom: CopelSpacings.spacingMd,
              left: CopelSpacings.spacingMd,
              right: CopelSpacings.spacingMd,
            ),
            color: colors.primaryAction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: CopelSizes.sizeLg,
                  backgroundColor: colors.pageSurface,
                  child:
                      headerAvatar ??
                      CopelIconsSvg.usuarioUser(color: colors.primaryAction),
                ),
                const SizedBox(height: CopelSpacings.spacingSm),
                CopelText.bodyBoldLg(
                  text: headerTitle,
                  context: context,
                  color: Colors.white,
                ),
                if (headerSubtitle != null) ...[
                  const SizedBox(height: CopelSpacings.spacing2xs),
                  CopelText.bodyRegularSm(
                    text: headerSubtitle!,
                    context: context,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ],
              ],
            ),
          ),

          // 2. Lista de Itens (Suporta itens simples e expansíveis)
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                vertical: CopelSpacings.spacingXs,
              ),
              children: items
                  .map((item) => _DrawerItemTile(item: item))
                  .toList(),
            ),
          ),

          // 3. Rodapé Opcional (Ex: Sair)
          if (footerItems != null && footerItems!.isNotEmpty) ...[
            const Divider(),
            ...footerItems!.map((item) => _DrawerItemTile(item: item)),
            const SizedBox(height: CopelSpacings.spacingMd),
          ],
        ],
      ),
    );
  }
}

class _DrawerItemTile extends StatelessWidget {
  final GeofieldDrawerItem item;
  final bool isSubItem;

  const _DrawerItemTile({required this.item, this.isSubItem = false});

  @override
  Widget build(BuildContext context) {
    final colors = context.copelColors;

    // 🌟 Se o item tem subitens, renderiza um ExpansionTile encadeado
    if (item.subItems != null && item.subItems!.isNotEmpty) {
      return ExpansionTile(
        leading: SizedBox(
          width: CopelSizes.sizeLg,
          height: CopelSizes.sizeLg,
          child: item.icon,
        ),
        title: CopelText.bodyMediumMd(
          text: item.title,
          context: context,
          color: item.textColor ?? colors.textPrimary,
        ),
        iconColor: colors.primaryAction,
        collapsedIconColor: colors.iconNeutralSecondary,
        shape: const Border(), // Remove linhas divisórias extras
        collapsedShape: const Border(),
        children: item.subItems!
            .map((sub) => _DrawerItemTile(item: sub, isSubItem: true))
            .toList(),
      );
    }

    // 🌟 Se é um item final (ou subitem), renderiza um ListTile simples
    return ListTile(
      contentPadding: EdgeInsets.only(
        left: isSubItem ? CopelSpacings.spacing2xl : CopelSpacings.spacingMd,
        right: CopelSpacings.spacingMd,
      ),
      leading: SizedBox(
        width: isSubItem ? CopelSizes.sizeMd : CopelSizes.sizeLg,
        height: isSubItem ? CopelSizes.sizeMd : CopelSizes.sizeLg,
        child: item.icon,
      ),
      title: isSubItem
          ? CopelText.bodyRegularSm(
              text: item.title,
              context: context,
              color: item.textColor ?? colors.textSecondary,
            )
          : CopelText.bodyMediumMd(
              text: item.title,
              context: context,
              color: item.textColor ?? colors.textPrimary,
            ),
      onTap: item.onTap,
    );
  }
}
