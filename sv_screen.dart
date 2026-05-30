import 'package:flutter/material.dart';
import '../controllers/sv_controller.dart';
import '../models/sinh_vien.dart';
import '../views/sv_detail_screen.dart';

class SVScreen extends StatefulWidget {
  @override
  _SVScreenState createState() => _SVScreenState();
}

class _SVScreenState extends State<SVScreen> {
  final SVController _controller = SVController();
  List<SinhVien> _list = [];
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  @override
  void initState() { super.initState(); _load(); }
  void _load() async { final data = await _controller.getSV(); setState(() => _list = data); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quản lý sinh viên")),
      body: ListView.builder(
        itemCount: _list.length,
        itemBuilder: (context, i) => ListTile(
          title: Text(_list[i].name),
          subtitle: Text(_list[i].email),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SVDetailScreen(
                  sinhVien: _list[i],
                  onUpdate: _load, // Gọi lại hàm load danh sách sau khi cập nhật
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add),
      ),
    );
  }

  void _showAddDialog() {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("Thêm sinh viên"),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Tên")),
        TextField(controller: emailCtrl, decoration: InputDecoration(labelText: "Email")),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text("Hủy")),
        ElevatedButton(onPressed: () async {
          await _controller.addSV(SinhVien(name: nameCtrl.text, email: emailCtrl.text));
          _load(); Navigator.pop(context);
        }, child: Text("Lưu"))
      ],
    ));
  }

  void _showDetail(SinhVien sv) {
    showDialog(context: context, builder: (_) => AlertDialog(
      title: Text("Thông tin chi tiết"),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Tên: ${sv.name}"),
        Text("Email: ${sv.email}"),
      ]),
    ));
  }
}