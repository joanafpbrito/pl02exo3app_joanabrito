class BMIRecord {
  final String nome;
  final double imc;
  final String classificacao;
  final String data;

  BMIRecord({
    required this.nome,
    required this.imc,
    required this.classificacao,
    required this.data,
  });

  Map<String, dynamic> toMap() => {
    'nome': nome,
    'imc': imc,
    'classificacao': classificacao,
    'data': data,
  };

  factory BMIRecord.fromMap(Map<String, dynamic> map) {
    return BMIRecord(
      nome: map['nome'],
      imc: map['imc'],
      classificacao: map['classificacao'],
      data: map['data'],
    );
  }
}