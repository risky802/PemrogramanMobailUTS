import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MenuItem {
  const MenuItem({
    required this.nama,
    required this.harga,
    required this.rating,
    required this.waktu,
    required this.icon,
  });

  final String nama;
  final int harga;
  final String rating;
  final String waktu;
  final IconData icon;
}

const List<MenuItem> daftarMenu = [
  MenuItem(
    nama: 'Nasi Pecel',
    harga: 15000,
    rating: '4.8',
    waktu: 'Siap 10 menit',
    icon: Icons.rice_bowl,
  ),
  MenuItem(
    nama: 'Nasi Rawon',
    harga: 17000,
    rating: '4.9',
    waktu: 'Siap 15 menit',
    icon: Icons.soup_kitchen,
  ),
  MenuItem(
    nama: 'Soto',
    harga: 15000,
    rating: '4.8',
    waktu: 'Siap 15 menit',
    icon: Icons.ramen_dining,
  ),
  MenuItem(
    nama: 'Es Teh',
    harga: 5000,
    rating: '4.7',
    waktu: 'Siap 5 menit',
    icon: Icons.local_cafe,
  ),
  MenuItem(
    nama: 'Es Jeruk',
    harga: 7000,
    rating: '4.8',
    waktu: 'Siap 5 menit',
    icon: Icons.local_drink,
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Warung Bu Lilik',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F7F8),
      ),
      // Halaman awal adalah Home Menu
      home: const HomeMenuPage(),
    );
  }
}

// HALAMAN HOME MENU

