import 'package:copel_ds/copel_ds.dart';
import 'package:flutter/material.dart';

class CopelChatAssistanceAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CopelChatAssistanceAppBar({
    required this.listActions,
    required this.leadingWidget,
    required this.titleWidget,
    super.key,
  });
  final List<Widget> listActions;
  final Widget? leadingWidget;
  final Widget? titleWidget;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      titleSpacing: 0,
      centerTitle: false,
      backgroundColor: Colors.white,
      leading: leadingWidget,
      title: titleWidget,
      actions: listActions,
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: CopelDivider(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
