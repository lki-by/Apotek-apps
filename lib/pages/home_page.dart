// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'obat_page.dart';
import 'riwayat_page.dart';
import 'staf_apoteker_page.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> menuItems = [
    {'icon': Icons.medication_liquid_outlined, 'label': 'Obat & Stok'},
    {'icon': Icons.history_outlined, 'label': 'Riwayat'},
    {'icon': Icons.assessment_outlined, 'label': 'Laporan'},
    {'icon': Icons.people_outline, 'label': 'Pelanggan'},
    {'icon': Icons.health_and_safety_outlined, 'label': 'Staf Apoteker'},
    {'icon': Icons.receipt_long_outlined, 'label': 'Pengeluaran'},
    {'icon': Icons.security_outlined, 'label': 'Sekuriti'},
    {'icon': Icons.settings_outlined, 'label': 'Pengaturan'},
  ];

  String namaApotek = "Apotek Sehat Sentosa";
  String alamatApotek = "Jl. Kesehatan No. 123, Jakarta";
  ImageProvider? logoApotek;

  void _showEditApotekModal(BuildContext context) async {
    final _namaController = TextEditingController(text: namaApotek);
    final _alamatController = TextEditingController(text: alamatApotek);
    ImageProvider? tempLogo = logoApotek;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            top: 20,
            left: 20,
            right: 20,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Edit Profil Apotek",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () async {
                      // Pick image from gallery
                      // You need to add image_picker package in pubspec.yaml
                      // import 'package:image_picker/image_picker.dart';
                      // Uncomment below if image_picker is available
                      /*
                      final picker = ImagePicker();
                      final picked = await picker.pickImage(source: ImageSource.gallery);
                      if (picked != null) {
                        setModalState(() {
                          tempLogo = FileImage(File(picked.path));
                        });
                      }
                      */
                    },
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: const Color(0xFF00897B).withOpacity(0.1),
                      backgroundImage: tempLogo,
                      child: tempLogo == null
                          ? const Icon(
                              Icons.local_pharmacy_outlined,
                              color: Color(0xFF00897B),
                              size: 32,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(labelText: "Nama Apotek"),
                  ),
                  TextFormField(
                    controller: _alamatController,
                    decoration: const InputDecoration(
                      labelText: "Alamat Apotek",
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00897B),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () {
                      setState(() {
                        namaApotek = _namaController.text;
                        alamatApotek = _alamatController.text;
                        logoApotek = tempLogo;
                      });
                      Navigator.pop(ctx);
                    },
                    child: Text(
                      "Simpan",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        elevation: 3,
        shadowColor: const Color(0xFF00897B).withOpacity(0.3),
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: Colors.white),
          onPressed: () {},
        ),
        title: Text(
          "Beranda",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none_outlined,
              color: Colors.white,
              size: 28,
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: GestureDetector(
                  onTap: () => _showEditApotekModal(context),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFF00897B).withOpacity(0.1),
                    backgroundImage: logoApotek,
                    child: logoApotek == null
                        ? const Icon(
                            Icons.local_pharmacy_outlined,
                            color: Color(0xFF00897B),
                            size: 30,
                          )
                        : null,
                  ),
                ),
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
                        namaApotek,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.edit,
                        color: Color(0xFF00897B),
                        size: 20,
                      ),
                      onPressed: () => _showEditApotekModal(context),
                      tooltip: "Edit Apotek",
                    ),
                  ],
                ),
                subtitle: Text(
                  alamatApotek,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                trailing: Chip(
                  label: Text(
                    "Owner",
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF00897B),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  backgroundColor: const Color(0xFF00897B).withOpacity(0.1),
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00897B).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.account_balance_wallet_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Total Penjualan Hari Ini",
                          style: GoogleFonts.poppins(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Rp 15.500.000",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Lihat Laporan Detail  →",
                      style: GoogleFonts.poppins(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                "Menu Utama",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.95,
                ),
                itemCount: menuItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00897B), Color(0xFF4DB6AC)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00897B).withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: InkWell(
                      onTap: () {
                        if (item['label'] == 'Obat & Stok') {
                          Get.to(() => ObatStokPage());
                        } else if (item['label'] == 'Riwayat') {
                          Get.to(() => RiwayatPage());
                        } else if (item['label'] == 'Staf Apoteker') {
                          Get.to(() => const StafApotekerPage());
                        }
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(item['icon'], size: 40, color: Colors.white),
                            const SizedBox(height: 12),
                            Text(
                              item['label'],
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFF00897B),
        icon: const Icon(Icons.add_shopping_cart_outlined, color: Colors.white),
        label: Text(
          "Transaksi Baru",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        elevation: 5,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
