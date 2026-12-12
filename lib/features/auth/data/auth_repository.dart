import '../domain/auth_response.dart';
import '../domain/user.dart';
import 'auth_remote_data_source.dart';

class AuthRepository {
  AuthRepository(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  Future<AuthResponse> login(String usernameOrEmail, String password) =>
      _remoteDataSource.login(
        usernameOrEmail: usernameOrEmail,
        password: password,
      );

  Future<AuthResponse> register(
    String username,
    String email,
    String password,
  ) => _remoteDataSource.register(
    username: username,
    email: email,
    password: password,
  );

  Future<User> currentUser() => _remoteDataSource.currentUser();
  Future<void> logout() => _remoteDataSource.logout();
}
