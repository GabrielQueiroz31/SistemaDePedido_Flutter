import '../database/database_helper.dart';
import '../models/item_pedido_model.dart';
import '../models/pedido_model.dart';

class PedidoController {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  Future<int> finalizarPedido({
    required PedidoModel pedido,
    required List<ItemPedidoModel> itens,
  }) async {
    final db = await _databaseHelper.database;

    int pedidoId = await db.insert(
      'pedidos',
      pedido.toMap(),
    );

    for (ItemPedidoModel item in itens) {
      item.pedidoId = pedidoId;

      await db.insert(
        'itens_pedido',
        item.toMap(),
      );
    }

    return pedidoId;
  }

  Future<List<PedidoModel>> listarPedidos() async {
    final db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultado = await db.query(
      'pedidos',
      orderBy: 'id DESC',
    );

    return resultado.map((map) {
      return PedidoModel.fromMap(map);
    }).toList();
  }

  Future<List<ItemPedidoModel>> listarItensDoPedido(int pedidoId) async {
    final db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultado = await db.query(
      'itens_pedido',
      where: 'pedido_id = ?',
      whereArgs: [pedidoId],
    );

    return resultado.map((map) {
      return ItemPedidoModel.fromMap(map);
    }).toList();
  }

  Future<int> excluirPedido(int id) async {
    final db = await _databaseHelper.database;

    await db.delete(
      'itens_pedido',
      where: 'pedido_id = ?',
      whereArgs: [id],
    );

    return await db.delete(
      'pedidos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}