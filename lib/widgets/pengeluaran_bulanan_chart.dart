import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/transaksi.dart';

class PengeluaranBulananChart extends StatelessWidget {
  final List<Transaksi> transaksi;

  const PengeluaranBulananChart({
    super.key,
    required this.transaksi,
  });

  static const List<String> namaBulan = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
  ];

  Map<int, double> _pengeluaranPerBulan() {
    final Map<int, double> data = {};

    for (var t in transaksi) {
      if (t.jenis == 'pengeluaran') {
        final bulan = t.tanggal.month;
        data[bulan] = (data[bulan] ?? 0) + t.nominal;
      }
    }
    return data;
  }

  @override
  Widget build(BuildContext context) {
    final data = _pengeluaranPerBulan();
    final totalPengeluaran =
        data.values.fold<double>(0, (a, b) => a + b);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pengeluaran Per Bulan',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 260,
                child: BarChart(
                  BarChartData(
                    barGroups: List.generate(12, (index) {
                      final bulan = index + 1;
                      final nilai = data[bulan] ?? 0;
                      final persen = totalPengeluaran == 0
                          ? 0
                          : (nilai / totalPengeluaran) * 100;

                      return BarChartGroupData(
                        x: index,
                        barRods: [
                          BarChartRodData(
                            toY: nilai,
                            width: 14,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ],
                        showingTooltipIndicators: [0],
                      );
                    }),

                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 42,
                        ),
                      ),

                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                namaBulan[value.toInt()],
                                style: const TextStyle(fontSize: 10),
                              ),
                            );
                          },
                        ),
                      ),

                      topTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, _) {
                            final bulan = value.toInt() + 1;
                            final nilai = data[bulan] ?? 0;
                            final persen = totalPengeluaran == 0
                                ? 0
                                : (nilai / totalPengeluaran) * 100;

                            return Text(
                              '${persen.toStringAsFixed(1)}%',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            );
                          },
                        ),
                      ),

                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),

                    gridData: FlGridData(show: true),
                    borderData: FlBorderData(show: false),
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
