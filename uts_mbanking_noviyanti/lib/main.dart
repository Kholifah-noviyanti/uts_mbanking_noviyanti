import 'package:flutter/material.dart';

void main() {
  runApp(const MyBcaApp());
}

class MyBcaApp extends StatelessWidget {
  const MyBcaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'myBCA Clone UTS-NOVIYANTI', //Nama proyek kamu
      theme: ThemeData(
        //Materi pertemuan 1:Setup Theme & color
        scaffoldBackgroundColor: Color(
          0xFFF5F7F9,
        ), //Latar Belakang abu muda web
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  //Warna-Warna utama khas myBCA
  final Color bcaBlue = const Color(0xFFF0060AF);
  final Color bcaAccent = const Color(0xFFF8F1FF); //Biru muda untuk seksi

  @override
  Widget build(BuildContext) {
    return Scaffold(
      //---APPBAR BIRU(Top Bar)---
      appBar: AppBar(
        backgroundColor: bcaBlue,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          "myBCA",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        //Menambahkan scroll agar tidak tertutup jika layar kecil
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //---HEADER BIRU & SALUAN NAMA---
            Container(
              width: double.infinity,
              color: bcaBlue,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: const Text(
                "HALLO, SITI KHOLIFAH N", //Pastikan nama sesuai nama kamu
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            //---3. KARTU INFORMASI SALDO (CARD)---

            //Materi pertemuan 3: Container, Row, Column, Decoration
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Rekening 901415380510",
                        style: TextStyle(color: Colors.cyan[800], fontSize: 13),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        size: 18,
                        color: Colors.cyan,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "IDR",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          Text(
                            "100.000.000", //contoh saldo
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Icon(Icons.visibility_outlined, color: Colors.grey[400]),
                    ],
                  ),
                ],
              ),
            ),
            //---4. SEKSI MENU UTAMA (GRID 1)---
            //Materi Pertemuan 4: List & Grid(GridView)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(), //Mematikan scroll Grid agar Column utama yang scroll
                crossAxisCount: 4,
                mainAxisSpacing: 20,
                children: [
                  _buildMenuIcon(Icons.swap_horiz, "Transfer", Colors.blue),
                  _buildMenuIcon(
                    Icons.account_balance,
                    "Deposito",
                    Colors.orange,
                  ),
                  _buildMenuIcon(Icons.trending_up, "Welma", Colors.teal),
                  _buildMenuIcon(
                    Icons.event_note,
                    "Transaksi\nTerjadwal",
                    Colors.purple,
                  ),
                  _buildMenuIcon(
                    Icons.description,
                    "e-Statment",
                    Colors.lightBlue,
                  ),
                  _buildMenuIcon(
                    Icons.credit_card,
                    "Kredit",
                    Colors.deepOrange,
                  ),
                  _buildMenuIcon(Icons.wallet, "Flazz", Colors.indigo),
                  _buildMenuIcon(Icons.more_horiz, "Lainnya", Colors.grey),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(thickness: 8, color: Color(0xFFEEEEEE)),
            //---5. SEKSI BAYAR & ISI ULANG---
            Widget_buildsectionTitle("BAYAR&ISI ULANG"),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                children: [
                  _buildMenuIcon(Icons.security, "Asuransi", Colors.blueAccent),
                  _buildMenuIcon(Icons.attach_money, "Pinjaman", Colors.blue),
                  _buildMenuIcon(
                    Icons.sports_esports,
                    "Voucher",
                    Colors.indigo,
                  ),
                  _buildMenuIcon(Icons.tv, "Internet", Colors.blueGrey),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Divider(thickness: 8, color: Color(0xFFEEEEEE)),

            //---6. SEKSE TRANSAKSI FAVORIT---
            Widget_buildsectionTitle("TRANSAKSI FAVORIT"),
            const SizedBox(
              height: 100,
            ), //Memberi spasi di bawah agar tidak tertutup Navbar
          ],
        ),
      ),
      //---7. BOTTOM NAVIGATION BAR(Navigasi Bawah)---
      //Bagian ini adalah materi lanjutan, tapi sudah saya terapka agar nilai UTS maksimal
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, //Memaksa semua item muncul
        selectedItemColor: bcaBlue,
        unselectedItemColor: Colors.grey,
        currentIndex: 0, //Halaman beranda aktif
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Riwayat',
          ),

          //INI BAGIAN LOGO QRIS-NYA
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundColor: Colors.cyan,
              radius: 22,
              child: Padding(
                padding: const EdgeInsets.all(4.0),
                child: Image.asset(
                  'assets/qris_logo.png', //Lihat catatan di atas tentang cara menambahkan logo asli
                  height: 25,
                  color: Colors.white, //Agar logo menjadi warna putih
                  errorBuilder: (context, error, stackTrace) {
                    //Jika logo tidak ditemukan tampilkan teks placeholder
                    return const Text(
                      "QRIS",
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    );
                  },
                ),
              ),
            ),
            label: 'QRIS',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Akun saya',
          ),
        ],
      ),
    );
  }

  //Fungsi helper untuk membuat judul seksi agar kode rapi
  Widget_buildsectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text("Selengkapnya", style: TextStyle(color: bcaBlue, fontSize: 12)),
        ],
      ),
    );
  }

  //Fungsi helper untuk membuat icon menu agar kode rapi
  Widget _buildMenuIcon(IconData icon, String label, color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 30, color: color),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          textAlign:
              TextAlign.center, //Label rata tengah jika lebih dari 1 baris
        ),
      ],
    );
  }
}
