class AlimentadorModel {
  final String id;
  final String cod;
  final String nomeAlimentador;
  final String tipoPonto;
  final String paramPhone;
  final double latitude;
  final double longitude;
  final String tagsJson;

  AlimentadorModel({
    required this.id,
    required this.cod,
    required this.nomeAlimentador,
    required this.tipoPonto,
    required this.paramPhone,
    required this.latitude,
    required this.longitude,
    required this.tagsJson,
  });

  factory AlimentadorModel.fromMap(Map<String, dynamic> map) {
    return AlimentadorModel(
      id: map['id']?.toString() ?? '',
      cod: map['cod']?.toString() ?? '',
      nomeAlimentador: map['nome_alimentador']?.toString() ?? '',
      tipoPonto: map['tipo_ponto']?.toString() ?? '',
      paramPhone: map['param_phone']?.toString() ?? '',
      latitude: double.tryParse(map['latitude']?.toString() ?? '') ?? 0.0,
      longitude: double.tryParse(map['longitude']?.toString() ?? '') ?? 0.0,
      tagsJson: map['tags_json']?.toString() ?? '',
    );
  }
}
