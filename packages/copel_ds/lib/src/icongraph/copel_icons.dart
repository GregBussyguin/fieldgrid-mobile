import 'package:copel_ds/gen/assets.gen.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Widget helper para renderizar ícones SVG do copel_ds.
///
/// Uso: `CopelIcons.svg(Assets.icons.checkOk,
/// size: 24, color: colors.primaryAction)`
///
/// Para manter retrocompatibilidade, os métodos nomeados do legado são mantidos
/// como aliases — novos componentes devem usar
/// `CopelIcons.svg(Assets.icons.*)`.
class CopelIcons {
  const CopelIcons._();

  /// Método base — renderiza qualquer asset SVG do [Assets.icons].
  ///
  /// Exemplo:
  /// ```dart
  /// CopelIcons.svg(Assets.icons.checkOk, size: 24,
  /// color: context.copelColors.primaryAction)
  /// ```
  static Widget svg(String asset, {double size = 24, Color? color}) =>
      SvgPicture.asset(
        asset,
        width: size,
        height: size,
        colorFilter: color != null
            ? ColorFilter.mode(color, BlendMode.srcIn)
            : null,
      );

  // ─── Aliases de compatibilidade (legado) ─────────────────────────────────
  // Novos ícones: use CopelIcons.svg(Assets.icons.<nome>) diretamente.

