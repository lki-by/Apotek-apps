// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class StafApotekerPage extends StatefulWidget {
  const StafApotekerPage({super.key});

  @override
  State<StafApotekerPage> createState() => _StafApotekerPageState();
}

class _StafApotekerPageState extends State<StafApotekerPage> {
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  Future<void> _showAddStafModal(BuildContext context) async {
    final _namaController = TextEditingController();
    final _nomorController = TextEditingController();
    final _bagianController = TextEditingController();
    File? _fotoFile;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
            top: 24,
            left: 24,
            right: 24,
          ),
          child: StatefulBuilder(
            builder: (context, setModalState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Tambah Staf Apoteker",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF00897B),
                    ),
                  ),
                  const SizedBox(height: 18),
                  GestureDetector(
                    onTap: () async {
                      final picker = ImagePicker();
                      final picked = await picker.pickImage(
                        source: ImageSource.gallery,
                      );
                      if (picked != null) {
                        setModalState(() {
                          _fotoFile = File(picked.path);
                        });
                      }
                    },
                    child: CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: _fotoFile != null
                          ? FileImage(_fotoFile!)
                          : null,
                      child: _fotoFile == null
                          ? Icon(
                              Icons.camera_alt_outlined,
                              color: Colors.grey[400],
                              size: 32,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 18),
                  TextFormField(
                    controller: _namaController,
                    decoration: InputDecoration(
                      labelText: "Nama Staf",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nomorController,
                    decoration: InputDecoration(
                      labelText: "Nomor HP",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _bagianController,
                    decoration: InputDecoration(
                      labelText: "Bagian",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00897B),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: Text(
                      "Simpan",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection('staf_apoteker')
                          .add({
                            'nama': _namaController.text,
                            'nomor_hp': _nomorController.text,
                            'bagian': _bagianController.text,
                            'foto_url': '', // kosong, hanya lokal
                            'created_at': FieldValue.serverTimestamp(),
                          });
                      Navigator.pop(ctx);
                    },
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

  Color _getAvatarColor(String name) {
    // Warna random berdasarkan nama
    final colors = [
      Colors.teal,
      Colors.deepPurple,
      Colors.indigo,
      Colors.orange,
      Colors.pink,
      Colors.green,
      Colors.blueGrey,
    ];
    return colors[name.hashCode % colors.length].withOpacity(0.8);
  }

  String _getInitials(String name) {
    if (name.isEmpty) return '';
    var parts = name.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      appBar: AppBar(
        title: Text(
          "Staf Apoteker",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFF00897B),
        elevation: 0,
        leading: Navigator.canPop(context)
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            onPressed: () => _showAddStafModal(context),
            tooltip: "Tambah Staf",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                labelText: "Cari Staf Apoteker...",
                labelStyle: GoogleFonts.poppins(color: Colors.grey[600]),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF00897B)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              style: GoogleFonts.poppins(fontSize: 16),
              onChanged: (val) {
                setState(() {
                  searchQuery = val.toLowerCase();
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('staf_apoteker')
                    .orderBy('created_at', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final docs = snapshot.data?.docs ?? [];
                  final filtered = docs.where((doc) {
                    final nama = (doc['nama'] ?? '').toString().toLowerCase();
                    return nama.contains(searchQuery);
                  }).toList();

                  if (filtered.isEmpty) {
                    return const Center(
                      child: Text("Tidak ada staf ditemukan."),
                    );
                  }

                  return ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, idx) {
                      final staf = filtered[idx];
                      final nama = staf['nama'] ?? '';
                      final bagian = staf['bagian'] ?? '';
                      final nomor = staf['nomor_hp'] ?? '';
                      final fotoUrl = staf['foto_url'] ?? '';

                      return Card(
                        elevation: 2,
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 10,
                          ),
                          child: Row(
                            children: [
                              fotoUrl != null && fotoUrl.isNotEmpty
                                  ? CircleAvatar(
                                      backgroundImage: NetworkImage(fotoUrl),
                                      radius: 28,
                                    )
                                  : CircleAvatar(
                                      radius: 28,
                                      backgroundColor: _getAvatarColor(nama),
                                      child: Text(
                                        _getInitials(nama),
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                      ),
                                    ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      nama,
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      "Bagian: $bagian",
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                    Text(
                                      "Nomor HP: $nomor",
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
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
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddStafModal(context),
        backgroundColor: const Color(0xFF00897B),
        icon: const Icon(Icons.person_add_alt_1, color: Colors.white),
        label: Text(
          "Tambah Staf",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 16,
          ),
        ),
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
