import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/guide.dart';

/// Sumber data saat ini menggunakan JSON lokal.
/// Saat backend tersedia, metode ini dapat diganti dengan http.get() ke API
/// tanpa perlu mengubah struktur model Guide dan widget pemakainya.
class GuideService {
  Future<List<Guide>> fetchGuides() async {
    final raw = await rootBundle.loadString('assets/data/guides.json');
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((item) => Guide.fromJson(item as Map<String, dynamic>)).toList();
  }
}
