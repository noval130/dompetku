import 'package:flutter/material.dart';
import '../models/transaksi.dart';
import '../services/database_service.dart';

class EditTransaksiPage extends StatefulWidget {
  final Transaksi transaksi;

  const EditTransaksiPage({super.key, required this.transaksi});

  @override
  State<EditTransaksiPage> createState() => _EditTransaksiPageState();
}

class _EditTransaksiPageState extends State<EditTransaksiPage> {
  late String jenis;
  late String kategori;
  late int nominal;

  @override
  void initState() {
    super.initState();
    jenis = widget.transaksi.jenis;
    kategori = widget.transaksi.kategori;
    nominal = widget.transaksi.nominal;
  }

  Future<void> _update() async {
    await DatabaseService.instance.updateTransaksi({
      'id': widget.transaksi.id,
      'jenis': jenis,
      'kategori': kategori,
      'nominal': nominal,
    });

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Transaksi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: jenis,
              items: const [
                DropdownMenuItem(value: 'pemasukan', child: Text('Pemasukan')),
                DropdownMenuItem(value: 'pengeluaran', child: Text('Pengeluaran')),
              ],
              onChanged: (v) => setState(() => jenis = v!),
            ),

            TextFormField(
              initialValue: kategori,
              onChanged: (v) => kategori = v,
              decoration: const InputDecoration(labelText: 'Kategori'),
            ),

            TextFormField(
              initialValue: nominal.toString(),
              keyboardType: TextInputType.number,
              onChanged: (v) => nominal = int.parse(v),
              decoration: const InputDecoration(labelText: 'Nominal'),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _update,
              child: const Text('Update'),
            )
          ],
        ),
      ),
    );
  }
}
