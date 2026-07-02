import 'package:flutter/material.dart';

class StockPage extends StatelessWidget {
  const StockPage({super.key});

  @override
  Widget build(BuildContext context) {
    var listView = ListView(

        padding: const EdgeInsets.all(16),

       children: const [

  StockItem("Backpack", 0.90),

  StockItem("Casual T-Shirt", 0.70),

  StockItem("Men's Jacket", 0.45),

  StockItem("Sport Watch", 0.30),

],

      );
    return Scaffold(

      appBar: AppBar(
        title: const Text("Stok Produk"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: listView,

    );
  }
}

class StockItem extends StatelessWidget{

  final String nama;

  final double value;

  const StockItem(this.nama,this.value,{super.key});

  @override
  Widget build(BuildContext context){

    return Card(

      margin: const EdgeInsets.only(bottom:15),

      child: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              nama,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height:10),

            LinearProgressIndicator(
              value:value,
              minHeight:10,
            ),

            const SizedBox(height:8),

            Text("${(value*100).toInt()}% tersedia"),

          ],

        ),

      ),

    );

  }

}