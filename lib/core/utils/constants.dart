import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Environment constants
class Environment {
  const Environment._();
  static const String development = 'development';
  static const String staging = 'staging';
  static const String production = 'production';
  static const String test = 'test';
}

/// Ukuran desain untuk ScreenUtil (iPhone 14 Pro baseline)
class ScreenUtilSize {
  const ScreenUtilSize._();
  static const double width = 390;
  static const double height = 844;
}

/// Global scaffold messenger key untuk menampilkan snackbar dari luar context
final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

/// Format tanggal/waktu yang umum digunakan
class DateTimeFormat {
  static DateFormat get dayString => DateFormat.EEEE();
  static DateFormat get monthAbbrWithDate => DateFormat.MMMMd();
  static DateFormat get hourMinutes => DateFormat.Hm();
  static DateFormat get dateOnly => DateFormat('dd MMM yyyy');
  static DateFormat get dateTime => DateFormat('dd MMM yyyy, HH:mm');
}

/// Tipe pesan untuk notifikasi / snackbar
enum MessageType {
  info,
  warning,
  success,
  danger,
}
