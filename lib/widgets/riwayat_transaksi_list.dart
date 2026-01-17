import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaksi.dart';

class RiwayatTransaksiList extends StatelessWidget {
  final List<Transaksi> transaksi;

  const RiwayatTransaksiList({
    super.key,
    required this.transaksi,
  });

  @override
  Widget build(BuildContext context) {
    if (transaksi.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Belum ada transaksi',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Riwayat Transaksi',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Divider(height: 0),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: transaksi.length,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final t = transaksi[index];
                final isMasuk = t.jenis == 'pemasukan';

                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        isMasuk ? Colors.green.shade100 : Colors.red.shade100,
                    child: Icon(
                      isMasuk
                          ? Icons.arrow_downward
                          : Icons.arrow_upward,
                      color: isMasuk ? Colors.green : Colors.red,
                    ),
                  ),

                  title: Text(
                    t.kategori,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),

                  subtitle: Text(
                    DateFormat('dd MMM yyyy').format(t.tanggal),
                    style: const TextStyle(fontSize: 12),
                  ),

                  trailing: Text(
                    (isMasuk ? '+ ' : '- ') +
                        NumberFormat.currency(
                          locale: 'id_ID',
                          symbol: 'Rp ',
                          decimalDigits: 0,
                        ).format(t.nominal),
                    style: TextStyle(
                      color: isMasuk ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
