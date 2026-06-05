import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pengajuan_seminar.dart';
import '../controllers/todo_controller.dart';

class AddTodoPage extends StatefulWidget {
  final PengajuanSeminar? pengajuan;
  final int? index;

  const AddTodoPage({
    super.key,
    this.pengajuan,
    this.index,
  });

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  final _formKey = GlobalKey<FormState>();

  final _namaCtrl = TextEditingController();
  final _nimCtrl = TextEditingController();
  final _judulCtrl = TextEditingController();
  final _dosenCtrl = TextEditingController();
  final _ruanganCtrl = TextEditingController();

  DateTime? _tanggalSeminar;
  bool _berkasLengkap = false;

  @override
  void initState() {
    super.initState();

    // Jika mode edit
    if (widget.pengajuan != null) {
      _namaCtrl.text = widget.pengajuan!.nama;
      _nimCtrl.text = widget.pengajuan!.nim;
      _judulCtrl.text = widget.pengajuan!.judul;
      _dosenCtrl.text = widget.pengajuan!.dosenPembimbing;
      _ruanganCtrl.text = widget.pengajuan!.ruangan;

      _tanggalSeminar = widget.pengajuan!.tanggalSeminar;
      _berkasLengkap = widget.pengajuan!.berkasLengkap;
    }
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nimCtrl.dispose();
    _judulCtrl.dispose();
    _dosenCtrl.dispose();
    _ruanganCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTanggalSeminar() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalSeminar ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );

    if (picked != null) {
      setState(() {
        _tanggalSeminar = picked;
      });
    }
  }

  void _showSummaryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ringkasan Pengajuan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${_namaCtrl.text}'),
            Text('NIM: ${_nimCtrl.text}'),
            Text('Judul: ${_judulCtrl.text}'),
            Text('Dosen Pembimbing: ${_dosenCtrl.text}'),
            Text(
              'Tanggal Seminar: ${_tanggalSeminar != null ? _tanggalSeminar!.toLocal().toString().split(' ')[0] : '-'}',
            ),
            Text('Ruangan: ${_ruanganCtrl.text}'),
            Text(
              'Berkas Lengkap: ${_berkasLengkap ? 'Ya' : 'Tidak'}',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        title: Text(
          widget.pengajuan == null ? 'Tambah Pengajuan' : 'Edit Pengajuan',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const SizedBox(height: 10),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Nama
                      TextFormField(
                        controller: _namaCtrl,
                        decoration: InputDecoration(
                          labelText: 'Nama Mahasiswa',
                          prefixIcon: const Icon(
                            Icons.person,
                            color: Colors.deepPurple,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Nama wajib diisi'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // NIM
                      TextFormField(
                        controller: _nimCtrl,
                        decoration: InputDecoration(
                          labelText: 'NIM',
                          prefixIcon: const Icon(
                            Icons.credit_card,
                            color: Colors.deepPurple,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'NIM wajib diisi'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // Judul
                      TextFormField(
                        controller: _judulCtrl,
                        decoration: InputDecoration(
                          labelText: 'Judul Tugas Akhir',
                          prefixIcon: const Icon(
                            Icons.assignment,
                            color: Colors.deepPurple,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Judul wajib diisi'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // Dosen
                      TextFormField(
                        controller: _dosenCtrl,
                        decoration: InputDecoration(
                          labelText: 'Dosen Pembimbing',
                          prefixIcon: const Icon(
                            Icons.school,
                            color: Colors.deepPurple,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Dosen wajib diisi'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // Tanggal
                      InkWell(
                        onTap: _pickTanggalSeminar,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Tanggal Seminar',
                            prefixIcon: const Icon(
                              Icons.date_range,
                              color: Colors.deepPurple,
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          child: Text(
                            _tanggalSeminar != null
                                ? _tanggalSeminar!
                                    .toLocal()
                                    .toString()
                                    .split(' ')[0]
                                : 'Pilih tanggal',
                            style: TextStyle(
                              color: _tanggalSeminar != null
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Ruangan
                      TextFormField(
                        controller: _ruanganCtrl,
                        decoration: InputDecoration(
                          labelText: 'Ruangan Seminar',
                          prefixIcon: const Icon(
                            Icons.meeting_room,
                            color: Colors.deepPurple,
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Ruangan wajib diisi'
                            : null,
                      ),

                      const SizedBox(height: 16),

                      // Switch
                      SwitchListTile(
                        title: const Text(
                          'Berkas Lengkap',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        activeColor: Colors.deepPurple,
                        value: _berkasLengkap,
                        onChanged: (value) {
                          setState(() {
                            _berkasLengkap = value;
                          });
                        },
                        secondary: Icon(
                          _berkasLengkap ? Icons.check_circle : Icons.cancel,
                          color: _berkasLengkap ? Colors.green : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate() &&
                        _tanggalSeminar != null) {
                      final pengajuan = PengajuanSeminar(
                        nama: _namaCtrl.text.trim(),
                        nim: _nimCtrl.text.trim(),
                        judul: _judulCtrl.text.trim(),
                        dosenPembimbing: _dosenCtrl.text.trim(),
                        tanggalSeminar: _tanggalSeminar!,
                        ruangan: _ruanganCtrl.text.trim(),
                        berkasLengkap: _berkasLengkap,
                      );

                      final controller = context.read<TodoController>();

                      // Tambah
                      if (widget.pengajuan == null) {
                        controller.addPengajuan(
                          pengajuan,
                        );
                      }

                      // Edit
                      else {
                        controller.updatePengajuan(
                          widget.index!,
                          pengajuan,
                        );
                      }

                      _showSummaryDialog();
                    } else if (_tanggalSeminar == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Tanggal seminar wajib dipilih!',
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                  child: Text(
                    widget.pengajuan == null
                        ? 'Simpan Pengajuan'
                        : 'Update Pengajuan',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
