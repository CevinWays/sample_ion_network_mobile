import 'package:ion_network_mobile/features/splash/domain/entities/app_info.dart';

/// DTO (Data Transfer Object) untuk response dari API
class AppInfoModel {
  const AppInfoModel({
    required this.id,
    required this.title,
  });

  factory AppInfoModel.fromJson(Map<String, dynamic> json) {
    return AppInfoModel(
      id: json['id'] as int,
      title: json['title'] as String,
    );
  }

  final int id;
  final String title;

  /// Konversi ke domain entity
  AppInfo toEntity() {
    return AppInfo(
      id: id,
      title: title,
    );
  }
}
