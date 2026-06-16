import '../database/database_helper.dart';
import '../models/produto_model.dart';

// Controla as operacoes de produtos no banco.
class ProdutoController {
  // Acesso ao banco de dados local.
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  Future<int> cadastrarProduto(ProdutoModel produto) async {
    // Insere um novo produto.
    final db = await _databaseHelper.database;

    return await db.insert('produtos', produto.toMap());
  }

  Future<List<ProdutoModel>> listarProdutos() async {
    // Busca todos os produtos, do mais novo para o mais antigo.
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
    // Atualiza um produto existente pelo id.
    final db = await _databaseHelper.database;

    return await db.update(
      'produtos',
      produto.toMap(),
      where: 'id = ?',
      whereArgs: [produto.id],
    );
  }

  Future<int> excluirProduto(int id) async {
    // Exclui um produto pelo id.
    final db = await _databaseHelper.database;

    return await db.delete('produtos', where: 'id = ?', whereArgs: [id]);
  }
}
