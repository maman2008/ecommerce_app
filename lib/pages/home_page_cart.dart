import 'package:ecommerce_app/pages/chat_feature.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0062FF),
        scaffoldBackgroundColor: const Color(0xFFE6F0FF),
      ),
      home: const HomePage(),
      routes: {
        'ChatFeature': (context) => const HomePageScreen(),     // ✅ arahkan ke ChatPage
        'AccountPage': (context) => const AccountPage(), // ✅ arahkan ke AccountPage
      },
    );
  }
}

// =================== HOME PAGE ===================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<bool> isFavorite = [false, false, false, false, false];
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6F0FF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.shopping_bag, color: Color(0xFF0062FF)),
            SizedBox(width: 8),
            Text(
              "Belanja.in",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF0062FF),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Color(0xFF0062FF)),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.chat, color: Color(0xFF0062FF)),
            onPressed: () {
              Navigator.pushNamed(context, 'ChatFeature');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Cari produk...",
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Color(0xFF0062FF)),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🎯 Promo Banner dengan Ikon
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0062FF), Color(0xFF5C9AFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.local_offer, color: Colors.white, size: 18),
                            SizedBox(width: 5),
                            Text(
                              "Penawaran Spesial!",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Text(
                          "Dapatkan diskon 30% untuk semua produk",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.discount,
                      color: Color(0xFF0062FF),
                      size: 40,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🏷️ Categories
            const Text(
              "Kategori",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0062FF),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryCard("Pakaian", Icons.checkroom),
                  const SizedBox(width: 10),
                  _buildCategoryCard("Sepatu", Icons.shopping_bag),
                  const SizedBox(width: 10),
                  _buildCategoryCard("Tas", Icons.work),
                  const SizedBox(width: 10),
                  _buildCategoryCard("Aksesoris", Icons.watch),
                  const SizedBox(width: 10),
                  _buildCategoryCard("Elektronik", Icons.phone_iphone),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ⭐ Produk Terlaris
            const Text(
              "Produk Terlaris",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0062FF),
              ),
            ),
            const SizedBox(height: 10),

            // 🛒 Grid Produk
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.75,
              children: [
                _buildProductCard(0, "Sepatu Hoka Pria", "assets/image/image3.png", 120, 20,
                    "Sepatu lari nyaman untuk aktivitas sehari-hari."),
                _buildProductCard(1, "Sepatu Hoka original", "assets/image/image4.png", 350, 15,
                    "Sepatu Hoka trendy dan nyaman dipakai."),
                _buildProductCard(2, "Sepatu Hoka Pria & Wanita", "assets/image/image5.png", 250, 10,
                    "Sepatu Hoka ....."),
                _buildProductCard(3, "Smartwatch", "assets/image/image6.png", 412, 15,
                    "Smartwatch Huwawei dengan fitur kesehatan, chat, dan fitur yang lainnya."),
                _buildProductCard(4, "Kaos Olahraga Hoka", "assets/image/image7.png", 150, 25,
                    "Kaos katun berkualitas tinggi untuk olahraga."),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E3A8A), Color(0xFF4A90E2)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 15,
                offset: Offset(0, -5),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
                if (index == 2) { // Jika menekan ikon profil
                  Navigator.pushNamed(context, 'AccountPage');
                }
              });
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                activeIcon: Icon(Icons.shopping_cart),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: "",
              ),
            ],
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,
            iconSize: 28,
          ),
        ),
      ),
    );
  }

  // 🔹 Category Card
  Widget _buildCategoryCard(String title, IconData icon) {
    return Container(
      width: 80,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: Color(0xFFE6F0FF),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 24, color: const Color(0xFF0062FF)),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0062FF), fontSize: 12),
          ),
        ],
      ),
    );
  }

  // 🔹 Product Card
  Widget _buildProductCard(int index, String title, String imagePath, int price, int discount, String description) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 100,
                      width: double.infinity,
                      color: Colors.white,
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.shopping_bag, color: Color(0xFF0062FF), size: 40);
                        },
                      ),
                    ),
                  ),
                ),
                if (discount > 0)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF4757),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "-$discount%",
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10),
                      ),
                    ),
                  ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        isFavorite[index] = !isFavorite[index];
                      });
                    },
                    icon: Icon(
                      isFavorite[index] ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite[index] ? Colors.red : const Color(0xFF0062FF),
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Rp${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color(0xFF0062FF),
                      ),
                    ),
                    if (discount > 0)
                      Text(
                        "Rp${(price * 100 / (100 - discount)).round().toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF0062FF),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailProductScreen(
                            title: title,
                            image: imagePath,
                            price: price,
                            discount: discount,
                            description: description,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =================== CHAT PAGE ===================
class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0062FF)),
        ),
        title: const Text(
          "Chat",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0062FF),
          ),
        ),
      ),
      body: const Center(
        child: Text(
          "Halaman Chat",
          style: TextStyle(fontSize: 24, color: Color(0xFF0062FF)),
        ),
      ),
    );
  }
}

