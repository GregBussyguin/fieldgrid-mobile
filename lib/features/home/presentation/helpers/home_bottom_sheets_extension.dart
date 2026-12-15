import 'package:flutter/material.dart';
import 'package:fieldgrid_mobile/core/geofield_ds/geofield_ds.dart';
import 'package:fieldgrid_mobile/features/home/data/models/uc_curitiba_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/chave_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/transformador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/alimentador_model.dart';
import 'package:fieldgrid_mobile/features/home/data/models/subestacao_model.dart';
import 'package:fieldgrid_mobile/features/home/presentation/constants/home_strings.dart';
import 'package:fieldgrid_mobile/features/home/presentation/viewmodels/maps_viewmodel.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/uc_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/capacitor_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/chave_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/transformador_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/alimentador_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/subestacao_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/multi_asset_details_bottom_sheet.dart';
import 'package:fieldgrid_mobile/features/home/presentation/widgets/destination_arrival_bottom_sheet.dart';

extension HomeBottomSheetsContextX on BuildContext {
  void showUcDetails(
    List<UcCuritibaModel> ucs, {
    VoidCallback? onNavigate,
  }) {
    GeofieldModalBottomSheet.show(
      context: this,
      title: HomeStrings.ucModalTitle,
      child: UcDetailsBottomSheet(
        ucs: ucs,
        onNavigate: onNavigate,
      ),
    );
  }

  void showCapacitorDetails(
    Map<String, dynamic> capacitor, {
    VoidCallback? onNavigate,
  }) {
    final mapForModal =
        capacitor.containsKey('properties') ? capacitor : {'properties': capacitor};
    GeofieldModalBottomSheet.show(
      context: this,
      title: HomeStrings.capacitorModalTitle,
      child: CapacitorDetailsBottomSheet(
        capacitor: mapForModal,
        onNavigate: onNavigate,
      ),
    );
  }

  void showChaveDetails(ChaveModel chave, VoidCallback onNavigate) {
    GeofieldModalBottomSheet.show(
      context: this,
      title: HomeStrings.chaveModalTitle,
      child: ChaveDetailsBottomSheet(
        chave: chave,
        onNavigate: onNavigate,
      ),
    );
  }

  void showTransformadorDetails(
    TransformadorModel transformador,
    VoidCallback onNavigate,
  ) {
    GeofieldModalBottomSheet.show(
      context: this,
      title: HomeStrings.transformadorModalTitle,
      child: TransformadorDetailsBottomSheet(
        transformador: transformador,
        onNavigate: onNavigate,
      ),
    );
  }

  void showAlimentadorDetails(
    AlimentadorModel alimentador,
    List<UcCuritibaModel> ucsFed,
    VoidCallback onNavigate, {
    void Function(UcCuritibaModel uc)? onNavigateToUc,
  }) {
    GeofieldModalBottomSheet.show(
      context: this,
      title: alimentador.tipoPonto.toLowerCase() == 'poste'
          ? HomeStrings.posteModalTitle
          : HomeStrings.alimentadorModalTitle,
      child: AlimentadorDetailsBottomSheet(
        alimentador: alimentador,
        ucsFed: ucsFed,
        onNavigate: onNavigate,
        onNavigateToUc: onNavigateToUc,
      ),
    );
  }

  void showSubestacaoDetails(SubestacaoModel subestacao, VoidCallback onNavigate) {
    GeofieldModalBottomSheet.show(
      context: this,
      title: HomeStrings.subestacaoModalTitle,
      child: SubestacaoDetailsBottomSheet(
        subestacao: subestacao,
        onNavigate: onNavigate,
      ),
    );
  }

  void showMultiAssetDetails(
    GroupedAssetsAtLocation grouped, {
    required String primaryAssetType,
    required void Function(double lat, double lng) onNavigateToLocation,
  }) {
    GeofieldModalBottomSheet.show(
      context: this,
      title: HomeStrings.multiAssetModalTitle,
      child: MultiAssetDetailsBottomSheet(
        grouped: grouped,
        primaryAssetType: primaryAssetType,
        onNavigateToLocation: onNavigateToLocation,
      ),
    );
  }

  void showDestinationArrival({
    required String destinationTitle,
    required VoidCallback onDismiss,
  }) {
    bool dismissed = false;

    GeofieldModalBottomSheet.show(
      context: this,
      title: 'Chegada ao Destino',
      child: DestinationArrivalBottomSheet(
        destinationTitle: destinationTitle,
        onDismiss: () {
          dismissed = true;
          Navigator.of(this).pop();
          onDismiss();
        },
      ),
    ).then((_) {
      if (!dismissed) {
        onDismiss();
      }
    });
  }

  void showNavigationResult(
    String assetTitle,
    VoidCallback onStartNavigation, {
    VoidCallback? onCancel,
  }) {
    bool navigationStarted = false;
    final colors = copelColors;

    GeofieldModalBottomSheet.show(
      context: this,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          CopelSpacings.spacingLg,
          CopelSpacings.spacingMd,
          CopelSpacings.spacingLg,
          CopelSpacings.spacingLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.place_rounded,
                  color: colors.primaryAction,
                  size: CopelSizes.sizeLg,
                ),
                const SizedBox(width: CopelSpacings.spacingSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CopelText.bodyBoldMd(
                        text: assetTitle,
                        context: this,
                        color: colors.textPrimary,
                      ),
                      const SizedBox(height: CopelSpacings.spacing3xs),
                      CopelText.bodyRegularSm(
                        text: 'Destino selecionado',
                        context: this,
                        color: colors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: CopelSpacings.spacingLg),
            SizedBox(
              width: double.infinity,
              child: CopelButtons.primary(
                label: HomeStrings.startNavigation,
                onPressed: () {
                  navigationStarted = true;
                  Navigator.of(this).pop();
                  onStartNavigation();
                },
              ),
            ),
          ],
        ),
      ),
    ).then((_) {
      if (!navigationStarted) {
        onCancel?.call();
      }
    });
  }
}
