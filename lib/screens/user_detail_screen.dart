import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.deepPurple,
                child: Text(
                  user.initial,
                  style: const TextStyle(
                    fontSize: 32,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              user.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              '@${user.username}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            // Informasi Kontak
            _buildSectionCard(
              title: 'Informasi Kontak',
              icon: Icons.contact_mail,
              children: [
                _buildInfoRow('Email', user.email),
                _buildInfoRow('Telepon', user.phone),
                _buildInfoRow('Website', user.website),
              ],
            ),
            const SizedBox(height: 12),

            // Informasi Alamat & Geo (Latihan 4c)
            _buildSectionCard(
              title: 'Alamat & Koordinat Geo',
              icon: Icons.location_on,
              children: [
                _buildInfoRow('Jalan', user.address.street),
                _buildInfoRow('Suite/Apt', user.address.suite),
                _buildInfoRow('Kota', user.address.city),
                _buildInfoRow('Kode Pos', user.address.zipcode),
                const Divider(),
                _buildInfoRow('Latitude (Geo)', user.address.geo.lat),
                _buildInfoRow('Longitude (Geo)', user.address.geo.lng),
              ],
            ),
            const SizedBox(height: 12),

            // Informasi Perusahaan (Latihan 4c)
            _buildSectionCard(
              title: 'Perusahaan',
              icon: Icons.business,
              children: [
                _buildInfoRow('Nama Perusahaan', user.company.name),
                _buildInfoRow('Slogan', user.company.catchPhrase),
                _buildInfoRow('Bidang (BS)', user.company.bs),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}