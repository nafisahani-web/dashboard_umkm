import 'package:flutter/material.dart';

import 'product_detail_page.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final TextEditingController searchController = TextEditingController();
  Future<void> refreshProducts() async {
  setState(() {
    futureProducts = ApiService().getProducts();
  });

  await futureProducts;
}

  String keyword = "";

  late Future<List<Product>> futureProducts;

  @override
void initState() {
  super.initState();

  futureProducts = () async {
    await Future.delayed(const Duration(seconds: 3));
    return ApiService().getProducts();
  }();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        title: const Text("Daftar Produk"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () {},
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: FutureBuilder<List<Product>>(
        future: futureProducts,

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

          final filteredProducts = products.where((product) {
            return product.title
                .toLowerCase()
                .contains(keyword.toLowerCase());
          }).toList();

          return Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: searchController,

                  onChanged: (value) {
                    setState(() {
                      keyword = value;
                    });
                  },

                  decoration: InputDecoration(
                    hintText: "Cari produk...",
                    prefixIcon: const Icon(Icons.search),

                    filled: true,
                    fillColor: Colors.white,

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(
                        color: Colors.deepPurple,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),

              Expanded(
  child: RefreshIndicator(
    onRefresh: refreshProducts,
    child: ListView.builder(

                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  itemCount: filteredProducts.length,

                  itemBuilder: (context, index) {

                    final product = filteredProducts[index];

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 15),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),

                     child: ListTile(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailPage(
          product: product,
        ),
      ),
    );
  },
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),

                          child: Image.network(
                            product.image,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,

                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.image_not_supported);
                            },
                          ),
                        ),

                        title: Text(
                          product.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const SizedBox(height: 6),

                            Text(product.category),

                            const SizedBox(height: 5),

                            Text(
                              "Rp ${product.price.toStringAsFixed(0)}",
                              style: const TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 18,
                        ),
                      ),
                    );
                  },
                ),
),
),
],
          );
        },
      ),
    );
  }
}