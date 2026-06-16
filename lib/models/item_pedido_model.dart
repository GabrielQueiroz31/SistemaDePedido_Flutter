// Modelo que representa um item dentro de um pedido.
class ItemPedidoModel {
  int? id;
  int? pedidoId;
  int produtoId;
  String nomeProduto;
  int quantidade;
  double precoUnitario;
  double subtotal;

  ItemPedidoModel({
    this.id,
    this.pedidoId,
    required this.produtoId,
    required this.nomeProduto,
    required this.quantidade,
    required this.precoUnitario,
    required this.subtotal,
  });

  // Converte um Map do banco para ItemPedidoModel.
  factory ItemPedidoModel.fromMap(Map<String, dynamic> map) {
    return ItemPedidoModel(
      id: map['id'],
      pedidoId: map['pedido_Id'],
      produtoId: map['produto_id'],
      nomeProduto: map['nome_produto'],
      quantidade: map['quantidade'],
      precoUnitario: map['preco_unitario'],
      subtotal: map['subtotal'],
    );
  }

  // Converte ItemPedidoModel para Map, para salvar no banco.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'pedido_id': pedidoId,
      'produto_id': produtoId,
      'nome_produto': nomeProduto,
      'quantidade': quantidade,
      'preco_unitario': precoUnitario,
      'subtotal': subtotal,
    };
  }
}
