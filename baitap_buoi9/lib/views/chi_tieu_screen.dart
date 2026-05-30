import 'package:flutter/material.dart';
import '../controllers/chi_tieu_controller.dart';
import '../models/chi_tieu.dart';

class ChiTieuScreen extends StatefulWidget {
  const ChiTieuScreen({super.key});

  @override
  State<ChiTieuScreen> createState() => _ChiTieuScreenState();
}

class _ChiTieuScreenState extends State<ChiTieuScreen> {
  final ChiTieuController _controller = ChiTieuController();
  List<ChiTieu> _dsChiTieu = [];

  @override
  void initState() {
    super.initState();
    _loadChiTieu();
  }

  Future<void> _loadChiTieu() async {
    final data = await _controller.fetchChiTieu();
    setState(() {
      _dsChiTieu = data;
    });
  }

  double get tongChiTieu {
    double tong = 0;
    for (var item in _dsChiTieu) {
      tong += item.soTien;
    }
    return tong;
  }

  void _showForm({ChiTieu? chiTieu}) {
    final noiDungController =
        TextEditingController(text: chiTieu == null ? '' : chiTieu.noiDung);

    final soTienController = TextEditingController(
      text: chiTieu == null ? '' : chiTieu.soTien.toString(),
    );

    final ghiChuController =
        TextEditingController(text: chiTieu == null ? '' : chiTieu.ghiChu);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          decoration: const BoxDecoration(
            color: Color(0xffFFF8F1),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  chiTieu == null ? 'Thêm khoản chi' : 'Cập nhật khoản chi',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff3D2C2E),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: noiDungController,
                  decoration: InputDecoration(
                    labelText: 'Nội dung chi tiêu',
                    prefixIcon: const Icon(Icons.shopping_bag_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: soTienController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Số tiền',
                    prefixIcon: const Icon(Icons.payments_outlined),
                    suffixText: 'VNĐ',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: ghiChuController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: 'Ghi chú',
                    prefixIcon: const Icon(Icons.note_alt_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Hủy'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffD97745),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () async {
                          if (noiDungController.text.trim().isEmpty ||
                              soTienController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Vui lòng nhập đầy đủ thông tin'),
                              ),
                            );
                            return;
                          }

                          final soTien =
                              double.tryParse(soTienController.text.trim());

                          if (soTien == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Số tiền không hợp lệ'),
                              ),
                            );
                            return;
                          }

                          final item = ChiTieu(
                            id: chiTieu?.id,
                            noiDung: noiDungController.text.trim(),
                            soTien: soTien,
                            ghiChu: ghiChuController.text.trim(),
                          );

                          if (chiTieu == null) {
                            await _controller.insertChiTieu(item);
                          } else {
                            await _controller.updateChiTieu(item);
                          }

                          Navigator.pop(context);
                          _loadChiTieu();
                        },
                        child: Text(chiTieu == null ? 'Lưu' : 'Cập nhật'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _deleteItem(ChiTieu chiTieu) async {
    await _controller.deleteChiTieu(chiTieu.id!);
    _loadChiTieu();
  }

  String _formatMoney(double money) {
    return '${money.toStringAsFixed(0)} VNĐ';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7EFE7),
      appBar: AppBar(
        title: const Text('Quản lý chi tiêu'),
        centerTitle: true,
        backgroundColor: const Color(0xffD97745),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xffD97745),
                  Color(0xffF2B66D),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Tổng chi tiêu',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatMoney(tongChiTieu),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _dsChiTieu.isEmpty
                ? const Center(
                    child: Text(
                      'Chưa có khoản chi nào',
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: _dsChiTieu.length,
                    itemBuilder: (context, index) {
                      final item = _dsChiTieu[index];

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xffF2B66D),
                            child: const Icon(
                              Icons.wallet_outlined,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(
                            item.noiDung,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            item.ghiChu.isEmpty
                                ? 'Không có ghi chú'
                                : item.ghiChu,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _formatMoney(item.soTien),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xffD97745),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  _deleteItem(item);
                                },
                              ),
                            ],
                          ),
                          onTap: () {
                            _showForm(chiTieu: item);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xffD97745),
        foregroundColor: Colors.white,
        onPressed: () {
          _showForm();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}