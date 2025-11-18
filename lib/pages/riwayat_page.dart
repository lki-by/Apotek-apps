import 'package:flutter/material.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  final List<Map<String, dynamic>> riwayat = [
    {
      'tanggal': '2024-06-01',
      'nama': 'Paracetamol 500mg',
      'jumlah': 2,
      'total': 16000,
      'tipe': 'Penjualan',
    },
    {
      'tanggal': '2024-06-01',
      'nama': 'Vitamin C 1000mg',
      'jumlah': 1,
      'total': 55000,
      'tipe': 'Penjualan',
    },
    {
      'tanggal': '2024-05-31',
      'nama': 'Betadine',
      'jumlah': 3,
      'total': 54000,
      'tipe': 'Penjualan',
    },
    {
      'tanggal': '2024-05-31',
      'nama': 'Minyak Kayu Putih',
      'jumlah': 1,
      'total': 30000,
      'tipe': 'Pengeluaran',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          "Riwayat Transaksi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 3,
        shadowColor: const Color(0xFF00897B).withOpacity(0.3),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: riwayat.length,
        itemBuilder: (context, index) {
          final item = riwayat[index];
          final isPenjualan = item['tipe'] == 'Penjualan';
          return Card(
            elevation: 2,
            shadowColor: Colors.black.withOpacity(0.05),
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isPenjualan
                    ? const Color(0xFF00897B).withOpacity(0.15)
                    : Colors.orange.withOpacity(0.15),
                child: Icon(
                  isPenjualan
                      ? Icons.shopping_cart_outlined
                      : Icons.money_off_csred_outlined,
                  color: isPenjualan ? const Color(0xFF00897B) : Colors.orange,
                ),
              ),
              title: Text(
                item['nama'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "${item['tanggal']} • Jumlah: ${item['jumlah']}",
                style: TextStyle(color: Colors.grey[700]),
              ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Rp ${item['total']}",
                    style: TextStyle(
                      color: isPenjualan
                          ? const Color(0xFF00897B)
                          : Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    item['tipe'],
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
