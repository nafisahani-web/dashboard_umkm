import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../models/product.dart';
import '../services/api_service.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        title: const Text("Laporan Penjualan"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<Product>>(
        future: ApiService().getProducts(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Terjadi Error\n${snapshot.error}",
                textAlign: TextAlign.center,
              ),
            );
          }

          final products = snapshot.data!;

          final totalProduk = products.length;

          final totalHarga = products.fold<double>(
            0,
            (sum, item) => sum + item.price,
          );

          final rataHarga = totalHarga / totalProduk;

          final produkTermahal = products.reduce(
            (a, b) => a.price > b.price ? a : b,
          );

          final produkTermurah = products.reduce(
            (a, b) => a.price < b.price ? a : b,
          );

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.deepPurple,
                      Color(0xff7E57C2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Rata-rata Harga Produk",
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "Rp ${rataHarga.toStringAsFixed(0)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Grafik Harga Produk",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                height: 300,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: LineChart(
                  LineChartData(
                    minX: 0,
                    maxX: (products.length - 1).toDouble(),

                    minY: 0,

                    maxY: produkTermahal.price + 100,

                    borderData: FlBorderData(show: false),

                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                    ),

                    titlesData: FlTitlesData(

                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),

                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),

                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 45,
                        ),
                      ),

                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,

                          getTitlesWidget: (value, meta) {

                            if (value.toInt() >= products.length) {
                              return const SizedBox();
                            }

                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                "${value.toInt() + 1}",
                                style: const TextStyle(fontSize: 10),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    lineBarsData: [

                      LineChartBarData(
                        isCurved: true,

                        color: Colors.deepPurple,

                        barWidth: 4,

                        dotData: const FlDotData(
                          show: true,
                        ),

                        belowBarData: BarAreaData(
                          show: true,
                          color: Colors.deepPurple.withValues(alpha: 0.15),
                        ),

                        spots: List.generate(
                          products.length,
                          (index) => FlSpot(
                            index.toDouble(),
                            products[index].price,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Analisis Data",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),
                            ReportCard(
                title: "Total Produk",
                value: "$totalProduk Produk",
                color: Colors.green,
              ),

              const SizedBox(height: 12),

              ReportCard(
                title: "Harga Rata-rata",
                value: "Rp ${rataHarga.toStringAsFixed(0)}",
                color: Colors.orange,
              ),

              const SizedBox(height: 12),

              ReportCard(
                title: "Produk Termahal",
                value: "Rp ${produkTermahal.price.toStringAsFixed(0)}",
                color: Colors.red,
              ),

              const SizedBox(height: 12),

              ReportCard(
                title: "Produk Termurah",
                value: "Rp ${produkTermurah.price.toStringAsFixed(0)}",
                color: Colors.blue,
              ),
            ],
          );
        },
      ),
    );
  }
}

class ReportCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const ReportCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}