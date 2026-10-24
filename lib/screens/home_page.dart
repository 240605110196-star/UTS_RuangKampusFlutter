import 'package:flutter/material.dart';
import '../models/guide.dart';
import '../services/guide_service.dart';
import '../widgets/guide_card.dart';
import 'guide_detail_page.dart';
import 'guide_list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _service = GuideService();
  late Future<List<Guide>> _guidesFuture;

  @override
  void initState() {
    super.initState();
    _guidesFuture = _service.fetchGuides();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: FutureBuilder<List<Guide>>(
        future: _guidesFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('Data panduan gagal dimuat.'));
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          final guides = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            children: [
              Row(children: [
                Container(width: 44, height: 44, decoration: BoxDecoration(color: const Color(0xFFE5EBFF), borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.auto_stories, color: Color(0xFF4169E1))),
                const SizedBox(width: 12),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('RuangKampus', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
                  Text('Teman awal perjalanan kuliahmu', style: TextStyle(color: Colors.blueGrey, fontSize: 12)),
                ])),
                const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.notifications_none, color: Color(0xFF17233D))),
              ]),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF4169E1), Color(0xFF6C83E8)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('HALO, MAHASISWA BARU! 👋', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                  const SizedBox(height: 12),
                  const Text('Mulai langkah\npertamamu di kampus.', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w800, height: 1.15)),
                  const SizedBox(height: 10),
                  const Text('Panduan ringkas supaya kamu lebih siap menjalani semester pertama.', style: TextStyle(color: Colors.white, height: 1.4)),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => GuideListPage(standalone: true))),
                    style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF3455C5)),
                    icon: const Icon(Icons.arrow_forward, size: 18), label: const Text('Lihat panduan'),
                  ),
                ]),
              ),
              const SizedBox(height: 25),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Bekal untuk semester pertama', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
                Text('${guides.length} panduan', style: const TextStyle(color: Colors.blueGrey, fontSize: 12)),
              ]),
              const SizedBox(height: 12),
              ...guides.take(2).map((guide) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GuideCard(guide: guide, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GuideDetailPage(guide: guide)))),
              )),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: const Color(0xFFEAF5F1), borderRadius: BorderRadius.circular(18)),
                child: const Row(children: [
                  Icon(Icons.tips_and_updates_outlined, color: Color(0xFF258A76), size: 28),
                  SizedBox(width: 12),
                  Expanded(child: Text('Tips kecil: tidak harus langsung menguasai semuanya. Mulai dari satu hal setiap hari.', style: TextStyle(color: Color(0xFF245C50), height: 1.4))),
                ]),
              ),
            ],
          );
        },
      ),
    );
  }
}
