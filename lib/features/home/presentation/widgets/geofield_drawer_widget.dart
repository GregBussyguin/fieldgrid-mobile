import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/datasources/auth_local_data_storage.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';

class GeofieldDrawerWidget extends ConsumerWidget {
  const GeofieldDrawerWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.copelColors;

    return GeofieldDrawer(
      headerTitle: HomeStrings.drawerHeaderTitle,
      headerSubtitle: HomeStrings.drawerHeaderSubtitle,
      items: [
        GeofieldDrawerItem(
          icon: CopelIconsSvg.pranchetaRelatorio(color: colors.primaryAction),
          title: HomeStrings.drawerItemPbo,
          subItems: [
            GeofieldDrawerItem(
              icon: CopelIconsSvg.loopRefresh(color: colors.primaryAction),
              title: 'A',
              onTap: () {
                Navigator.pop(context);
              },
            ),
            GeofieldDrawerItem(
              icon: CopelIconsSvg.caminhaoServicoTecnico(
                color: colors.primaryAction,
              ),
              title: 'B',
              onTap: () {
                Navigator.pop(context);
              },
            ),
            GeofieldDrawerItem(
              icon: CopelIconsSvg.checkOkCirculo(color: colors.primaryAction),
              title: 'C',
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),

        GeofieldDrawerItem(
          icon: CopelIconsSvg.toolFerramentaFixConsertarReparo(
            color: colors.primaryAction,
          ),
          title: HomeStrings.drawerItemNvt,
          subItems: [
            GeofieldDrawerItem(
              icon: CopelIconsSvg.alvoObjetivoDardo(
                color: colors.primaryAction,
              ),
              title: 'A',
              onTap: () {
                Navigator.pop(context);
              },
            ),
            GeofieldDrawerItem(
              icon: CopelIconsSvg.posteLuzIluminacaoPublica(
                color: colors.primaryAction,
              ),
              title: 'B',
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),

        GeofieldDrawerItem(
          icon: CopelIconsSvg.loopRefresh(color: colors.primaryAction),
          title: HomeStrings.drawerItemPcm,
          onTap: () {
            Navigator.pop(context);
          },
        ),

        GeofieldDrawerItem(
          icon: CopelIconsSvg.configuracoesCog(
            color: colors.iconNeutralSecondary,
          ),
          title: HomeStrings.drawerItemSettings,
          onTap: () {
            Navigator.pop(context);
          },
        ),
      ],
      footerItems: [
        GeofieldDrawerItem(
          icon: CopelIconsSvg.logoutSair(color: colors.negativePrimary),
          title: HomeStrings.drawerItemLeaveTeam,
          textColor: colors.negativePrimary,
          onTap: () async {
            Navigator.pop(context);
            await ref.read(authLocalDataStorageProvider).deleteToken();
            if (context.mounted) {
              context.go('/login');
            }
          },
        ),
      ],
    );
  }
}
