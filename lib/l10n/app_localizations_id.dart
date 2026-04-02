// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'ION Network';

  @override
  String get welcomeMessage => 'Selamat datang di ION Network';

  @override
  String get errorGeneral => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get errorNetwork => 'Error jaringan. Periksa koneksi internet Anda.';

  @override
  String get errorUnauthorized => 'Sesi habis. Silakan login kembali.';

  @override
  String get buttonRetry => 'Coba Lagi';

  @override
  String get buttonOk => 'OK';

  @override
  String get buttonCancel => 'Batal';
}
