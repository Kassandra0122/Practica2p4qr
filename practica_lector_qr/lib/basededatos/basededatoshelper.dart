import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Basededatoshelper {
  static final Basededatoshelper _instance = Basededatoshelper._internal();
  factory Basededatoshelper() => _instance;

  Basededatoshelper._internal();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'Productos.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE productos(
          id INTEGER AUTOINCREMENT,
          codigo TEXT,
          nombre TEXT NOT NULL,
          precio TEXT NOT NULL,
          PRIMARY KEY(id, codigo)
        )
      ''');
      },
    );
  }

  Future<int> insertar(
    String codigo,
    String nombre,
    String usuario,
    String precio,
  ) async {
    final db = await database;
    return await db.insert('productos', {
      'codigo': codigo,
      'nombre': nombre,
      'precio': precio,
    });
  }

  Future<List<Map<String, dynamic>>> obtenerUsuarios() async {
    final db = await database;
    return await db.query('productos');
  }

  Future eliminar(int id) async {
    final db = await database;
    return await db.delete('usuarios', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> modificar(int nid, String nusuario, String npassword) async {
    final db = await database;
    return await db.update(
      'usuarios',
      {'usuario': nusuario, 'password': npassword},
      where: 'id = ?',
      whereArgs: [nid],
    );
  }
}
