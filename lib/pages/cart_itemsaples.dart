import 'package:ecommerce_app/pages/home_page_cart.dart';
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
        scaffoldBackgroundColor: const Color(0xFFF5F9FF),
      ),
      home: const CartPage(),
    );
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final List<CartItem> _cartItems = [
    CartItem(
      name: "Sepatu Hoka Original Edition",
      price: 350,
      originalPrice: 400,
      image: "assets/image/image4.png",
      quantity: 1,
    ),
    CartItem(
      name: "Sepatu Hoka Unisex Sport",
      price: 250,
      originalPrice: 280,
      image: "assets/image/image5.png",
      quantity: 1,
    ),
    CartItem(
      name: "Smartwatch Huawei Pro",
      price: 412,
      originalPrice: 450,
      image: "assets/image/image6.png",
      quantity: 1,
    ),
  ];

  double _shippingCost = 15.0;
  double _discount = 30.0;
  String _promoCode = "";

  void _updateQuantity(int index, int newQuantity) {
    setState(() {
      if (newQuantity > 0) {
        _cartItems[index].quantity = newQuantity;
      } else {
        _cartItems.removeAt(index);
      }
    });
  }

  double get _subtotal {
    return _cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  double get _totalSavings {
    return _cartItems.fold(0, (sum, item) => 
        sum + ((item.originalPrice - item.price) * item.quantity));
  }

  double get _totalPrice {
    return _subtotal + _shippingCost - _discount;
  }

  void _applyPromoCode() {
    if (_promoCode.toLowerCase() == "diskon10") {
      setState(() {
        _discount = _subtotal * 0.1;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Kode promo berhasil diterapkan! Diskon 10%"),
          backgroundColor: Colors.green,
        ),
      );
    } else if (_promoCode.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Kode promo tidak valid"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
      leading: IconButton(
  onPressed: () => Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const HomePage()),
  ),
  icon: const Icon(Icons.arrow_back, color: Color(0xFF0062FF)),
),
        title: const Text(
          "Keranjang Belanja",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0062FF),
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          if (_cartItems.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Color(0xFF0062FF)),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text("Hapus Semua Item"),
                    content: const Text("Apakah Anda yakin ingin menghapus semua item dari keranjang?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Batal", style: TextStyle(color: Color(0xFF0062FF))),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _cartItems.clear();
                          });
                          Navigator.pop(context);
                        },
                        child: const Text("Hapus", style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _cartItems.isEmpty
                ? _buildEmptyCart()
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Header Items Count
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.shopping_cart, color: Color(0xFF0062FF), size: 20),
                            const SizedBox(width: 8),
                            Text(
                              "${_cartItems.length} Item dalam Keranjang",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0062FF),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Cart Items
                      ..._cartItems.asMap().entries.map((entry) => 
                          _buildCartItem(entry.value, entry.key)),
                      
                      const SizedBox(height: 16),
                      
                      // Promo Code Section
                      _buildPromoCodeSection(),
                    ],
                  ),
          ),
          if (_cartItems.isNotEmpty) _buildTotalSection(),
        ],
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFE6F0FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shopping_cart_outlined, 
                size: 60, color: Color(0xFF0062FF)),
          ),
          const SizedBox(height: 24),
          const Text(
            "Keranjang Belanja Kosong",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0062FF),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Tambahkan produk ke keranjang Anda",
            style: TextStyle(color: Colors.grey, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Navigate to home or product page
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0062FF),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: const Text(
              "Jelajahi Produk",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F7FF),
                borderRadius: BorderRadius.circular(8),
                image: DecorationImage(
                  image: AssetImage(item.image),
                  fit: BoxFit.cover,
                  onError: (exception, stackTrace) => const Icon(Icons.shopping_bag),
                ),
              ),
            ),
            const SizedBox(width: 16),
            
            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  
                  // Price with discount
                  Row(
                    children: [
                      Text(
                        "\$${item.price.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF0062FF),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (item.originalPrice > item.price)
                        Text(
                          "\$${item.originalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Quantity Controls and Delete
                  Row(
                    children: [
                      // Quantity Controls
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F7FF),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFF0062FF), width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, size: 18),
                              color: const Color(0xFF0062FF),
                              onPressed: () {
                                _updateQuantity(index, item.quantity - 1);
                              },
                            ),
                            Container(
                              width: 30,
                              alignment: Alignment.center,
                              child: Text(
                                item.quantity.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0062FF),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add, size: 18),
                              color: const Color(0xFF0062FF),
                              onPressed: () {
                                _updateQuantity(index, item.quantity + 1);
                              },
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      
                      // Total Price for this item
                      Text(
                        "\$${(item.price * item.quantity).toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF0062FF),
                        ),
                      ),
                      const SizedBox(width: 16),
                      
                      // Delete Button
                      IconButton(
                        icon: const Icon(Icons.delete_outline, 
                            color: Colors.red, size: 22),
                        onPressed: () {
                          _updateQuantity(index, 0);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromoCodeSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Kode Promo",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF0062FF),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Masukkan kode promo",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF0062FF)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _promoCode = value;
                    });
                  },
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: _applyPromoCode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0062FF),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Terapkan",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, -5),
          ),
        ],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Price Breakdown
          _buildPriceRow("Subtotal", "\$${_subtotal.toStringAsFixed(0)}"),
          _buildPriceRow("Pengiriman", "\$${_shippingCost.toStringAsFixed(0)}"),
          _buildPriceRow("Diskon", "-\$${_discount.toStringAsFixed(0)}", 
              valueColor: Colors.green),
          
          const Divider(height: 24, thickness: 1),
          
          _buildPriceRow(
            "Total",
            "\$${_totalPrice.toStringAsFixed(0)}",
            isTotal: true,
          ),
          
          const SizedBox(height: 16),
          
          // Total Savings
          if (_totalSavings > 0)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.savings, color: Colors.green, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    "Anda hemat \$${_totalSavings.toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          
          const SizedBox(height: 16),
          
          // Checkout Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Checkout logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0062FF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "Lanjut ke Pembayaran",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false, Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? const Color(0xFF0062FF) : Colors.black87,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: valueColor ?? (isTotal ? const Color(0xFF0062FF) : Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}

class CartItem {
  final String name;
  final double price;
  final double originalPrice;
  final String image;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    required this.originalPrice,
    required this.image,
    required this.quantity,
  });
}