import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Apoteker'),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/apoteker.jpg'),
            ),
            const SizedBox(height: 16),
            const Text('Apt. Alfiyatur Rohmaniah, S.Farm', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('Apoteker Penanggung Jawab', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            _buildInfoCard(icon: Icons.badge, title: 'SIPA', value: '23670087'),
            _buildInfoCard(icon: Icons.email, title: 'Email', value: 'apoteksehatsentosa@gmail.com'),
            _buildInfoCard(icon: Icons.phone, title: 'No. Telepon', value: '0821-3937-8952'),
            _buildInfoCard(icon: Icons.location_on, title: 'Alamat Praktik', value: 'Apotek Sehat Sentosa, Semarang, Jl. Mawar No. 10'),
            _buildInfoCard(icon: Icons.work, title: 'Pengalaman', value: '5 Tahun di Bidang Farmasi Klinik'),
            _buildInfoCard(icon: Icons.school, title: 'Pendidikan', value: 'S1 Farmasi – Universitas Gadjah Mada'),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required IconData icon, required String title, required String value}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: const Color.fromARGB(255, 241, 42, 135)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}
