# RuangKampus — Panduan Mahasiswa Baru

Aplikasi Flutter sederhana untuk membantu mahasiswa baru memahami hal-hal dasar di semester pertama. Tema dan struktur dibuat sebagai proyek latihan dengan data dummy lokal yang mudah diganti ketika API kampus tersedia.

## Fitur
- **Beranda**: pengantar dan rekomendasi panduan.
- **Panduan**: daftar panduan, pencarian teks, dan filter kategori.
- **Detail panduan**: penjelasan dan langkah praktis berdasarkan item yang dipilih.
- **Profil**: informasi singkat aplikasi dan sumber data.
- Navigasi bawah menggunakan `NavigationBar`, serta navigasi detail dengan `Navigator.push`.

## Struktur utama
```text
lib/
  main.dart
  models/guide.dart
  services/guide_service.dart
  screens/
    home_page.dart
    guide_list_page.dart
    guide_detail_page.dart
    profile_page.dart
  widgets/guide_card.dart
assets/data/guides.json
```

## Persyaratan
- Flutter SDK terpasang dan masuk PATH (`flutter --version`).
- Android Studio/Android SDK atau perangkat Android dengan USB debugging; bisa juga emulator.
- Koneksi internet diperlukan saat pertama mengambil dependency.

## Cara menjalankan
Folder ini berisi kode sumber Flutter dan konfigurasi dependency. Dari direktori `ruang_kampus_flutter`:

```bash
flutter doctor
flutter pub get
flutter run
```

Jika folder platform (`android/`, `ios/`, dan lainnya) belum ada, buat scaffolding dengan Flutter CLI dari folder proyek:
```bash
flutter create .
flutter pub get
flutter run
```
Jika `flutter create .` menanyakan overwrite file, jangan menimpa `lib/main.dart`, `pubspec.yaml`, atau folder `assets`; bila ragu, jalankan `flutter create` di folder kosong lain lalu salin folder `lib`, `assets`, `README.md`, dan `pubspec.yaml` proyek ini ke folder baru.

**Apakah perlu `flutter pub get`?** Ya, jalankan sekali setelah membuka/mengunduh proyek atau setelah dependency berubah.  
**Apakah perlu `flutter upgrade`?** Tidak wajib. Jalankan `flutter --version` dan `flutter doctor` dahulu. Upgrade hanya bila versi SDK terlalu lama/tidak kompatibel, dan pertimbangkan dampaknya pada proyek lain.

## Catatan pengembangan API
Saat ini `GuideService.fetchGuides()` membaca `assets/data/guides.json` menggunakan `rootBundle`. Ketika endpoint API tersedia, ubah implementasi service menjadi permintaan HTTP (misalnya menggunakan package `http`), lalu konversi response ke model `Guide`. Struktur model dan tampilan tidak perlu berubah jika bentuk data API sesuai.

## Checklist spesifikasi UTS
- [x] Minimal tiga halaman: Beranda, Panduan, Profil, serta halaman Detail.
- [x] Navigasi Flutter: `NavigationBar`, `Navigator.push`, dan `Navigator.pop`.
- [x] Data dummy terstruktur dalam JSON dan model Dart.
- [x] Layout/widget: `Scaffold`, `SafeArea`, `Row`, `Column`, `Container`, `ListView`, `Card`, `FutureBuilder`, `TextField`, `ChoiceChip`.
- [x] Antarmuka bersih, konsisten, dan layout berbasis scroll untuk layar berbeda.
- [x] README panduan penggunaan dan dokumentasi struktur.
- [ ] Buat screenshot hasil aplikasi dan lampirkan dalam laporan.
- [ ] Isi identitas mahasiswa dan siapkan laporan PDF sesuai format soal.
- [ ] Push kode ke repositori GitHub dan sertakan tautan pada pengumpulan.

## Ide dokumentasi laporan
1. Halaman judul: judul aplikasi, logo fakultas, nama, NIM, kelas.
2. Pendahuluan: alasan memilih tema panduan mahasiswa baru.
3. UI Design: warna biru utama `#4169E1`, latar abu sangat muda, kartu putih, ikon Material, tipografi Material.
4. Implementasi: jelaskan routes, model `Guide`, `GuideService`, serta JSON lokal.
5. Hasil dan pembahasan: lampirkan screenshot Beranda, Panduan, Detail, dan Profil; bahas fungsi tiap halaman.
6. Kesimpulan: aplikasi memenuhi struktur navigasi dan data dummy, serta dapat dikembangkan menuju API.
