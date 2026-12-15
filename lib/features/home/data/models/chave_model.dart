class ChaveModel {
  final String id;
  final String cod;
  final String nome;
  final String chave;
  final double latitude;
  final double longitude;
  final String tagsJson;

  ChaveModel({
    required this.id,
    required this.cod,
    required this.nome,
    required this.chave,
    required this.latitude,
    required this.longitude,
    required this.tagsJson,
  });

  factory ChaveModel.fromMap(Map<String, dynamic> map) {
    return ChaveModel(
      id: map['id']?.toString() ?? '',
      cod: map['cod']?.toString() ?? '',
      nome: map['nome']?.toString() ?? '',
      chave: map['chave']?.toString() ?? '',
      latitude: double.tryParse(map['latitude']?.toString() ?? '') ?? 0.0,
      longitude: double.tryParse(map['longitude']?.toString() ?? '') ?? 0.0,
      tagsJson: map['tags_json']?.toString() ?? '',
    );
  }
}
