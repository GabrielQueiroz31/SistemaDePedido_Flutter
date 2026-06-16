import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// Classe responsavel por abrir e criar o banco local.
class DatabaseHelper {
  // Instancia unica usada em todo o app.
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    // Reutiliza o banco se ele ja estiver aberto.
    if (_database != null) {
      return _database!;
    }

    _database = await _initDB('pedidos.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    // Monta o caminho do arquivo do banco.
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    // Tabela de produtos cadastrados.
    await db.execute('''
      CREATE TABLE produtos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        descricao TEXT NOT NULL,
        preco REAL NOT NULL,
        categoria TEXT NOT NULL
      )
    ''');

    // Tabela de pedidos finalizados.
    await db.execute('''
      CREATE TABLE pedidos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        data TEXT NOT NULL,
        total REAL NOT NULL,
        status TEXT NOT NULL
      )
    ''');

    // Tabela com os itens de cada pedido.
    await db.execute('''
      CREATE TABLE itens_pedido (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        pedido_id INTEGER,
        produto_id INTEGER NOT NULL,
        nome_produto TEXT NOT NULL,
        quantidade INTEGER NOT NULL,
        preco_unitario REAL NOT NULL,
        subtotal REAL NOT NULL,
        FOREIGN KEY (pedido_id) REFERENCES pedidos (id),
        FOREIGN KEY (produto_id) REFERENCES produtos (id)
      )
    ''');
  }

  Future<void> close() async {
    // Fecha a conexao com o banco.
    final db = await instance.database;
    db.close();
  }
}
