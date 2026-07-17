import 'package:proyectoai/models/gasto_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// Servicio para manejar la base de datos de gastos usando SQLite (sqflite)
class GastosDatabase {
  // Instancia singleton para asegurar una sola conexión a la base de datos
  static final GastosDatabase instancia = GastosDatabase._init();

  // Referencia interna a la base de datos
  Database? _database;

  // Constructor privado para el singleton
  GastosDatabase._init();

  /// Getter para obtener la base de datos, la inicializa si es necesario
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB(
      'gastos.db',
    ); //nombre del archivo de la base de datos
    return _database!;
  }

  /// Inicializa la base de datos y retorna la instancia
  Future<Database> _initDB(String fileName) async {
    // Obtiene la ruta donde se almacenan las bases de datos
    final dbPath = await getDatabasesPath();
    // Une la ruta con el nombre del archivo (construye la ruta completa /data/user/...)
    final path = join(dbPath, fileName);

    // Abre la base de datos, ejecutando _createDB si es la primera vez
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  /// Crea la tabla de gastos en la base de datos solo la primera vez
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE test (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        descripcion TEXT NOT NULL,
        monto REAL NOT NULL,
        fecha TEXT NOT NULL,
        categoria TEXT NOT NULL,
        moneda TEXT NOT NULL
      )
    ''');
  }

  /// Inserta un nuevo gasto en la base de datos
  /// Devuelve el id del gasto insertado
  Future<int> insertarGasto(Gasto gasto) async {
    final db = await instancia.database;
    return await db.insert('test', gasto.toMap());
  }

  ///Secleccionar todos los gastos de la base de datos
  Future<List<Gasto>> obtenerGastos() async {
    final db = await instancia.database;
    final result = await db.query('test');

    return result.map((e) => Gasto.fromMap(e)).toList();
  }

  Future<int> actualizarGasto(Gasto gasto) async {
    final db = await instancia.database;
    return await db.update(
      'test',
      gasto.toMap(),
      where: 'id = ?',
      whereArgs: [gasto.id],
    );
  }

  /// Cierra la conexión a la base de datos
  Future<int> eliminarGasto(int id) async {
    final db = await instancia.database;
    return await db.delete(
        'test',
        where: 'id = ?', 
        whereArgs: [id]
    );
  }
}
