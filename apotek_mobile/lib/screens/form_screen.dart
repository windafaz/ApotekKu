import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/obat.dart';
import '../providers/obat_provider.dart';

class FormScreen extends StatefulWidget {
  final Obat? obat;
  const FormScreen({super.key, this.obat});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _namaController = TextEditingController();
  final _stokController = TextEditingController();
  final _hargaController = TextEditingController();
  final _tanggalController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.obat != null) {
      _namaController.text = widget.obat!.nama;
      _stokController.text = widget.obat!.stok.toString();
      _hargaController.text = widget.obat!.harga.toString();
      _tanggalController.text = widget.obat!.tanggalKadaluarsa;
    }
  }

  void _submit() async {
    final obat = Obat(
      id: widget.obat?.id ?? 0,
      nama: _namaController.text,
      stok: int.parse(_stokController.text),
      harga: double.parse(_hargaController.text),
      tanggalKadaluarsa: _tanggalController.text,
    );

    final provider = context.read<ObatProvider>();
    if (widget.obat == null) {
      await provider.createObat(obat);
    } else {
      await provider.updateObat(obat.id, obat);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.obat != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Obat' : 'Tambah Obat'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: 'Nama Obat'),
            ),
            TextField(
              controller: _stokController,
              decoration: const InputDecoration(labelText: 'Stok'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _hargaController,
              decoration: const InputDecoration(labelText: 'Harga'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _tanggalController,
              decoration: const InputDecoration(
                labelText: 'Tanggal Kadaluarsa (YYYY-MM-DD)',
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: Text(isEdit ? 'Update' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
