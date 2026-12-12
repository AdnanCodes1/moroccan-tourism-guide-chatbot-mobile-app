import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/data/auth_remote_data_source.dart';
import '../network/api_client.dart';
import '../storage/token_storage.dart';

part 'app_dependencies.g.dart';

class AppDependencies {
  AppDependencies._({required this.cookieJar, required this.tokenStorage});

  final PersistCookieJar cookieJar;
  final TokenStorage tokenStorage;
  Future<void> Function()? onSessionExpired;

  late final AuthRemoteDataSource authRemoteDataSource = AuthRemoteDataSource(
    dio,
    tokenStorage,
  );

  late final Dio dio = createDioClient(
    cookieJar: cookieJar,
    tokenStorage: tokenStorage,
    refreshAccessToken: () => authRemoteDataSource.refreshAccessToken(),
    onRefreshFailure: () async {
      await tokenStorage.clear();
      await cookieJar.deleteAll();
      await onSessionExpired?.call();
    },
  );

  static Future<AppDependencies> create() async {
    const secureStorage = FlutterSecureStorage();
    final tokenStorage = TokenStorage(FlutterSecureValueStore(secureStorage));
    final appDirectory = await getApplicationDocumentsDirectory();
    final cookieJar = PersistCookieJar(
      storage: FileStorage('${appDirectory.path}/http_cookies'),
    );
    return AppDependencies._(cookieJar: cookieJar, tokenStorage: tokenStorage);
  }
}

@Riverpod(keepAlive: true)
AppDependencies appDependencies(Ref ref) =>
    throw UnimplementedError('AppDependencies must be overridden at startup.');
