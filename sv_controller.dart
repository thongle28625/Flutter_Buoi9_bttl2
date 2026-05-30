import '../models/sinh_vien.dart';
import '../utils/database_helper.dart';

class SVController {
  Future<List<SinhVien>> getSV() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> maps = await db.query('sinh_vien');
    return maps.map((e) => SinhVien.fromMap(e)).toList();
  }

  Future<void> addSV(SinhVien sv) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert('sinh_vien', sv.toMap());
  }
  Future<void> updateSV(SinhVien sv) async {
    final db = await DatabaseHelper.instance.database;
    await db.update('sinh_vien', sv.toMap(), where: 'id = ?', whereArgs: [sv.id]);
  }
}