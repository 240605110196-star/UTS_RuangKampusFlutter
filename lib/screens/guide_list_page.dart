import 'package:flutter/material.dart';

import '../models/guide.dart';
import '../services/guide_service.dart';
import '../widgets/guide_card.dart';
import 'guide_detail_page.dart';

class GuideListPage extends StatefulWidget {
  final bool standalone;

  const GuideListPage({super.key, this.standalone = false});

  @override
  State<GuideListPage> createState() => _GuideListPageState();
}

class _GuideListPageState extends State<GuideListPage> {
  final GuideService _service = GuideService();
  late Future<List<Guide>> _guidesFuture;
  String _query = '';
  String _category = 'Semua';

  @override
  void initState() {
    super.initState();
    _guidesFuture = _service.fetchGuides();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<Guide>>(
          future: _guidesFuture,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(
                child: Text('Data panduan gagal dimuat.'),
              );
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final all = snapshot.data!;
            final categories = <String>[
              'Semua',
              ...{...all.map((guide) => guide.category)},
            ];
            final filtered = all.where((guide) {
              final query = _query.toLowerCase();
              final matchQuery =
                  guide.title.toLowerCase().contains(query) ||
                  guide.description.toLowerCase().contains(query);
              return matchQuery &&
                  (_category == 'Semua' || guide.category == _category);
            }).toList();

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              children: [
                if (widget.standalone)
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      const Text(
                        'Semua Panduan',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  )
                else
                  const Text(
                    'Jelajahi',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                const SizedBox(height: 6),
                const Text(
                  'Cari bekal praktis untuk kehidupan kampus.',
                  style: TextStyle(color: Colors.blueGrey),
                ),
                const SizedBox(height: 18),
                TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Cari panduan...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 38,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      return ChoiceChip(
                        label: Text(category),
                        selected: _category == category,
                        onSelected: (_) => setState(() => _category = category),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  '${filtered.length} panduan ditemukan',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 12),
                if (filtered.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Belum ada panduan yang cocok. Coba kata kunci lain.',
                    ),
                  ),
                ...filtered.map(
                  (guide) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GuideCard(
                      guide: guide,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => GuideDetailPage(guide: guide),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
