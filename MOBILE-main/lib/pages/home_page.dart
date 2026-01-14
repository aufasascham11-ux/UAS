import 'package:flutter/material.dart';
import '../models/obat.dart';
import 'form_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Obat> dataObat = [
    Obat(
      nama: 'Paracetamol 500mg',
      kategori: 'Tablet',
      stok: 12,
      harga: 5000,
      kadaluarsa: DateTime(2024, 3, 15),
    ),
    Obat(
      nama: 'Amoxicillin Sirup',
      kategori: 'Sirup',
      stok: 30,
      harga: 12000,
      kadaluarsa: DateTime(2024, 4, 20),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text('Apotek Sehat'),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FormPage()),
          );

          if (result != null && result is Obat) {
            setState(() {
              dataObat.add(result);
            });
          }
        },
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dataObat.length,
        itemBuilder: (context, index) {
          final obat = dataObat[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.pink,
                child: Icon(Icons.medication, color: Colors.white),
              ),

              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(obat: obat),
                  ),
                );

                if (result == 'hapus') {
                  setState(() {
                    dataObat.removeAt(index);
                  });
                } else if (result != null && result is Obat) {
                  setState(() {
                    dataObat[index] = result;
                  });
                }
              },

              title: Text(
                obat.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kategori: ${obat.kategori}'),
                  Text('Stok: ${obat.stok}'),
                  Text('Harga: Rp ${obat.harga}'),
                ],
              ),

              trailing: Text(
                obat.stok < 10 ? 'KRITIS' : 'AMAN',
                style: TextStyle(
                  color: obat.stok < 10 ? Colors.red : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
