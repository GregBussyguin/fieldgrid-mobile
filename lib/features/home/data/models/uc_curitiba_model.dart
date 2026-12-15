class UcCuritibaModel {
  final String isnUc; // ISN_UC (Número da UC)
  final String? codLocal; // COD_LOCAL_UC
  final String? regional; // REGIONAL (ex: SDL)
  final String? tipo; // TIPO (ex: RESIDENCIAL, COMERCIAL)
  final String? nomeCliente; // NOME_CLIENTE / RAZAO_SOCIAL
  final String? cpfCnpj; // CPF / CNPJ / DOCUMENTO
  final String? endereco; // ENDERECO / LOGRADOURO
  final String? bairro; // BAIRRO
  final double latitude;
  final double longitude;

  UcCuritibaModel({
    required this.isnUc,
    this.codLocal,
    this.regional,
    this.tipo,
    this.nomeCliente,
    this.cpfCnpj,
    this.endereco,
    this.bairro,
    required this.latitude,
    required this.longitude,
  });

  factory UcCuritibaModel.fromMap(Map<String, dynamic> map) {
    return UcCuritibaModel(
      isnUc: map['isn_uc']?.toString() ?? '',
      codLocal: map['cod_local']?.toString(),
      regional: map['regional']?.toString(),
      tipo: map['tipo']?.toString(),
      nomeCliente: map['nome_cliente']?.toString() ?? map['nome']?.toString(),
      cpfCnpj: map['cpf_cnpj']?.toString() ?? map['documento']?.toString(),
      endereco: map['endereco']?.toString() ?? map['logradouro']?.toString(),
      bairro: map['bairro']?.toString(),
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
    );
  }
}
