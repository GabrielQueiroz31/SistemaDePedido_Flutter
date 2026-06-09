class PedidoModel {
  int? id;
  String data;
  double total;
  String status;

  PedidoModel({
    this.id,
    required this.data,
    required this.total,
    required this.status,
  });

  //Converte um Map do banco de dados para um objeto PedidoModel
  factory PedidoModel.fromMap(Map<String, dynamic> map) {
    return PedidoModel(
      id: map['id'],
      data: map['data'],
      total: map['total'],
      status: map['status'],
    );
  }
  
  //Converte um objeto PedidoModel para Map, para salvar no banco
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'data': data,
      'total': total,
      'status': status,
    };
  }
}