// =================== ACCOUNT PAGE ===================
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0062FF)),
        ),
        title: const Text(
          "Profil Saya",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0062FF),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Info
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFE6F0FF),
                    child: Icon(
                      Icons.person,
                      color: Color(0xFF0062FF),
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Nama Pengguna",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0062FF),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "user@example.com",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit, color: Color(0xFF0062FF)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // Menu Options
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildMenuOption(Icons.shopping_bag, "Pesanan Saya", () {}),
                  _buildMenuOption(Icons.favorite_border, "Favorit", () {}),
                  _buildMenuOption(Icons.location_on, "Alamat", () {}),
                  _buildMenuOption(Icons.payment, "Pembayaran", () {}),
                  _buildMenuOption(Icons.notifications, "Notifikasi", () {}),
                  _buildMenuOption(Icons.security, "Privasi & Keamanan", () {}),
                  _buildMenuOption(Icons.help, "Bantuan", () {}),
                  _buildMenuOption(Icons.info, "Tentang Aplikasi", () {}),
                  _buildMenuOption(Icons.logout, "Keluar", () {}, isLast: true),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuOption(IconData icon, String title, VoidCallback onTap, {bool isLast = false}) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: const Color(0xFF0062FF)),
          title: Text(title, style: const TextStyle(color: Color(0xFF0062FF))),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF0062FF)),
          onTap: onTap,
        ),
        if (!isLast) const Divider(height: 1, indent: 20),
      ],
    );
  }
}

// =================== DETAIL PAGE ===================
class DetailProductScreen extends StatefulWidget {
  final String title;
  final String image;
  final int price;
  final int discount;
  final String description;

  const DetailProductScreen({
    super.key,
    required this.title,
    required this.image,
    required this.price,
    required this.discount,
    required this.description,
  });

  @override
  State<DetailProductScreen> createState() => _DetailProductScreenState();
}

class _DetailProductScreenState extends State<DetailProductScreen> {
  int _quantity = 1;
  bool _isFavorite = false;
  int _selectedSize = 2;
  int _selectedColor = 0;

  // Daftar warna yang tersedia
  final List<Color> availableColors = [
    Colors.black,
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.yellow,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0062FF)),
        ),
        title: const Text(
          "Detail Produk",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Color(0xFF0062FF),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _isFavorite = !_isFavorite;
              });
            },
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : const Color(0xFF0062FF),
              size: 24,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share, color: Color.fromARGB(255, 0, 98, 255), size: 24),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Center(
                  child: Container(
                    height: 300,
                    color: Colors.white,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        widget.image,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.shopping_bag, color: Color(0xFF0062FF), size: 80);
                        },
                      ),
                    ),
                  ),
                ),
                if (widget.discount > 0)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF4757),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "-${widget.discount}% OFF",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0062FF),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Rp${widget.price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0062FF),
                      ),
                    ),
                    if (widget.discount > 0)
                      Text(
                        "Rp${(widget.price * 100 / (100 - widget.discount)).round().toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}",
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Rating and Reviews
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                const Text("4.8", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 4),
                const Text("(128 ulasan)", style: TextStyle(color: Colors.grey)),
                const SizedBox(width: 16),
                const Icon(Icons.sell, color: Colors.green, size: 20),
                const SizedBox(width: 4),
                const Text("Tersedia", style: TextStyle(color: Colors.green)),
              ],
            ),
            const SizedBox(height: 20),
            
            // Size Selection (for shoes and clothing items)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Ukuran", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0062FF))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildSizeOption("39", 0),
                    _buildSizeOption("40", 1),
                    _buildSizeOption("41", 2),
                    _buildSizeOption("42", 3),
                    _buildSizeOption("43", 4),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
            
            // Color Selection
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Warna", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0062FF))),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (int i = 0; i < availableColors.length; i++)
                      _buildColorOption(availableColors[i], i),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
            
            // Quantity Selection
            const Text("Jumlah", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0062FF))),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFE6F0FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove, color: Color(0xFF0062FF), size: 20),
                    onPressed: () {
                      setState(() {
                        if (_quantity > 1) _quantity--;
                      });
                    },
                  ),
                  Text(
                    "$_quantity",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0062FF),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add, color: Color(0xFF0062FF), size: 20),
                    onPressed: () {
                      setState(() {
                        _quantity++;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            
            // Product Details
            const Text("Detail Produk", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0062FF))),
            const SizedBox(height: 8),
            Text(
              widget.description,
              style: const TextStyle(fontSize: 14, color: Colors.grey, height: 1.5),
            ),
            const SizedBox(height: 16),
            
            // Features
            const Row(
              children: [
                Icon(Icons.eco, color: Colors.green, size: 18),
                SizedBox(width: 8),
                Text("Bahan berkualitas tinggi", style: TextStyle(fontSize: 14)),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              children: [
                Icon(Icons.local_shipping, color: Color(0xFF0062FF), size: 18),
                SizedBox(width: 8),
                Text("Gratis ongkir untuk order di atas Rp200rb", style: TextStyle(fontSize: 14)),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              children: [
                Icon(Icons.assignment_return, color: Color(0xFF0062FF), size: 18),
                SizedBox(width: 8),
                Text("Kebijakan return 30-hari", style: TextStyle(fontSize: 14)),
              ],
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Wishlist button
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF0062FF)),
                borderRadius: BorderRadius.circular(10),
              ),
              child: IconButton(
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                },
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: const Color(0xFF0062FF),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Add to cart button
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${widget.title} ditambahkan ke keranjang!"),
                      action: SnackBarAction(
                        label: "LIHAT KERANJANG",
                        textColor: Colors.white,
                        onPressed: () {},
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0062FF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_cart, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      "Tambah ke Keranjang",
                      style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSizeOption(String size, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSize = index;
        });
      },
      child: Container(
        width: 50,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _selectedSize == index ? const Color(0xFF0062FF) : Colors.transparent,
          border: Border.all(color: const Color(0xFF0062FF)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          size,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _selectedSize == index ? Colors.white : const Color(0xFF0062FF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildColorOption(Color color, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedColor = index;
        });
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: _selectedColor == index
            ? Border.all(color: const Color.fromARGB(255, 0, 98, 255), width: 3)
            : null,
        ),
      ),
    );
  }
}