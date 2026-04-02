// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ION Network';

  @override
  String get welcomeMessage => 'Welcome to ION Network';

  @override
  String get errorGeneral => 'Something went wrong. Please try again.';

  @override
  String get errorNetwork => 'Network error. Please check your connection.';

  @override
  String get errorUnauthorized => 'Session expired. Please login again.';

  @override
  String get buttonRetry => 'Retry';

  @override
  String get buttonOk => 'OK';

  @override
  String get buttonCancel => 'Cancel';
}
