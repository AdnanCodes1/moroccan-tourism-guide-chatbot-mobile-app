import 'package:flutter/foundation.dart';

abstract final class AppConfig {
  static const _providedBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  static String get baseUrl {
    if (_providedBaseUrl.isNotEmpty) {
      return _providedBaseUrl.replaceFirst(RegExp(r'/+$'), '');
    }
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'http://10.0.2.2:8080',
      _ => 'http://localhost:8080',
    };
  }

  static const apiPrefix = '/api/v1';
}
