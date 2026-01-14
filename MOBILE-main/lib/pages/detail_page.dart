import 'package:flutter/material.dart';
import '../models/obat.dart';
import 'form_page.dart';

class DetailPage extends StatelessWidget {
  final Obat obat;
  const DetailPage({super.key, required this.obat});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Obat'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${obat.nama}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text('Kategori: ${obat.kategori}'),
            const SizedBox(height: 8),
            Text('Harga: Rp ${obat.harga}'),
            const SizedBox(height: 8),
            Text('Stok: ${obat.stok}'),
            const SizedBox(height: 8),
            Text(
              'Kadaluarsa: ${obat.kadaluarsa.toLocal().toString().split(' ')[0]}',
            ),

            const SizedBox(height: 30),

            // EDIT
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pink),
                child: const Text('Edit & Tambah Stok'),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FormPage(obat: obat),
                    ),
                  );

                  if (result != null && result is Obat) {
                    Navigator.pop(context, result);
                  }
                },
              ),
            ),

            const SizedBox(height: 12),

            // HAPUS
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('Hapus Obat'),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Hapus Obat'),
                      content:
                          const Text('Yakin ingin menghapus obat ini?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Batal'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pop(context, 'hapus');
                          },
                          child: const Text(
                            'Hapus',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