class HomeMenuPage extends StatelessWidget {
  const HomeMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFCBE5EE), Color(0xFFE5F2F6), Color(0xFFF4F7F8)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header (Avatar, Keranjang Kosong, Search)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const CircleAvatar(
                      radius: 21,
                      backgroundColor: Color(0xFF00768E),
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    Row(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(24),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PesananKosongPage(),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.shopping_bag_outlined,
                              color: Color(0xFF181C1E),
                              size: 20,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.search,
                            color: Color(0xFF181C1E),
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00768E),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Warung\nBu Lilik',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const PesananPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF181C1E),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                            ),
                            child: const Text(
                              'Pesan Sekarang',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Ilustrasi warung
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.storefront_rounded,
                          size: 62,
                          color: Colors.amberAccent,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Indikator titik banner
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 18,
                      height: 6,
                      decoration: BoxDecoration(
                        color: const Color(0xFF005C6F),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFFBEC8CC),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFFBEC8CC),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Judul Menu Tersedia
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Menu Tersedia',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF181C1E),
                      ),
                    ),
                    Text(
                      'Lihat Semua',
                      style: TextStyle(fontSize: 12, color: Color(0xFF6F797D)),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Daftar Menu
                Expanded(
                  child: ListView.builder(
                    itemCount: daftarMenu.length,
                    itemBuilder: (context, index) {
                      return _buildMenuCard(context, daftarMenu[index]);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget bantuan untuk kartu menu pada Home Menu
  Widget _buildMenuCard(BuildContext context, MenuItem menu) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFFE5F2F6),
                child: Icon(
                  menu.icon,
                  color: const Color(0xFF00768E),
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      menu.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Color(0xFF181C1E),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rp. ${menu.harga}',
                      style: const TextStyle(
                        color: Color(0xFF6F797D),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert, color: Color(0xFF6F797D), size: 20),
            ],
          ),
          const Divider(height: 20, thickness: 0.6, color: Color(0xFFE5E9EA)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.star, color: Color(0xFFF59E0B), size: 16),
                  const SizedBox(width: 4),
                  Text(
                    menu.rating,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Color(0xFF181C1E),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    menu.waktu,
                    style: const TextStyle(
                      color: Color(0xFF6F797D),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PesananPage(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F4F6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.shopping_cart_outlined,
                    color: Color(0xFF181C1E),
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// 2. HALAMAN PESANAN (KOSONG)

class PesananKosongPage extends StatelessWidget {
  const PesananKosongPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00768E),
      body: Column(
        children: [
          // Header
          SafeArea(bottom: false, child: _buildPesananHeader(context)),

          // Konten Keranjang Kosong
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Icon(
                        Icons.shopping_basket_rounded,
                        size: 56,
                        color: Color(0xFFCBE5EE),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Keranjang masih kosong',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Yuk tambahkan makanan atau minuman favoritmu!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFFE5F2F6), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Panel Bawah Total Biaya (Kosong)
          _buildBottomPaymentBar(
            totalText: 'Rp.0',
            isEnabled: false,
            onPressed: null,
          ),
        ],
      ),
    );
  }
}

// 3. HALAMAN PESANAN (PILIH MENU & HITUNG TOTAL)
class PesananPage extends StatefulWidget {
  const PesananPage({super.key});

  @override
  State<PesananPage> createState() => _PesananPageState();
}

class _PesananPageState extends State<PesananPage> {
  // Semua jumlah menu awalnya 0
  final List<int> _jumlahPesanan = List<int>.filled(daftarMenu.length, 0);

  int get _totalItem {
    int total = 0;
    for (final qty in _jumlahPesanan) {
      total += qty;
    }
    return total;
  }

  int get _totalHarga {
    int total = 0;
    for (int i = 0; i < daftarMenu.length; i++) {
      total += daftarMenu[i].harga * _jumlahPesanan[i];
    }
    return total;
  }

  void _tambahJumlah(int index) {
    setState(() {
      _jumlahPesanan[index]++;
    });
  }

  void _kurangiJumlah(int index) {
    if (_jumlahPesanan[index] == 0) return;
    setState(() {
      _jumlahPesanan[index]--;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool bisaBayar = _totalItem > 0;

    return Scaffold(
      backgroundColor: const Color(0xFF00768E),
      body: Column(
        children: [
          // Header
          SafeArea(bottom: false, child: _buildPesananHeader(context)),

          // Daftar Menu Pesanan
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: daftarMenu.length,
              itemBuilder: (context, index) {
                return _buildOrderItemCard(index);
              },
            ),
          ),

          _buildBottomPaymentBar(
            totalText: 'Rp. $_totalHarga',
            isEnabled: bisaBayar,
            onPressed: bisaBayar
                ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PembayaranBerhasilPage(
                          totalHarga: _totalHarga,
                          totalItem: _totalItem,
                        ),
                      ),
                    );
                  }
                : null,
          ),
        ],
      ),
    );
  }

  // Kartu item pada halaman Pesanan
  Widget _buildOrderItemCard(int index) {
    final MenuItem menu = daftarMenu[index];
    final int qty = _jumlahPesanan[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFFE5F2F6),
            child: Icon(menu.icon, color: const Color(0xFF00768E), size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menu.nama,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Color(0xFF181C1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Rp. ${menu.harga}',
                  style: const TextStyle(
                    color: Color(0xFF6F797D),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F4F6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                InkWell(
                  key: Key('kurang_$index'),
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _kurangiJumlah(index),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.remove,
                      size: 16,
                      color: Color(0xFF3F484C),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    '$qty',
                    key: Key('qty_$index'),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Color(0xFF181C1E),
                    ),
                  ),
                ),
                InkWell(
                  key: Key('tambah_$index'),
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _tambahJumlah(index),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.add, size: 16, color: Color(0xFF00768E)),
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

// 4. HALAMAN PEMBAYARAN BERHASIL
class PembayaranBerhasilPage extends StatelessWidget {
  const PembayaranBerhasilPage({
    super.key,
    required this.totalHarga,
    required this.totalItem,
  });

  final int totalHarga;
  final int totalItem;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFCBE5EE), Color(0xFFE5F2F6), Color(0xFFF4F7F8)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Konten tengah (ikon struk + status pembayaran)
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 112,
                            height: 112,
                            decoration: BoxDecoration(
                              color: const Color(0xFFD5E9F0),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: const Icon(
                              Icons.receipt_long_rounded,
                              size: 62,
                              color: Color(0xFF45636D),
                            ),
                          ),
                          Positioned(
                            right: -4,
                            bottom: -4,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Color(0xFF00768E),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 20,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                          ),
                          children: [
                            TextSpan(
                              text: 'Pembayaran\n',
                              style: TextStyle(color: Color(0xFF181C1E)),
                            ),
                            TextSpan(
                              text: 'Berhasil',
                              style: TextStyle(color: Color(0xFF00768E)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Total bayar : Rp $totalHarga ($totalItem item)',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF3F484C),
                        ),
                      ),
                    ],
                  ),
                ),

                // Tombol Bawah (Kembali & Lihat ringkasan order)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF181C1E),
                      side: const BorderSide(color: Color(0xFFDAE4E8)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Kembali',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00768E),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      'Lihat ringkasan order',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// WIDGET BANTUAN BERSAMA (HALAMAN PESANAN)
Widget _buildPesananHeader(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF181C1E),
                size: 20,
              ),
            ),
          ),
        ),
        const Text(
          'Pesanan',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

Widget _buildBottomPaymentBar({
  required String totalText,
  required bool isEnabled,
  required VoidCallback? onPressed,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
    decoration: const BoxDecoration(color: Colors.white),
    child: SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Biaya',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF181C1E),
                ),
              ),
              Text(
                totalText,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF181C1E),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: isEnabled
                    ? const Color(0xFF00768E)
                    : const Color(0xFF9AC1CB),
                disabledBackgroundColor: const Color(0xFF9AC1CB),
                foregroundColor: Colors.white,
                disabledForegroundColor: const Color(0xFF181C1E),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'Bayar Sekarang',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
