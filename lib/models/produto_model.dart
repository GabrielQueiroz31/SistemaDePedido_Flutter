// Modelo que representa um produto cadastrado.
class ProdutoModel {
  int? id;
  String nome;
  String descricao;
  double preco;
  String categoria;

  ProdutoModel({
    this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.categoria,
  });

  // Converte um Map do banco para ProdutoModel.
  factory ProdutoModel.fromMap(Map<String, dynamic> map) {
    return ProdutoModel(
      id: map['id'],
      nome: map['nome'],
      descricao: map['descricao'],
      preco: map['preco'],
      categoria: map['categoria'],
    );
  }

  // Converte ProdutoModel para Map, para salvar no banco.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'categoria': categoria,
    };
  }
}
