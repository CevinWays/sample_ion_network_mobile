import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';

/// Type-safe access ke environment variables dari `.env` file.
///
/// Variabel dimuat saat bootstrap via `dotenv.load()`.
/// Class ini hanya menyediakan getter yang aman dan terdokumentasi
/// agar tidak ada "magic string" tersebar di codebase.
///
/// Tambahkan getter baru di sini setiap kali menambahkan key di `.env`.
@lazySingleton
class AppConfig {
  String get baseUrl => dotenv.get('BASE_URL');

  String get appName => dotenv.get('APP_NAME', fallback: 'ION Network');

  bool get enableLogging => dotenv.getBool('ENABLE_LOGGING', fallback: false);
}
