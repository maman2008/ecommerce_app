import 'package:flutter/material.dart';

// ====================== CHAT LIST PAGE ======================
class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  int _selectedTabIndex = 0;

  final List<Map<String, dynamic>> chats = [
    {"title": "Hoka Official", "subtitle": "Segera pesan sebelum kehabisan.", "time": "12:30", "unread": true},
    {"title": "Adidas Store", "subtitle": "Terima kasih sudah berbelanja.", "time": "12:05", "unread": false},
    {"title": "Skincare Glow", "subtitle": "Pesanan Anda sedang dikirim.", "time": "11:50", "unread": true},
    {"title": "Nike Sport", "subtitle": "Promo diskon 50% hari ini!", "time": "11:20", "unread": false},
    {"title": "Uniqlo Official", "subtitle": "Halo, ada yang bisa kami bantu?", "time": "10:55", "unread": false},
    {"title": "Zara Fashion", "subtitle": "Produk baru sudah tersedia.", "time": "09:30", "unread": true},
    {"title": "Customer Service", "subtitle": "Kami siap membantu Anda.", "time": "08:45", "unread": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "List Chats",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Color(0xFF0062FF)),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔹 Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search chats...",
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF0062FF)),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ),
          ),

          // 🔹 Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                _buildTab(0, "Semua"),
                const SizedBox(width: 10),
                _buildTab(1, "Belum Dibaca"),
              ],
            ),
          ),

          // 🔹 Chat List
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                if (_selectedTabIndex == 1 && !chat["unread"]) return const SizedBox.shrink();
                return _buildChatTile(
                  context,
                  chat["title"],
                  chat["subtitle"],
                  chat["time"],
                  chat["unread"],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF0062FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildTab(int index, String label) {
    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          color: _selectedTabIndex == index ? Colors.white : const Color(0xFF0062FF),
          fontWeight: FontWeight.w600,
        ),
      ),
      selected: _selectedTabIndex == index,
      onSelected: (val) {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      selectedColor: const Color(0xFF0062FF),
      backgroundColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildChatTile(BuildContext context, String title, String subtitle, String time, bool unread) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ChatDetailScreen(shopName: title)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              radius: 25,
              child: const Icon(Icons.person, color: Colors.grey, size: 30),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  time,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                if (unread)
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0062FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text("1", style: TextStyle(color: Colors.white, fontSize: 12)),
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

// ====================== CHAT DETAIL PAGE ======================
class ChatDetailScreen extends StatefulWidget {
  final String shopName;
  const ChatDetailScreen({super.key, required this.shopName});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final List<Map<String, dynamic>> messages = [
    {"text": "Selamat datang! Ada yang bisa kami bantu?", "isSent": false},
    {"text": "Halo", "isSent": true},
    {"text": "Saya ingin menanyakan produk terbaru.", "isSent": true},
  ];

  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        messages.add({"text": _controller.text, "isSent": true});
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey.shade200,
              radius: 18,
              child: const Icon(Icons.person, color: Colors.grey, size: 20),
            ),
            const SizedBox(width: 10),
            Text(
              widget.shopName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0062FF)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final isSent = messages[index]["isSent"] as bool;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    mainAxisAlignment: isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
                    children: [
                      if (!isSent)
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          radius: 16,
                          child: const Icon(Icons.person, color: Colors.grey, size: 18),
                        ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Container(
                          constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: isSent ? const Color(0xFF0062FF) : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(20).copyWith(
                              topRight: isSent ? Radius.zero : const Radius.circular(20),
                              topLeft: !isSent ? Radius.zero : const Radius.circular(20),
                            ),
                          ),
                          child: Text(
                            messages[index]["text"]!,
                            style: TextStyle(
                              color: isSent ? Colors.white : Colors.black,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      if (isSent) const SizedBox(width: 8),
                      if (isSent)
                        CircleAvatar(
                          backgroundColor: Colors.grey.shade200,
                          radius: 16,
                          child: const Icon(Icons.person, color: Colors.grey, size: 18),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: "Tulis pesan...",
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF0062FF),
                  radius: 22,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