  static Widget aderirFaturaDigitalCelularCifrao({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.aderirFaturaDigitalCelularCifrao,
    size: size,
    color: color,
  );

  static Widget adicionarCircleMais({double size = 24, Color? color}) =>
      svg(Assets.icons.adicionarCircleMais, size: size, color: color);

  static Widget adicionarPlusCirculo({double size = 24, Color? color}) =>
      svg(Assets.icons.adicionarPlusCirculo, size: size, color: color);

  static Widget adicionarUsuario({double size = 24, Color? color}) =>
      svg(Assets.icons.adicionarUsuario, size: size, color: color);

  static Widget ajudaInterrogacaoCirculo({double size = 24, Color? color}) =>
      svg(Assets.icons.ajudaInterrogacaoCirculo, size: size, color: color);

  static Widget alertaCirculo({double size = 24, Color? color}) =>
      svg(Assets.icons.alertaCirculo, size: size, color: color);

  static Widget alertaDenunciaAviso({double size = 24, Color? color}) =>
      svg(Assets.icons.alertaDenunciaAviso, size: size, color: color);

  static Widget alterarSenhaCadeado({double size = 24, Color? color}) =>
      svg(Assets.icons.alterarSenhaCadeado, size: size, color: color);

  static Widget alterarTitularidadeUsuarios({double size = 24, Color? color}) =>
      svg(Assets.icons.alterarTitularidadeUsuarios, size: size, color: color);

  static Widget ambulanceAmbulancia({double size = 24, Color? color}) =>
      svg(Assets.icons.ambulanceAmbulancia, size: size, color: color);

  static Widget anexoAnexar({double size = 24, Color? color}) =>
      svg(Assets.icons.anexoAnexar, size: size, color: color);

  static Widget arrastarCimaBaixo({double size = 24, Color? color}) =>
      svg(Assets.icons.arrastarCimaBaixo, size: size, color: color);

  static Widget arrastarDireita({double size = 24, Color? color}) =>
      svg(Assets.icons.arrastarDireita, size: size, color: color);

  static Widget arrastarEsquerda({double size = 24, Color? color}) =>
      svg(Assets.icons.arrastarEsquerda, size: size, color: color);

  static Widget assistPetPata({double size = 24, Color? color}) =>
      svg(Assets.icons.assistPetPata, size: size, color: color);

  static Widget atendimentoConsultaMed({double size = 24, Color? color}) =>
      svg(Assets.icons.atendimentoConsultaMed, size: size, color: color);

  static Widget bandeiraVermelhaTarifaVerdeAmarela({
    double size = 24,
    Color? color,
  }) => svg(Assets.icons.bandeiraTarifaria, size: size, color: color);

  static Widget biometriaImpressaoDigital({double size = 24, Color? color}) =>
      svg(Assets.icons.biometriaImpressaoDigital, size: size, color: color);

  static Widget biometriaFaceId({double size = 24, Color? color}) =>
      svg(Assets.icons.biometriaFaceId, size: size, color: color);

  static Widget borracha({double size = 24, Color? color}) =>
      svg(Assets.icons.borracha, size: size, color: color);

  static Widget calendarioCifraoCopy({double size = 24, Color? color}) =>
      svg(Assets.icons.calendarioCifraoCopy, size: size, color: color);

  static Widget calendarioData({double size = 24, Color? color}) =>
      svg(Assets.icons.calendarioData, size: size, color: color);

  static Widget calendarioCifrao({double size = 24, Color? color}) =>
      svg(Assets.icons.calendarioCifrao, size: size, color: color);

  static Widget cameraFotoImagem({double size = 24, Color? color}) =>
      svg(Assets.icons.cameraFotoImagem, size: size, color: color);

  static Widget caminhaoServicoTecnico({double size = 24, Color? color}) =>
      svg(Assets.icons.caminhaoServicoTecnico, size: size, color: color);

  static Widget candleVelaFuneral({double size = 24, Color? color}) =>
      svg(Assets.icons.candleVelaFuneral, size: size, color: color);

  static Widget caretBaixo({double size = 24, Color? color}) =>
      svg(Assets.icons.caretBaixo, size: size, color: color);

  static Widget caretCima({double size = 24, Color? color}) =>
      svg(Assets.icons.caretCima, size: size, color: color);

  static Widget caretEsquerda({double size = 24, Color? color}) =>
      svg(Assets.icons.caretEsquerda, size: size, color: color);

  static Widget caretDireita({double size = 24, Color? color}) =>
      svg(Assets.icons.caretDireita, size: size, color: color);

  static Widget cartaoCreditoPagamentoCard({double size = 24, Color? color}) =>
      svg(Assets.icons.cartaoCreditoPagamentoCard, size: size, color: color);

  static Widget casaHomeInicioSeguroResidencial({
    double size = 24,
    Color? color,
  }) => svg(Assets.icons.casaHomeInicioResidencia, size: size, color: color);

  static Widget casaSeguroResidencial({double size = 24, Color? color}) =>
      svg(Assets.icons.casaSeguroResidencial, size: size, color: color);

  static Widget casaLoopTroca({double size = 24, Color? color}) =>
      svg(Assets.icons.casaTrocarLoop, size: size, color: color);

  static Widget checkOkCirculo({double size = 24, Color? color}) =>
      svg(Assets.icons.checkOkCirculo, size: size, color: color);

  static Widget checkOk({double size = 24, Color? color}) =>
      svg(Assets.icons.checkOk, size: size, color: color);

  static Widget cifraoDinheiroTarifa({double size = 24, Color? color}) =>
      svg(Assets.icons.cifraoDinheiroTarifa, size: size, color: color);

  static Widget codigoBarras({double size = 24, Color? color}) =>
      svg(Assets.icons.codigoBarras, size: size, color: color);

  static Widget compartilharShareEnviar({double size = 24, Color? color}) =>
      svg(Assets.icons.compartilharShare, size: size, color: color);

  static Widget comprasSucesso({double size = 24, Color? color}) =>
      svg(Assets.icons.comprasSucesso, size: size, color: color);

  static Widget coneManutencaoAtencao({double size = 24, Color? color}) =>
      svg(Assets.icons.coneManutencao, size: size, color: color);

  static Widget configuracoesCog({double size = 24, Color? color}) =>
      svg(Assets.icons.configuracoesCog, size: size, color: color);

  static Widget consumoConscienteEco({double size = 24, Color? color}) =>
      svg(Assets.icons.casaConsumoConscienteEco, size: size, color: color);

  static Widget contratoArquivoFileCortado({double size = 24, Color? color}) =>
      svg(
        Assets.icons.contratoArquivoIndisponivelDesabilitado,
        size: size,
        color: color,
      );

  static Widget contratoArquivoFile({double size = 24, Color? color}) =>
      svg(Assets.icons.contratoDocArquivoFile, size: size, color: color);

  static Widget copelLogo({double size = 24, Color? color}) =>
      svg(Assets.icons.copelLogo, size: size, color: color);

  static Widget copiarCopy({double size = 24, Color? color}) =>
      svg(Assets.icons.copiarCopy, size: size, color: color);

  static Widget coracaoSeguroVida({double size = 24, Color? color}) =>
      svg(Assets.icons.coracaoHeart, size: size, color: color);

  static Widget coracaoAureolaSeguroVida({double size = 24, Color? color}) =>
      svg(Assets.icons.coracaoAureolaSeguroVida, size: size, color: color);

  static Widget debitoAutomaticoSincronizar({double size = 24, Color? color}) =>
      svg(Assets.icons.debitoAutomaticoSincronizar, size: size, color: color);

  static Widget denuncia({double size = 24, Color? color}) =>
      svg(Assets.icons.denuncia, size: size, color: color);

  static Widget desligarDesligamento({double size = 24, Color? color}) =>
      svg(Assets.icons.desligarDesligamento, size: size, color: color);

  static Widget dinheiroCash({double size = 24, Color? color}) =>
      svg(Assets.icons.dinheiroCashNota, size: size, color: color);

  static Widget disabledInvalidezPcd({double size = 24, Color? color}) =>
      svg(Assets.icons.disabledInvalidezPcd, size: size, color: color);

  static Widget doctorMedicoVet({double size = 24, Color? color}) =>
      svg(Assets.icons.doctorMedicoVet, size: size, color: color);

  static Widget downloadBaixar({double size = 24, Color? color}) =>
      svg(Assets.icons.downloadBaixar, size: size, color: color);

  static Widget editarAlterarAtualizar({double size = 24, Color? color}) =>
      svg(Assets.icons.editarAlterarAtualizar, size: size, color: color);

  static Widget editarAtualizarLapis({double size = 24, Color? color}) =>
      svg(Assets.icons.editarAtualizarLapis, size: size, color: color);

  static Widget editarUsuarioPerfilUser({double size = 24, Color? color}) =>
      svg(Assets.icons.editarUsuarioPerfilUser, size: size, color: color);

  static Widget ellipse242({double size = 24, Color? color}) =>
      svg(Assets.icons.ellipse242, size: size, color: color);

  static Widget ellipse243({double size = 24, Color? color}) =>
      svg(Assets.icons.ellipse243, size: size, color: color);

  static Widget eficienciaEnergeticaBateriaEco({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.eficienciaEnergeticaBateriaEco,
    size: size,
    color: color,
  );

  static Widget email({double size = 24, Color? color}) =>
      svg(Assets.icons.email, size: size, color: color);

  static Widget energiaLuzRaio({double size = 24, Color? color}) =>
      svg(Assets.icons.energiaLuzRaio, size: size, color: color);

  static Widget escanearCodigoBarras({double size = 24, Color? color}) =>
      svg(Assets.icons.escanearCodigoBarras, size: size, color: color);

  static Widget estrela({double size = 24, Color? color}) =>
      svg(Assets.icons.estrela, size: size, color: color);

  static Widget estrelaDegrade({double size = 24, Color? color}) =>
      svg(Assets.icons.estrelasDegrade, size: size, color: color);

  static Widget faltaEnergiaLuzCorteRaio({double size = 24, Color? color}) =>
      svg(Assets.icons.faltaEnergiaLuzCorteRaio, size: size, color: color);

  static Widget faturaConta({double size = 24, Color? color}) =>
      svg(Assets.icons.faturaConta, size: size, color: color);

  static Widget faturaPagamentoConta({double size = 24, Color? color}) =>
      svg(Assets.icons.faturaPagamentoConta, size: size, color: color);

  static Widget faturaPesquisa({double size = 24, Color? color}) =>
      svg(Assets.icons.faturaPesquisar, size: size, color: color);

  static Widget fecharCirculoX({double size = 24, Color? color}) =>
      svg(Assets.icons.fecharCirculoX, size: size, color: color);

  static Widget fecharX({double size = 24, Color? color}) =>
      svg(Assets.icons.fecharX, size: size, color: color);

  static Widget filtroOutline({double size = 24, Color? color}) =>
      svg(Assets.icons.filtroOutline, size: size, color: color);

  static Widget fireFogo({double size = 24, Color? color}) =>
      svg(Assets.icons.fireFogo, size: size, color: color);

  static Widget flechaEsquerdaSeta({double size = 24, Color? color}) =>
      svg(Assets.icons.flechaEsquerdaSeta, size: size, color: color);

  static Widget flexaDireitaSeta({double size = 24, Color? color}) =>
      svg(Assets.icons.flexaDireitaSeta, size: size, color: color);

  static Widget galeriaImagens({double size = 24, Color? color}) =>
      svg(Assets.icons.galeriaImagens, size: size, color: color);

  static Widget groupGrupoFamilyFamilia({double size = 24, Color? color}) =>
      svg(Assets.icons.groupGrupoFamilyFamilia, size: size, color: color);

  static Widget historicoFaturas({double size = 24, Color? color}) =>
      svg(Assets.icons.historicoFaturas, size: size, color: color);

  static Widget historicoGraficoBarrasFaturas2({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.historicoGraficoBarrasFaturas2,
    size: size,
    color: color,
  );

  static Widget historicoGraficoBarrasFaturas({
    double size = 24,
    Color? color,
  }) =>
      svg(Assets.icons.historicoGraficoBarrasFaturas, size: size, color: color);

  static Widget hospital({double size = 24, Color? color}) =>
      svg(Assets.icons.hospital, size: size, color: color);

  static Widget iconSofaFurniture({double size = 24, Color? color}) =>
      svg(Assets.icons.iconSofaFurniture, size: size, color: color);

  static Widget industriaFabricaProducao({double size = 24, Color? color}) =>
      svg(Assets.icons.industriaFabricaProducao, size: size, color: color);

  static Widget informacaoInfo({double size = 24, Color? color}) =>
      svg(Assets.icons.informacaoInfo, size: size, color: color);

  static Widget informarAutoleitura({double size = 24, Color? color}) =>
      svg(Assets.icons.informarAutoleitura, size: size, color: color);

  static Widget interrogacaoFaq({double size = 24, Color? color}) =>
      svg(Assets.icons.interrogacaoFaq, size: size, color: color);

  static Widget keyChaveChaveiro({double size = 24, Color? color}) =>
      svg(Assets.icons.keyChaveChaveiro, size: size, color: color);

  static Widget likeThumbsUp({double size = 24, Color? color}) =>
      svg(Assets.icons.likeThumbsUp, size: size, color: color);

  static Widget linkExternoAbaAbrir({double size = 24, Color? color}) =>
      svg(Assets.icons.linkExternoAbaAbrir, size: size, color: color);

  static Widget listaPrioridadeOrdem({double size = 24, Color? color}) =>
      svg(Assets.icons.listaPrioridadeOrdem, size: size, color: color);

  static Widget lixeiraDeletarRemover({double size = 24, Color? color}) =>
      svg(Assets.icons.lixeiraDeletarRemover, size: size, color: color);

  static Widget locaisAtendimentoPinGeolocalizacao({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.locaisAtendimentoPinGeolocalizacao,
    size: size,
    color: color,
  );

  static Widget logoutSair({double size = 24, Color? color}) =>
      svg(Assets.icons.logoutSair, size: size, color: color);

  static Widget loopRefresh({double size = 24, Color? color}) =>
      svg(Assets.icons.loopRefresh, size: size, color: color);

  static Widget luaMoon({double size = 24, Color? color}) =>
      svg(Assets.icons.luaMoon, size: size, color: color);

  static Widget luzLampadaLigacao({double size = 24, Color? color}) =>
      svg(Assets.icons.luzLampadaLigacao, size: size, color: color);

  static Widget medicalRecordProntuario({double size = 24, Color? color}) =>
      svg(Assets.icons.medicalRecordProntuario, size: size, color: color);

  static Widget menuHamburguer({double size = 24, Color? color}) =>
      svg(Assets.icons.menuHamburguer, size: size, color: color);

  static Widget menuOpcoesCategoria({double size = 24, Color? color}) =>
      svg(Assets.icons.menuOpcoesCategorias, size: size, color: color);

  static Widget mercadoLivre({double size = 24, Color? color}) =>
      svg(Assets.icons.mercadoLivreEnergiaLoja, size: size, color: color);

  static Widget minhageracaoEnergiaSolarMicromini({
    double size = 24,
    Color? color,
  }) =>
      svg(Assets.icons.geracaoEnergiaSolarMicroMini, size: size, color: color);

  static Widget mobileCelularDevice({double size = 24, Color? color}) =>
      svg(Assets.icons.mobileCelularDevice, size: size, color: color);

  static Widget moodFeliz({double size = 24, Color? color}) =>
      svg(Assets.icons.moodFeliz, size: size, color: color);

  static Widget moodInfeliz({double size = 24, Color? color}) =>
      svg(Assets.icons.moodInfeliz, size: size, color: color);

  static Widget moodInsatisfeito({double size = 24, Color? color}) =>
      svg(Assets.icons.moodInsatisfeito, size: size, color: color);

  static Widget moodNeutro({double size = 24, Color? color}) =>
      svg(Assets.icons.moodNeutro, size: size, color: color);

  static Widget moodSatisfeito({double size = 24, Color? color}) =>
      svg(Assets.icons.moodSatisfeito, size: size, color: color);

  static Widget notificacaoSininho({double size = 24, Color? color}) =>
      svg(Assets.icons.notificacaoSininho, size: size, color: color);

  static Widget olhoAbertoVisualizar({double size = 24, Color? color}) =>
      svg(Assets.icons.olhoAbertoVisualizar, size: size, color: color);

  static Widget olhoCortadoOcultar({double size = 24, Color? color}) =>
      svg(Assets.icons.olhoCortadoCircular, size: size, color: color);

  static Widget ordenarSort({double size = 24, Color? color}) =>
      svg(Assets.icons.ordenarFiltrarSort, size: size, color: color);

  static Widget ouvidoria({double size = 24, Color? color}) =>
      svg(Assets.icons.ouvidoria, size: size, color: color);

  static Widget pararParadoStop({double size = 24, Color? color}) =>
      svg(Assets.icons.pararParadoStop, size: size, color: color);

  static Widget parcelarDividasCifrao({double size = 24, Color? color}) =>
      svg(Assets.icons.parcelarDividasCifrao, size: size, color: color);

  static Widget pastaArquivoMidia({double size = 24, Color? color}) =>
      svg(Assets.icons.pastaArquivoMidia, size: size, color: color);

  static Widget pillRemedio({double size = 24, Color? color}) =>
      svg(Assets.icons.pillRemedio, size: size, color: color);

  static Widget pinCasaHomeUc({double size = 24, Color? color}) =>
      svg(Assets.icons.pinCasaHomeUc, size: size, color: color);

  static Widget pix({double size = 24, Color? color}) =>
      svg(Assets.icons.pixLogo, size: size, color: color);

  static Widget porcentagemPercent({double size = 24, Color? color}) =>
      svg(Assets.icons.porcentagemPercent, size: size, color: color);

  static Widget posteLuzIluminacaoPublica({double size = 24, Color? color}) =>
      svg(Assets.icons.posteLuzIluminacaoPublica, size: size, color: color);

  static Widget pranchetaCheck({double size = 24, Color? color}) =>
      svg(Assets.icons.pranchetaCheck, size: size, color: color);

  static Widget pranchetaRelatorio({double size = 24, Color? color}) =>
      svg(Assets.icons.pranchetaRelatorio, size: size, color: color);

  static Widget printImprimir({double size = 24, Color? color}) =>
      svg(Assets.icons.printImprimir, size: size, color: color);

  static Widget questionarioAssinatura({double size = 24, Color? color}) =>
      svg(Assets.icons.questionarioAssinatura, size: size, color: color);

  static Widget reiRedeEletricaInteligente({double size = 24, Color? color}) =>
      svg(Assets.icons.reiRedeEletricaInteligente, size: size, color: color);

  static Widget reiStar({double size = 24, Color? color}) =>
      svg(Assets.icons.reiStar, size: size, color: color);

  static Widget relatorioPrancheta({double size = 24, Color? color}) =>
      svg(Assets.icons.relatorioPrancheta, size: size, color: color);

  static Widget religacaoRestartReiniciar({double size = 24, Color? color}) =>
      svg(Assets.icons.religacaoRestartReiniciar, size: size, color: color);

  static Widget reload({double size = 24, Color? color}) =>
      svg(Assets.icons.reloadRecarregarAtualizar, size: size, color: color);

  static Widget relogioTempoAguardo({double size = 24, Color? color}) =>
      svg(Assets.icons.relogioTempoAguardo, size: size, color: color);

  static Widget retornarVoltarSeta({double size = 24, Color? color}) =>
      svg(Assets.icons.retornarVoltarSeta, size: size, color: color);

  static Widget ruralTratorCampo({double size = 24, Color? color}) =>
      svg(Assets.icons.ruralTratorCampo, size: size, color: color);

  static Widget seguroEscudo({double size = 24, Color? color}) =>
      svg(Assets.icons.seguroEscudo, size: size, color: color);

  static Widget seguroPrestamistaEscudoDinheiro({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.seguroPrestamistaEscudoDinheiro,
    size: size,
    color: color,
  );

  static Widget seguroRespCivilFamiliar({double size = 24, Color? color}) =>
      svg(Assets.icons.seguroRespCivilFamiliar, size: size, color: color);

  static Widget servicosOnlineWeb({double size = 24, Color? color}) =>
      svg(Assets.icons.servicosOnlineWeb, size: size, color: color);

  static Widget setaBaixo({double size = 24, Color? color}) =>
      svg(Assets.icons.setaBaixo, size: size, color: color);

  static Widget setaCima({double size = 24, Color? color}) =>
      svg(Assets.icons.setaCima, size: size, color: color);

  static Widget setaDireita({double size = 24, Color? color}) =>
      svg(Assets.icons.setaDireita, size: size, color: color);

  static Widget setaEsquerda({double size = 24, Color? color}) =>
      svg(Assets.icons.setaEsquerda, size: size, color: color);

  static Widget simuladorConsumoCalculadora({double size = 24, Color? color}) =>
      svg(Assets.icons.simuladorConsumoCalculadora, size: size, color: color);

  static Widget simuladorConsumo({double size = 24, Color? color}) =>
      svg(Assets.icons.simuladorConsumo, size: size, color: color);

  static Widget siteDesktop({double size = 24, Color? color}) =>
      svg(Assets.icons.siteDesktop, size: size, color: color);

  static Widget sobreposicaoTela({double size = 24, Color? color}) =>
      svg(Assets.icons.sobreposicaoTela, size: size, color: color);

  static Widget tablerIconAntenna({double size = 24, Color? color}) =>
      svg(Assets.icons.tablerIconAntenna, size: size, color: color);

  static Widget tablerIconBabyCarriage({double size = 24, Color? color}) =>
      svg(Assets.icons.tablerIconBabyCarriage, size: size, color: color);

  static Widget telefoneLigacao({double size = 24, Color? color}) =>
      svg(Assets.icons.telefoneLigacao, size: size, color: color);

  static Widget tempo({double size = 24, Color? color}) =>
      svg(Assets.icons.tempoRelogioCronometroTime, size: size, color: color);

  static Widget tomadaCortada({double size = 24, Color? color}) =>
      svg(Assets.icons.tomadaCortada, size: size, color: color);

  static Widget tomada({double size = 24, Color? color}) =>
      svg(Assets.icons.tomada, size: size, color: color);

  static Widget toolFerramentaFixConsertarReparo({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.toolFerramentaFixConsertarReparo,
    size: size,
    color: color,
  );

  static Widget toothDenteOdontologia({double size = 24, Color? color}) =>
      svg(Assets.icons.toothDenteOdontologia, size: size, color: color);

  static Widget tresPontosHorizontal({double size = 24, Color? color}) =>
      svg(Assets.icons.tresPontosHorizontal, size: size, color: color);

  static Widget tresPontosVertical({double size = 24, Color? color}) =>
      svg(Assets.icons.tresPontosVertical, size: size, color: color);

  static Widget trocarSubstituirHorizontal({double size = 24, Color? color}) =>
      svg(Assets.icons.trocarSubstituirHorizontal, size: size, color: color);

  static Widget trocarUsuario({double size = 24, Color? color}) =>
      svg(Assets.icons.trocarUsuario, size: size, color: color);

  static Widget tutorialPlay({double size = 24, Color? color}) =>
      svg(Assets.icons.tutorialPlay, size: size, color: color);

  static Widget unlockCadeado({double size = 24, Color? color}) =>
      svg(Assets.icons.unlockCadeado, size: size, color: color);

  static Widget uploadArquivoNuvem({double size = 24, Color? color}) =>
      svg(Assets.icons.uploadArquivoNuvem, size: size, color: color);

  static Widget uploadEnviar({double size = 24, Color? color}) =>
      svg(Assets.icons.uploadEnviar, size: size, color: color);

  static Widget usuarioUser({double size = 24, Color? color}) =>
      svg(Assets.icons.usuarioUser, size: size, color: color);

  static Widget valveValvulaPlumbingEncanamento({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.valveValvulaPlumbingEncanamento,
    size: size,
    color: color,
  );

  static Widget vectorError({double size = 24, Color? color}) =>
      svg(Assets.icons.vectorError, size: size, color: color);

  static Widget vencimentoFaturasCalendario({double size = 24, Color? color}) =>
      svg(Assets.icons.calendarioVencimentoFaturas, size: size, color: color);

  static Widget vendavalVentoWind({double size = 24, Color? color}) =>
      svg(Assets.icons.vendavalVentoWind, size: size, color: color);

  static Widget waterLeakVazamentoEncanamento({
    double size = 24,
    Color? color,
  }) => svg(
    Assets.icons.waterLeakVazamentoEncanamento,
    size: size,
    color: color,
  );

  static Widget whatsapp({double size = 24, Color? color}) =>
      svg(Assets.icons.whatsapp, size: size, color: color);

  static Widget windowJanelaVidraceiro({double size = 24, Color? color}) =>
      svg(Assets.icons.windowJanelaVidraceiro, size: size, color: color);

  static Widget estrelas({double size = 24, Color? color}) =>
      svg(Assets.icons.estrelas, size: size, color: color);

  static Widget estrelasDegrade({double size = 24, Color? color}) =>
      svg(Assets.icons.estrelasDegrade, size: size, color: color);

  static Widget gratidao({double size = 24, Color? color}) =>
      svg(Assets.icons.gratidao, size: size, color: color);

  static Widget star2({double size = 24, Color? color}) =>
      svg(Assets.icons.star2, size: size, color: color);

  static Widget flechaCimaSeta({double size = 24, Color? color}) =>
      svg(Assets.icons.flechaCimaSeta, size: size, color: color);

  static Widget quadrado({double size = 24, Color? color}) =>
      svg(Assets.icons.quadrado, size: size, color: color);

  static Widget likeThumbsDown({double size = 24, Color? color}) =>
      svg(Assets.icons.likeThumbsDown, size: size, color: color);

  static Widget folhaEcoRenovavel({double size = 24, Color? color}) =>
      svg(Assets.icons.folhaEcoRenovavel, size: size, color: color);

  static Widget alvoObjetivoDardo({double size = 24, Color? color}) =>
      svg(Assets.icons.alvoObjetivoDardo, size: size, color: color);

  static Widget casaEnergiaCompetitividade({double size = 24, Color? color}) =>
      svg(Assets.icons.casaEnergiaCompetitividade, size: size, color: color);

  static Widget contratoDocArquivo({double size = 24, Color? color}) =>
      svg(Assets.icons.contratoDocArquivo, size: size, color: color);

  static Widget economiaEnergia({double size = 24, Color? color}) =>
      svg(Assets.icons.economiaEnergia, size: size, color: color);

  static Widget porcoPorquinhoEconomiaMoeda({double size = 24, Color? color}) =>
      svg(Assets.icons.porcoPorquinhoEconomiaMoeda, size: size, color: color);

  static Widget likeThumbsUpFilled({double size = 24, Color? color}) =>
      svg(Assets.icons.likeThumbsUpFilled, size: size, color: color);

  static Widget likeThumbsDownFilled({double size = 24, Color? color}) =>
      svg(Assets.icons.likeThumbsDownFilled, size: size, color: color);

  static Widget relogioTempoAguarde({double size = 24, Color? color}) =>
      svg(Assets.icons.relogioTempoAguarde, size: size, color: color);

  // ─── Ícones de Navigation Bar ────────────────────────────────────────────

  static Widget navbarInicio({double size = 24, Color? color}) =>
      svg(Assets.icons.navbarInicio, size: size, color: color);

  static Widget navbarMinhaEnergia({double size = 24, Color? color}) =>
      svg(Assets.icons.navbarMinhaEnergia, size: size, color: color);

  static Widget navbarSeguros({double size = 24, Color? color}) =>
      svg(Assets.icons.navbarSeguros, size: size, color: color);

  static Widget navbarOpcoes({double size = 24, Color? color}) =>
      svg(Assets.icons.navbarOpcoes, size: size, color: color);
}

// Alias de retrocompatibilidade — mantém código existente compilando.
// Novos componentes devem usar CopelIcons diretamente.
typedef CopelIconsSvg = CopelIcons;
