import 'package:flutter/material.dart';

void main() {
  runApp(const MyShopMiniApp());
}

// Model data sederhana untuk Produk
class Product {
  final String name;
  final String price;
  final IconData icon;

  Product({required this.name, required this.price, required this.icon});
}

// Root Application
class MyShopMiniApp extends StatelessWidget {
  const MyShopMiniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // <-- Tambahkan baris ini
      title: 'MyShop Mini',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

// --- HALAMAN 1: HOME SCREEN ---
// [cite: 9, 15]
// --- HALAMAN 1: HOME SCREEN DENGAN BACKGROUND ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Selamat Datang di MyShop Mini"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),

      // GANTI BODY DENGAN STACK
      body: Stack(
        children: [
          // 1. BACKGROUND (Lapisan Paling Bawah)
          Image.asset(
            'assets/store.png',
            fit: BoxFit.cover, // Agar gambar menutupi seluruh layar
            width: double.infinity,
            height: double.infinity,
          ),

          // Opsional: Untuk membuat tulisan lebih jelas di atas gambar
          Container(
            color: Colors.black.withAlpha(80),
            width: double.infinity,
            height: double.infinity,
          ),

          // 2. FOREGROUND (Lapisan Atas: Konten Asli)
          Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "Pilih Kategori",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color:
                        Colors.white, // Pastikan tulisan kontras dengan gambar
                  ),
                ),
              ),
              // Row berisi 3 Card Kategori (konten utama)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildCategoryCard(context, "Makanan", Icons.fastfood),
                  _buildCategoryCard(context, "Minuman", Icons.local_drink),
                  _buildCategoryCard(context, "Elektronik", Icons.devices),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ... (lanjutkan dengan fungsi _buildCategoryCard dan class lainnya)
}

// Widget bantuan untuk membuat Card Kategori
Widget _buildCategoryCard(BuildContext context, String title, IconData icon) {
  return GestureDetector(
    onTap: () {
      // Navigasi ke ProductListScreen membawa data kategori [cite: 22, 23]
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductListScreen(categoryName: title),
        ),
      );
    },
    child: Card(
      elevation: 4,
      child: Container(
        width: 100,
        height: 100,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.blue), // [cite: 21]
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ), // [cite: 21]
          ],
        ),
      ),
    ),
  );
}

// --- HALAMAN 2: PRODUCT LIST SCREEN ---
// [cite: 10, 24]
class ProductListScreen extends StatelessWidget {
  final String categoryName;

  ProductListScreen({super.key, required this.categoryName});

  // Dummy data produk berdasarkan kategori
  final Map<String, List<Product>> _products = {
    "Makanan": [
      Product(name: "Burger", price: "Rp 25.000", icon: Icons.lunch_dining),
      Product(name: "Pizza", price: "Rp 80.000", icon: Icons.local_pizza),
      Product(name: "Sate", price: "Rp 20.000", icon: Icons.kebab_dining),
      Product(name: "Roti", price: "Rp 10.000", icon: Icons.bakery_dining),
    ],
    "Minuman": [
      Product(name: "Kopi", price: "Rp 15.000", icon: Icons.coffee),
      Product(name: "Teh", price: "Rp 5.000", icon: Icons.emoji_food_beverage),
      Product(name: "Jus", price: "Rp 12.000", icon: Icons.blender),
      Product(name: "Susu", price: "Rp 8.000", icon: Icons.water_drop),
    ],
    "Elektronik": [
      Product(name: "Laptop", price: "Rp 5.000.000", icon: Icons.laptop),
      Product(name: "HP", price: "Rp 3.000.000", icon: Icons.smartphone),
      Product(name: "Kamera", price: "Rp 4.000.000", icon: Icons.camera_alt),
      Product(name: "Headset", price: "Rp 200.000", icon: Icons.headphones),
    ],
  };

  @override
  Widget build(BuildContext context) {
    // Ambil list produk sesuai kategori, jika tidak ada pakai list kosong
    final List<Product> productList = _products[categoryName] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName), // [cite: 25]
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Daftar Produk $categoryName",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            // GridView 2 kolom
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 Kolom
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.0,
              ),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                final product = productList[index];
                return GestureDetector(
                  onTap: () {
                    // Navigasi ke ProductDetailScreen membawa data produk [cite: 30, 32]
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailScreen(product: product),
                      ),
                    );
                  },
                  child: Card(
                    color: Colors.white,
                    elevation: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          product.icon,
                          size: 50,
                          color: Colors.orange,
                        ), // [cite: 29]
                        const SizedBox(height: 10),
                        Text(
                          product.name,
                          style: const TextStyle(fontSize: 16),
                        ), // [cite: 31]
                        Text(
                          product.price,
                          style: const TextStyle(color: Colors.green),
                        ), // [cite: 31]
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN 3: PRODUCT DETAIL SCREEN ---
// [cite: 11, 33]
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Produk")),
      body: Center(
        //  (Centered column)
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(product.icon, size: 150, color: Colors.blueGrey), // [cite: 36]
            const SizedBox(height: 20),
            Text(
              product.name,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ), // [cite: 37]
            ),
            const SizedBox(height: 10),
            Text(
              product.price,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.green,
                fontWeight: FontWeight.w500,
              ), // [cite: 38]
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context); // [cite: 40]
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text("Kembali"),
            ),
          ],
        ),
      ),
    );
  }
}
