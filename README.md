# Laravel API Login Flutter

Project Flutter untuk login menggunakan API Laravel token authentication, menyimpan token sebagai Bearer Token, lalu membuka dashboard web hosted melalui URL SSO.

## Alur aplikasi

1. User mengisi email dan password di aplikasi Flutter.
2. Flutter mengirim `POST /api/login` ke Laravel/API dosen.
3. Laravel mengembalikan `token`, data `user`, dan opsional `dashboard_token` / `sso_token`.
4. Flutter menyimpan token dengan `FlutterSecureStorage`.
5. Flutter membuka dashboard web dosen:
   `https://domain-dosen.com/sso-login?token=TOKEN_DARI_FLUTTER`

Jika API dosen hanya mengirim satu token, aplikasi memakai token login itu sebagai token SSO. Jika API dosen memberi token khusus dashboard seperti `dashboard_token`, `sso_token`, atau `web_token`, aplikasi akan memakai token khusus tersebut.

## Struktur utama

- `lib/main.dart`
- `lib/config/api_config.dart`
- `lib/services/auth_service.dart`
- `lib/services/token_storage.dart`
- `lib/screens/splash_screen.dart`
- `lib/screens/login_screen.dart`
- `lib/screens/dashboard_screen.dart`
- `lib/widgets/space_background.dart`
- `lib/widgets/planet_widget.dart`
- `lib/widgets/rocket_animation.dart`

## Cara menjalankan

1. Pastikan Flutter SDK sudah siap.
2. Jika folder platform belum ada, jalankan:
   ```bash
   flutter create .
   ```
3. Ambil package:
   ```bash
   flutter pub get
   ```
4. Ubah URL API di `lib/config/api_config.dart`.
5. Jalankan:
   ```bash
   flutter run
   ```

## Asset opsional

Jika dosen memberi asset animasi/gambar, letakkan di:

- `assets/animations/rocket.json`
- `assets/images/planet.png`
- `assets/images/stars.png`

Kode saat ini sudah memakai animasi custom Flutter, jadi tetap bisa jalan tanpa asset tersebut.
