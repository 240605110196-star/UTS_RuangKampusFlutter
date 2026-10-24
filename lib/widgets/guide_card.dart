import 'package:flutter/material.dart';
import '../models/guide.dart';

Color parseHexColor(String hex) {
  final value = hex.replaceFirst('#', '');
  return Color(int.parse('FF$value', radix: 16));
}

IconData iconForGuide(String name) {
  switch (name) {
    case 'school': return Icons.school_outlined;
    case 'groups': return Icons.groups_outlined;
    case 'menu_book': return Icons.menu_book_outlined;
    case 'handshake': return Icons.handshake_outlined;
    default: return Icons.lightbulb_outline;
  }
}

class GuideCard extends StatelessWidget {
  final Guide guide;
  final VoidCallback onTap;
  const GuideCard({super.key, required this.guide, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final color = parseHexColor(guide.color);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 54, height: 54,
                decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(16)),
                child: Icon(iconForGuide(guide.icon), color: color, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(guide.category, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 5),
                  Text(guide.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(height: 5),
                  Text(guide.description, maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.blueGrey.shade600, fontSize: 12, height: 1.35)),
                ]),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Colors.blueGrey),
            ],
          ),
        ),
      ),
    );
  }
}
