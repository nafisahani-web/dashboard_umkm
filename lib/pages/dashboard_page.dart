import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';
import '../widgets/header_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/category_card.dart';
import '../widgets/product_tile.dart';
import '../widgets/activity_tile.dart';
import '../widgets/quick_action.dart';
import '../pages/product_page.dart';
import '../pages/stock_page.dart';
import '../pages/report_page.dart';
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  bool isVisible = true;

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: LayoutBuilder(

          builder: (context, constraints) {

            return SingleChildScrollView(

              child: Column(

                children: [

                  HeaderCard(
                    isVisible: isVisible,
                    onTap: () {
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),

                    child: Row(

                      children: [

                        Expanded(
                          child: StatCard(
                            title: "Produk",
                            value: "50",
                            icon: Icons.inventory_2,
                            color: Colors.deepPurple,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: StatCard(
                            title: "Order",
                            value: "120",
                            icon: Icons.shopping_cart,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: StatCard(
                            title: "Pelanggan",
                            value: "35",
                            icon: Icons.people,
                            color: Colors.orange,
                          ),
                        ),

                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),

                    child: Card(

                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Padding(

                        padding: const EdgeInsets.all(20),

                        child: Column(

                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [

                            const Text(
                              "Target Penjualan",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Rp16.000.000 / Rp20.000.000",
                            ),

                            const SizedBox(height: 10),

                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),

                              child: const LinearProgressIndicator(
                                value: 0.8,
                                minHeight: 10,
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "80% Target Tercapai",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            )

                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),

                    child: Align(
                      alignment: Alignment.centerLeft,

                      child: Text(
                        "Kategori Produk",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),

                    child: GridView.count(

                      shrinkWrap: true,

                      physics: const NeverScrollableScrollPhysics(),

                      crossAxisCount: 2,

                      crossAxisSpacing: 12,

                      mainAxisSpacing: 12,

                      childAspectRatio: 1.3,

                      children: const [

                        CategoryCard(Icons.fastfood,"Makanan"),

                        CategoryCard(Icons.local_drink,"Minuman"),

                        CategoryCard(Icons.checkroom,"Fashion"),

                        CategoryCard(Icons.handyman,"Kerajinan"),

                        CategoryCard(Icons.shopping_bag,"Aksesoris"),

                        CategoryCard(Icons.computer,"Elektronik"),

                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),

                    child: Align(
                      alignment: Alignment.centerLeft,

                      child: Text(
                        "Produk Terlaris",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  FutureBuilder<List<Product>>(
  future: ApiService().getProducts(),
  builder: (context, snapshot) {

    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (snapshot.hasError) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Text("Gagal mengambil data produk"),
        ),
      );
    }

    final products = snapshot.data!;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length > 5 ? 5 : products.length,
      itemBuilder: (context, index) {

        final product = products[index];

        return ProductTile(
          name: product.title,
          sold: product.category,
          progress: (index + 1) / 5,
        );
      },
    );
  },
),

                  const SizedBox(height: 25),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),

                    child: Align(
                      alignment: Alignment.centerLeft,

                      child: Text(
                        "Aktivitas Terbaru",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const ActivityTile(
                    icon: Icons.shopping_bag,
                    title: "Pesanan baru masuk",
                    subtitle: "2 menit yang lalu",
                  ),

                  const ActivityTile(
                    icon: Icons.payments,
                    title: "Pembayaran diterima",
                    subtitle: "15 menit yang lalu",
                  ),

                  const ActivityTile(
                    icon: Icons.inventory,
                    title: "Stok diperbarui",
                    subtitle: "1 jam yang lalu",
                  ),

                  const SizedBox(height: 20),

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      const Text(
        "Aksi Cepat",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 15),

      Row(
        children: [

          QuickAction(
            icon: Icons.inventory,
            title: "Produk",
            color: Colors.deepPurple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductPage(),
                ),
              );
            },
          ),

          QuickAction(
            icon: Icons.warehouse,
            title: "Stok",
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const StockPage(),
                ),
              );
            },
          ),

          QuickAction(
            icon: Icons.bar_chart,
            title: "Laporan",
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ReportPage(),
                ),
              );
            },
          ),

        ],
      ),
    ],
  ),
),

const SizedBox(height: 30),

                ],
              ),
            );

          },
        ),
      ),

      bottomNavigationBar: NavigationBar(

        selectedIndex: currentIndex,

        onDestinationSelected: (value){

          setState(() {

            currentIndex = value;

          });

        },

        destinations: const [

          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          NavigationDestination(
            icon: Icon(Icons.inventory),
            label: "Produk",
          ),

          NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: "Laporan",
          ),

          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profil",
          ),

        ],
      ),

    );
  }
}