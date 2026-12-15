import 'package:flutter/material.dart';
import 'package:field_ds/field_ds.dart';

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
    final colors = context.fieldColors;

    return Drawer(
      backgroundColor: colors.pageSurface,
      child: Column(
        children: [
          // 1. Cabeçalho do Drawer
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + FieldSpacings.spacingMd,
              bottom: FieldSpacings.spacingMd,
              left: FieldSpacings.spacingMd,
              right: FieldSpacings.spacingMd,
            ),
            color: colors.primaryAction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: FieldSizes.sizeLg,
                  backgroundColor: colors.pageSurface,
                  child:
                      headerAvatar ??
                      FieldIconsSvg.usuarioUser(color: colors.primaryAction),
                ),
                const SizedBox(height: FieldSpacings.spacingSm),
                FieldText.bodyBoldLg(
                  text: headerTitle,
                  context: context,
                  color: Colors.white,
                ),
                if (headerSubtitle != null) ...[
                  const SizedBox(height: FieldSpacings.spacing2xs),
                  FieldText.bodyRegularSm(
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
                vertical: FieldSpacings.spacingXs,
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
            const SizedBox(height: FieldSpacings.spacingMd),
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
    final colors = context.fieldColors;

    // 🌟 Se o item tem subitens, renderiza um ExpansionTile encadeado
    if (item.subItems != null && item.subItems!.isNotEmpty) {
      return ExpansionTile(
        leading: SizedBox(
          width: FieldSizes.sizeLg,
          height: FieldSizes.sizeLg,
          child: item.icon,
        ),
        title: FieldText.bodyMediumMd(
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
        left: isSubItem ? FieldSpacings.spacing2xl : FieldSpacings.spacingMd,
        right: FieldSpacings.spacingMd,
      ),
      leading: SizedBox(
        width: isSubItem ? FieldSizes.sizeMd : FieldSizes.sizeLg,
        height: isSubItem ? FieldSizes.sizeMd : FieldSizes.sizeLg,
        child: item.icon,
      ),
      title: isSubItem
          ? FieldText.bodyRegularSm(
              text: item.title,
              context: context,
              color: item.textColor ?? colors.textSecondary,
            )
          : FieldText.bodyMediumMd(
              text: item.title,
              context: context,
              color: item.textColor ?? colors.textPrimary,
            ),
      onTap: item.onTap,
    );
  }
}
