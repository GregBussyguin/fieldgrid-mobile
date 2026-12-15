abstract class HomeStrings {
  // Modal titles
  static const String ucModalTitle = 'Unidade Consumidora (UC)';
  static const String capacitorModalTitle = 'Detalhes do Ativo Capacitor';
  static const String chaveModalTitle = 'Chave';
  static const String transformadorModalTitle = 'Transformador';
  static const String posteModalTitle = 'Poste';
  static const String alimentadorModalTitle = 'Ponto Alimentador';
  static const String subestacaoModalTitle = 'Subestação';
  static const String multiAssetModalTitle = 'Ativos no Local';
  static const String mapLayersTitle = 'Camadas do Mapa';
  static const String routePreviewModalTitle = 'Resumo da Rota';

  // Common UI labels
  static const String startNavigation = 'Iniciar Navegação';
  static const String assetNotFound = 'Ativo, UC ou coordenada não encontrada.';
  static const String loadingAssets = 'Carregando ativos...';
  static const String searchPlaceholder =
      'Busque por endereço UC, rede elétrica ou postes';
  static const String searchedBadge = 'Pesquisada';
  static const String notInformed = 'Não informado';
  static const String notAvailable = 'N/I';
  static const String invalidCoordinateFormat =
      'Formato inválido! Use: Latitude, Longitude';

  // Details fields
  static const String detailId = 'ID';
  static const String detailCode = 'Código';
  static const String detailKeyType = 'Tipo de Chave';
  static const String detailCoordinates = 'Coordenadas';
  static const String detailOperatorType = 'Operador / Tipo';
  static const String detailVoltage = 'Tensão (kV)';
  static const String detailSpecification = 'Especificação';
  static const String detailGisId = 'ID GIS';
  static const String detailSubstationName = 'Nome da Subestação';
  static const String detailOperator = 'Operador';
  static const String detailOperationalVoltage = 'Tensão Operacional';
  static const String detailPointType = 'Tipo de Ponto';
  static const String detailParameter = 'Parâmetro';
  static const String detailFeeder = 'Alimentador';
  static const String detailNotMappedUcs =
      'Nenhuma UC mapeada nas proximidades deste poste.';

  // Drawer
  static const String drawerHeaderTitle = 'Equipe Teste';
  static const String drawerHeaderSubtitle = 'Operador: Teste';
  static const String drawerItemPbo = 'Ordens de Serviço';
  static const String drawerItemNvt = 'Rotas de Campo';
  static const String drawerItemPcm = 'Manutenção Programada';
  static const String drawerItemSettings = 'Configurações';
  static const String drawerItemLeaveTeam = 'Sair da Equipe';

  // Map Layers
  static const String layerCapacitorsTitle = 'Bancos de Capacitores';
  static const String layerCapacitorsSubtitle =
      'Exibir marcadores de pontos de compensação e inspeção';
  static const String layerSubestacoesTitle = 'Subestações Elétricas';
  static const String layerSubestacoesSubtitle = 'Exibir subestações da rede regional';
  static const String layerChavesTitle = 'Chaves Seccionadoras';
  static const String layerChavesSubtitle =
      'Exibir chaves e religadores da malha de distribuição';
  static const String layerTransformadoresTitle =
      'Transformadores de Distribuição';
  static const String layerTransformadoresSubtitle =
      'Exibir postos de transformação e cabines';
  static const String layerPostesTitle = 'Postes e Estruturas de Rede';
  static const String layerPostesSubtitle =
      'Exibir infraestrutura de postes e nós da rede';

  // Search Results & Helpers
  static String ucFound(String ucNumber) => 'UC Encontrada: $ucNumber';
  static String capacitorFound(String capacitorId) =>
      'Capacitor: $capacitorId';
  static String fedUcsCount(int count) => 'UCs Alimentadas ($count)';

  // Details sheets helpers
  static String buildingWithUcs(int count) => 'Edifício com $count UCs';
  static String ucRange(String first, String last) =>
      'Cobre de UC $first até UC $last';
  static String ucLabel(String uc) => 'UC: $uc';
  static String capacitorAssetTitle(String name) => 'Ativo Capacitor: $name';
  static String nodeAssetIdLabel(String id) => 'ID do Nó: $id';
  static String assetIdentificationLabel(String name) =>
      'Identificação do Ativo: $name';
  static String nodeIdentifierLabel(String id) => 'Identificador do Nó: $id';
  static String coordinatesLabel(String lat, String lng) =>
      'Coordenadas: $lat, $lng';
}
