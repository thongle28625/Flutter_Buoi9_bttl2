import 'package:flutter/material.dart';
import '../models/sinh_vien.dart';
import '../controllers/sv_controller.dart';

class SVDetailScreen extends StatefulWidget {
  final SinhVien sinhVien;
  final VoidCallback onUpdate;

  const SVDetailScreen({Key? key, required this.sinhVien, required this.onUpdate}) : super(key: key);

  @override
  _SVDetailScreenState createState() => _SVDetailScreenState();
}

class _SVDetailScreenState extends State<SVDetailScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  final SVController _controller = SVController();

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.sinhVien.name);
    _emailCtrl = TextEditingController(text: widget.sinhVien.email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chi tiết sinh viên")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: "Tên sinh viên")),
            TextField(controller: _emailCtrl, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    SinhVien updatedSV = SinhVien(
                      id: widget.sinhVien.id,
                      name: _nameCtrl.text,
                      email: _emailCtrl.text,
                    );
                    await _controller.updateSV(updatedSV); // Gọi hàm update trong Controller
                    widget.onUpdate(); // Gọi lại danh sách từ màn hình cha
                    Navigator.pop(context);
                  },
                  child: const Text("Cập nhật"),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context), // Nút Hủy
                  child: const Text("Hủy"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}