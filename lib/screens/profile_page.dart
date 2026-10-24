import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
        children: [
          const Text('Profil', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('Informasi aplikasi dan ruang untuk mengenal dirimu.', style: TextStyle(color: Colors.blueGrey)),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
            child: const Column(children: [
              CircleAvatar(radius: 38, backgroundColor: Color(0xFFE5EBFF), child: Icon(Icons.person, size: 42, color: Color(0xFF4169E1))),
              SizedBox(height: 12),
              Text('Mahasiswa Baru', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19)),
              SizedBox(height: 4),
              Text('Calon penjelajah dunia kampus', style: TextStyle(color: Colors.blueGrey)),
            ]),
          ),
          const SizedBox(height: 18),
          const _InfoTile(icon: Icons.info_outline, title: 'Tentang RuangKampus', subtitle: 'Panduan ringkas untuk membantu adaptasi mahasiswa baru.'),
          const SizedBox(height: 10),
          const _InfoTile(icon: Icons.storage_outlined, title: 'Sumber data', subtitle: 'Data dummy lokal dari file JSON; siap dikembangkan ke REST API.'),
          const SizedBox(height: 10),
          const _InfoTile(icon: Icons.code, title: 'Versi aplikasi', subtitle: '1.0.0 • Proyek latihan Flutter/Dart'),
          const SizedBox(height: 22),
          const Center(child: Text('Belajar pelan-pelan, berkembang bersama.', style: TextStyle(color: Colors.blueGrey, fontStyle: FontStyle.italic))),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const _InfoTile({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: CircleAvatar(backgroundColor: const Color(0xFFEAF0FF), child: Icon(icon, color: const Color(0xFF4169E1))),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(subtitle)),
    ),
  );
}
