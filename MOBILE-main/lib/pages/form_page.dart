import 'package:flutter/material.dart';
import '../models/obat.dart';

class FormPage extends StatefulWidget {
  final Obat? obat;
  const FormPage({super.key, this.obat});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final namaCtrl = TextEditingController();
  final hargaCtrl = TextEditingController();
  final stokCtrl = TextEditingController();

  final kategoriList = [
    'Obat Bebas',
    'Obat Bebas Terbatas',
    'Obat Keras',
    'Narkotika',
  ];

  String kategori = 'Obat Bebas';
  DateTime kadaluarsa = DateTime.now();

  @override
  void initState() {
    super.initState();

    /// 🔁 JIKA EDIT, ISI DATA LAMA
    if (widget.obat != null) {
      namaCtrl.text = widget.obat!.nama;
      hargaCtrl.text = widget.obat!.harga.toString();
      stokCtrl.text = widget.obat!.stok.toString();
      kategori = widget.obat!.kategori;
      kadaluarsa = widget.obat!.kadaluarsa;
    }
  }

  @override
  void dispose() {
    namaCtrl.dispose();
    hargaCtrl.dispose();
    stokCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      appBar: AppBar(
        title: Text(widget.obat == null ? 'Tambah Obat' : 'Edit Obat'),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: const Color(0xFFFFEEF5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Data Obat',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(height: 20),

                /// NAMA OBAT
                TextField(
                  controller: namaCtrl,
                  decoration: InputDecoration(
                    labelText: 'Nama Obat',
                    prefixIcon: const Icon(Icons.medication, color: Colors.pink),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                /// KATEGORI
                DropdownButtonFormField<String>(
                  value: kategori,
                  items: kategoriList
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => kategori = v!),
                  decoration: InputDecoration(
                    labelText: 'Kategori',
                    prefixIcon:
                        const Icon(Icons.category, color: Colors.pink),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                /// HARGA
                TextField(
                  controller: hargaCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Harga (Rp)',
                    prefixIcon:
                        const Icon(Icons.attach_money, color: Colors.pink),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                /// STOK
                TextField(
                  controller: stokCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Stok',
                    prefixIcon:
                        const Icon(Icons.inventory, color: Colors.pink),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                /// KADALUARSA
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.date_range),
                    label: Text(
                      'Kadaluarsa: ${kadaluarsa.toLocal().toString().split(' ')[0]}',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: kadaluarsa,
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2035),
                      );
                      if (picked != null) {
                        setState(() => kadaluarsa = picked);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 30),

                /// BUTTON SIMPAN
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      if (namaCtrl.text.isEmpty ||
                          hargaCtrl.text.isEmpty ||
                          stokCtrl.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Semua field wajib diisi!'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      final obatBaru = Obat(
                        nama: namaCtrl.text,
                        kategori: kategori,
                        harga: int.parse(hargaCtrl.text),
                        stok: int.parse(stokCtrl.text),
                        kadaluarsa: kadaluarsa,
                      );

                      Navigator.pop(context, obatBaru);
                    },
                    child: const Text(
                      'SIMPAN DATA OBAT',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
