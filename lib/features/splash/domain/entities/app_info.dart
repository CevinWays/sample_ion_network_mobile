import 'package:equatable/equatable.dart';

/// Domain entity untuk informasi aplikasi / server
class AppInfo extends Equatable {
  const AppInfo({
    required this.id,
    required this.title,
  });

  final int id;
  final String title;

  @override
  List<Object?> get props => [id, title];
}
