// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Obat {
  final String id;
  final String nama;
  final String kategori;
  final int stok;
  final int harga;
  final String namaLowercase;

  Obat({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.stok,
    required this.harga,
    required this.namaLowercase,
  });

  factory Obat.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Obat(
      id: doc.id,
      nama: data['nama'] ?? '',
      kategori: data['kategori'] ?? '',
      stok: data['stok'] ?? 0,
      harga: data['harga'] ?? 0,
      namaLowercase: data['namaLowercase'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nama': nama,
      'kategori': kategori,
      'stok': stok,
      'harga': harga,
      'namaLowercase': nama.toLowerCase(),
    };
  }
}

class ObatStokPage extends StatefulWidget {
  const ObatStokPage({super.key});

  @override
  State<ObatStokPage> createState() => _ObatStokPageState();
}

class _ObatStokPageState extends State<ObatStokPage> {
  String _filterStok = "Semua";
  String _filterKategori = "Semua";
  final List<String> stokFilters = ["Semua", "Stok Habis", "Akan Habis"];
  final List<String> kategoriFilters = [
    "Semua",
    "Tablet",
    "Kapsul",
    "Sirup",
    "Cair",
  ];
  final TextEditingController _searchController = TextEditingController();
  String _search = "";
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _search = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Query _buildFirestoreQuery() {
    Query query = _firestore.collection('obat');
    if (_filterStok == "Stok Habis") {
      query = query.where('stok', isEqualTo: 0);
    } else if (_filterStok == "Akan Habis") {
      query = query
          .where('stok', isGreaterThan: 0)
          .where('stok', isLessThanOrEqualTo: 20);
    }
    if (_filterKategori != "Semua") {
      query = query.where('kategori', isEqualTo: _filterKategori);
    }
    if (_search.isNotEmpty) {
      String queryLower = _search;
      query = query
          .where('namaLowercase', isGreaterThanOrEqualTo: queryLower)
          .where('namaLowercase', isLessThanOrEqualTo: '$queryLower\uf8ff');
    }
    return query;
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          "Obat & Stok",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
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
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Cari nama obat...",
                        hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
                        prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Filter stok chip
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: stokFilters.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final filter = stokFilters[index];
                          final bool isActive = _filterStok == filter;
                          return ChoiceChip(
                            label: Text(filter),
                            labelStyle: GoogleFonts.poppins(
                              color: isActive
                                  ? Colors.white
                                  : const Color(0xFF00897B),
                              fontWeight: FontWeight.w600,
                            ),
                            selected: isActive,
                            onSelected: (selected) {
                              setState(() {
                                _filterStok = filter;
                              });
                            },
                            selectedColor: const Color(0xFF00897B),
                            backgroundColor: const Color(
                              0xFF00897B,
                            ).withOpacity(0.1),
                            showCheckmark: false,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: isActive
                                    ? const Color(0xFF00897B)
                                    : Colors.transparent,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: kategoriFilters.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final filter = kategoriFilters[index];
                          final bool isActive = _filterKategori == filter;
                          return ChoiceChip(
                            label: Text(filter),
                            labelStyle: GoogleFonts.poppins(
                              color: isActive
                                  ? Colors.white
                                  : const Color(0xFF00897B),
                              fontWeight: FontWeight.w600,
                            ),
                            selected: isActive,
                            onSelected: (selected) {
                              setState(() {
                                _filterKategori = filter;
                              });
                            },
                            selectedColor: const Color(0xFF00897B),
                            backgroundColor: const Color(
                              0xFF00897B,
                            ).withOpacity(0.1),
                            showCheckmark: false,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: isActive
                                    ? const Color(0xFF00897B)
                                    : Colors.transparent,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },
        body: StreamBuilder<QuerySnapshot>(
          stream: _buildFirestoreQuery().snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return Center(
                child: Text(
                  'Tidak ada data obat ditemukan.',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              );
            }

            final docs = snapshot.data!.docs;

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final obat = Obat.fromSnapshot(docs[index]);
                Color stokColor = Colors.green.shade600;
                String stokText = "${obat.stok} Tersisa";
                if (obat.stok == 0) {
                  stokColor = Colors.red.shade700;
                  stokText = "Stok Habis";
                } else if (obat.stok <= 20) {
                  stokColor = Colors.orange.shade700;
                  stokText = "${obat.stok} (Akan Habis)";
                }
                IconData iconData;
                switch (obat.kategori.toLowerCase()) {
                  case "tablet":
                    iconData = Icons.medication_outlined;
                    break;
                  case "kapsul":
                    iconData = Icons.medication_liquid_outlined;
                    break;
                  case "sirup":
                    iconData = Icons.local_drink_outlined;
                    break;
                  case "cair":
                    iconData = Icons.opacity_outlined;
                    break;
                  default:
                    iconData = Icons.inventory_2_outlined;
                }
                return Card(
                  elevation: 2,
                  shadowColor: Colors.black.withOpacity(0.05),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: const Color(
                            0xFF00897B,
                          ).withOpacity(0.1),
                          child: Icon(iconData, color: const Color(0xFF00897B)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                obat.nama,
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                obat.kategori,
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              stokText,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: stokColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Rp ${obat.harga}",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          _showTambahObatModal(context);
        },
        backgroundColor: const Color(0xFF00897B),
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          "Tambah Obat",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showTambahObatModal(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final _namaController = TextEditingController();
    final _kategoriController = TextEditingController();
    final _stokController = TextEditingController();
    final _hargaController = TextEditingController();

    showModalBottomSheet(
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
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Tambah Obat Baru",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _namaController,
                    decoration: const InputDecoration(labelText: "Nama Obat"),
                    validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
                  ),
                  TextFormField(
                    controller: _kategoriController,
                    decoration: const InputDecoration(
                      labelText: "Kategori (Tablet, Sirup, dll)",
                    ),
                    validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
                  ),
                  TextFormField(
                    controller: _stokController,
                    decoration: const InputDecoration(labelText: "Jumlah Stok"),
                    keyboardType: TextInputType.number,
                    validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
                  ),
                  TextFormField(
                    controller: _hargaController,
                    decoration: const InputDecoration(labelText: "Harga (Rp)"),
                    keyboardType: TextInputType.number,
                    validator: (value) => value!.isEmpty ? "Wajib diisi" : null,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00897B),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final nama = _namaController.text;
                        final kategori = _kategoriController.text;
                        final stok = int.tryParse(_stokController.text) ?? 0;
                        final harga = int.tryParse(_hargaController.text) ?? 0;
                        try {
                          await _firestore.collection('obat').add({
                            'nama': nama,
                            'kategori': kategori,
                            'stok': stok,
                            'harga': harga,
                            'namaLowercase': nama
                                .toLowerCase(), // perbaiki field
                          });
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Obat berhasil ditambahkan"),
                            ),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Gagal menambah obat: $e")),
                          );
                        }
                      }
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
              ),
            ),
          ),
        );
      },
    );
  }
}
