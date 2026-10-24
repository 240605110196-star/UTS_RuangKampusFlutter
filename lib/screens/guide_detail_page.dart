import 'package:flutter/material.dart';
import '../models/guide.dart';
import '../widgets/guide_card.dart';

class GuideDetailPage extends StatelessWidget {
  final Guide guide;
  const GuideDetailPage({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    final color = parseHexColor(guide.color);
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Panduan'), leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(height: 150, decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(24)),
            child: Icon(iconForGuide(guide.icon), size: 72, color: color)),
          const SizedBox(height: 20),
          Text(guide.category.toUpperCase(), style: TextStyle(color: color, fontWeight: FontWeight.w800, letterSpacing: 1.2, fontSize: 12)),
          const SizedBox(height: 8),
          Text(guide.title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800, height: 1.15)),
          const SizedBox(height: 10),
          Row(children: [const Icon(Icons.schedule, size: 17, color: Colors.blueGrey), const SizedBox(width: 6), Text(guide.duration, style: const TextStyle(color: Colors.blueGrey))]),
          const SizedBox(height: 18),
          Text(guide.description, style: const TextStyle(fontSize: 15, height: 1.6)),
          const SizedBox(height: 24),
          const Text('Langkah yang bisa kamu lakukan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          ...List.generate(guide.steps.length, (index) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(width: 30, height: 30, alignment: Alignment.center,
                decoration: BoxDecoration(color: color.withOpacity(.13), borderRadius: BorderRadius.circular(10)),
                child: Text('${index + 1}', style: TextStyle(color: color, fontWeight: FontWeight.w800))),
              const SizedBox(width: 12),
              Expanded(child: Padding(padding: const EdgeInsets.only(top: 4), child: Text(guide.steps[index], style: const TextStyle(height: 1.4)))),
            ]),
          )),
          const SizedBox(height: 12),
          FilledButton.icon(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.check_circle_outline), label: const Text('Mengerti, kembali')),
        ],
      ),
    );
  }
}
