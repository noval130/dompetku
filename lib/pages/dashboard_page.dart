import 'package:dompetku/widgets/riwayat_transaksi_list.dart';
import 'package:flutter/material.dart';
import '../models/transaksi.dart';
import '../services/database_service.dart';
import '../widgets/saldo_card.dart';
import '../widgets/pengeluaran_bulanan_chart.dart';
import '../widgets/riwayat_transaksi_list.dart';
import '../pages/tambah_transaksi_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<Transaksi> _transaksi = [];

  double totalMasuk = 0;
  double totalKeluar = 0;
  double saldo = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await DatabaseService.instance.getAllTransaksi();

    final List<Transaksi> transaksiList =
        data.map<Transaksi>((e) => Transaksi.fromMap(e)).toList();

    _hitungSaldo(transaksiList);

    setState(() {
      _transaksi = transaksiList;
    });
  }

  void _hitungSaldo(List<Transaksi> transaksi) {
    double masuk = 0;
    double keluar = 0;

    for (var t in transaksi) {
      if (t.jenis == 'pemasukan') {
        masuk += t.nominal;
      } else {
        keluar += t.nominal;
      }
    }

    setState(() {
      totalMasuk = masuk;
      totalKeluar = keluar;
      saldo = masuk - keluar;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: RefreshIndicator(
        onRefresh: _loadData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SaldoCard(
                saldo: saldo,
                pemasukan: totalMasuk,
                pengeluaran: totalKeluar,
              ),

              PengeluaranBulananChart(
                transaksi: _transaksi,
              ),

              RiwayatTransaksiList(
                transaksi: _transaksi,
              ),
            ],
          ),
        ),
      ),

      // 🔥 TAMBAHAN DI SINI (TANPA NGUBAH CODE LAIN)
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TambahTransaksiPage(),
            ),
          );

          if (result == true) {
            _loadData();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
