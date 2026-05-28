import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'product.dart'; // Pastikan file product.dart ada di folder yang sama

void main() => runApp(const MaterialApp(home: ProductListPage()));

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = fetchProducts();
  }

  Future<List<Product>> fetchProducts() async {
    // Gunakan 10.0.2.2 untuk emulator Android agar bisa akses localhost laptop
    final response = await http.get(
      Uri.parse('http://10.0.2.2:8000/api/product'),
    );

    if (response.statusCode == 200) {
      var jsonResponse = json.decode(response.body);
      // Doc2.pdf mensyaratkan data dibungkus dalam key 'list'
      List<dynamic> list = jsonResponse['list'];
      return list.map((data) => Product.fromJson(data)).toList();
    } else {
      throw Exception('Gagal mengambil data dari API');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Produk Laravel")),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada produk tersedia"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final product = snapshot.data![index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  title: Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(product.description),
                  trailing: Text("Rp ${product.price}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
