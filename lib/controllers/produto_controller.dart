import '../database/database_helper.dart';
import '../models/produto_model.dart';

class ProdutoController {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  Future<int> cadastrarProduto(ProdutoModel produto) async {
    final db = await _databaseHelper.database;

    return await db.insert(
      'produtos',
      produto.toMap(),
    );
  }

  Future<List<ProdutoModel>> listarProdutos() async {
    final db = await _databaseHelper.database;

    final List<Map<String, dynamic>> resultado = await db.query(
      'produtos',
      orderBy: 'id DESC',
    );

    return resultado.map((map) {
      return ProdutoModel.fromMap(map);
    }).toList();
  }

  Future<int> atualizarProduto(ProdutoModel produto) async {
    final db = await _databaseHelper.database;

    return await db.update(
      'produtos',
      produto.toMap(),
      where: 'id = ?',
      whereArgs: [produto.id],
    );
  }

  Future<int> excluirProduto(int id) async {
    final db = await _databaseHelper.database;

    return await db.delete(
      'produtos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}