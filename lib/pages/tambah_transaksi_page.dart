import 'package:dompetku/pages/dashboard_page.dart';
import 'package:flutter/material.dart';
import '../services/database_service.dart';

class TambahTransaksiPage extends StatefulWidget {
  const TambahTransaksiPage({super.key});

  @override
  State<TambahTransaksiPage> createState() => _TambahTransaksiPageState();
}

class _TambahTransaksiPageState extends State<TambahTransaksiPage> {
  final _formKey = GlobalKey<FormState>();

  String jenis = 'pengeluaran';
  int? kategoriId;
  double nominal = 0;

  // CONTOH DATA KATEGORI (sementara)
  final List<Map<String, dynamic>> kategoriList = [
    {'id': 1, 'nama': 'Makan'},
    {'id': 2, 'nama': 'Transport'},
    {'id': 3, 'nama': 'Gaji'},
  ];

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    await DatabaseService.instance.insertTransaksi({
      'kategori_id': kategoriId,
      'jenis': jenis,
      'jumlah': nominal,
      'tanggal': DateTime.now().toIso8601String(),
    });

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // JENIS TRANSAKSI
              DropdownButtonFormField<String>(
                value: jenis,
                items: const [
                  DropdownMenuItem(
                    value: 'pemasukan',
                    child: Text('Pemasukan'),
                  ),
                  DropdownMenuItem(
                    value: 'pengeluaran',
                    child: Text('Pengeluaran'),
                  ),
                ],
                onChanged: (v) => setState(() => jenis = v!),
                decoration: const InputDecoration(labelText: 'Jenis'),
              ),

              const SizedBox(height: 10),

              // KATEGORI
              DropdownButtonFormField<int>(
                value: kategoriId,
                decoration: const InputDecoration(labelText: 'Kategori'),
                items: kategoriList.map((k) {
                  return DropdownMenuItem<int>(
                    value: k['id'],
                    child: Text(k['nama']),
                  );
                }).toList(),
                validator: (v) => v == null ? 'Pilih kategori' : null,
                onChanged: (v) => setState(() => kategoriId = v),
              ),

              const SizedBox(height: 10),

              // NOMINAL
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nominal'),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
                onSaved: (v) => nominal = double.parse(v!),
              ),

              const SizedBox(height: 20),
              ElevatedButton(onPressed: _simpan, child: const Text('Simpan')),
            ],
          ),
        ),
      ),
    );
  }
}
