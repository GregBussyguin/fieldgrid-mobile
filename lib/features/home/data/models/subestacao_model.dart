class SubestacaoModel {
  final String id;
  final String nome;
  final double latitude;
  final double longitude;
  final String operador;
  final String tensao;

  SubestacaoModel({
    required this.id,
    required this.nome,
    required this.latitude,
    required this.longitude,
    required this.operador,
    required this.tensao,
  });

  factory SubestacaoModel.fromMap(Map<String, dynamic> map) {
    return SubestacaoModel(
      id: map['id']?.toString() ?? '',
      nome: map['nome']?.toString() ?? 'Subestação',
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      operador: map['operador']?.toString() ?? 'FieldGrid',
      tensao: map['tensao']?.toString() ?? '',
    );
  }
}
