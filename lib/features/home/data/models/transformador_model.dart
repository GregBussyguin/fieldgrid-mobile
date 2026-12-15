class TransformadorModel {
  final String id;
  final String cod;
  final String nome;
  final String transformador;
  final String tensaoParam;
  final String especificacao;
  final double latitude;
  final double longitude;
  final String tagsJson;

  TransformadorModel({
    required this.id,
    required this.cod,
    required this.nome,
    required this.transformador,
    required this.tensaoParam,
    required this.especificacao,
    required this.latitude,
    required this.longitude,
    required this.tagsJson,
  });

  factory TransformadorModel.fromMap(Map<String, dynamic> map) {
    return TransformadorModel(
      id: map['id']?.toString() ?? '',
      cod: map['cod']?.toString() ?? '',
      nome: map['nome']?.toString() ?? '',
      transformador: map['transformador']?.toString() ?? '',
      tensaoParam: map['tensao_param']?.toString() ?? '',
      especificacao: map['especificacao']?.toString() ?? '',
      latitude: double.tryParse(map['latitude']?.toString() ?? '') ?? 0.0,
      longitude: double.tryParse(map['longitude']?.toString() ?? '') ?? 0.0,
      tagsJson: map['tags_json']?.toString() ?? '',
    );
  }
}
