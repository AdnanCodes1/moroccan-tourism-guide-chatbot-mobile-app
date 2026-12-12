import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/config/app_dependencies.dart';
import '../../../core/network/failures.dart';
import '../data/auth_repository.dart';
import '../domain/user.dart';

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);

class SessionState {
  const SessionState({this.isLoading = true, this.user, this.failure});

  final bool isLoading;
  final User? user;
  final AppFailure? failure;
  bool get isAuthenticated => user != null;
  bool get isAdmin => user?.roles.contains('ROLE_ADMIN') ?? false;
}

class SessionController extends Notifier<SessionState> {
  late AuthRepository _repository;

  @override
  SessionState build() {
    final dependencies = ref.watch(appDependenciesProvider);
    _repository = AuthRepository(dependencies.authRemoteDataSource);
    dependencies.onSessionExpired = _handleExpiredSession;
    return const SessionState();
  }

  Future<void> restore() async {
    state = const SessionState(isLoading: true);
    final dependencies = ref.read(appDependenciesProvider);
    try {
      final token = await dependencies.tokenStorage.load();
      if (token == null || token.isEmpty) {
        state = const SessionState(isLoading: false);
        return;
      }
      final user = await _repository.currentUser();
      state = SessionState(isLoading: false, user: user);
    } on Object catch (error) {
      final failure = FailureMapper.from(error);
      if (failure.kind == FailureKind.unauthorized) {
        await dependencies.tokenStorage.clear();
        await dependencies.cookieJar.deleteAll();
        state = const SessionState(isLoading: false);
        return;
      }
      state = SessionState(isLoading: false, failure: failure);
    }
  }

  Future<void> login(String usernameOrEmail, String password) async {
    state = const SessionState(isLoading: true);
    try {
      final response = await _repository.login(usernameOrEmail, password);
      state = SessionState(isLoading: false, user: response.user);
    } on Object catch (error) {
      state = SessionState(
        isLoading: false,
        failure: FailureMapper.from(error),
      );
    }
  }

  Future<void> register(String username, String email, String password) async {
    state = const SessionState(isLoading: true);
    try {
      final response = await _repository.register(username, email, password);
      state = SessionState(isLoading: false, user: response.user);
    } on Object catch (error) {
      state = SessionState(
        isLoading: false,
        failure: FailureMapper.from(error),
      );
    }
  }

  Future<void> logout() async {
    final dependencies = ref.read(appDependenciesProvider);
    Object? requestError;
    Object? cleanupError;
    try {
      await _repository.logout();
    } on Object catch (caught) {
      requestError = caught;
    } finally {
      try {
        await dependencies.tokenStorage.clear();
      } on Object catch (caught) {
        cleanupError = caught;
      }
      try {
        await dependencies.cookieJar.deleteAll();
      } on Object catch (caught) {
        cleanupError ??= caught;
      }
      state = const SessionState(isLoading: false);
    }
    if (requestError != null) {
      Error.throwWithStackTrace(requestError, StackTrace.current);
    }
    if (cleanupError != null) {
      Error.throwWithStackTrace(cleanupError, StackTrace.current);
    }
  }

  Future<void> _handleExpiredSession() async {
    state = const SessionState(isLoading: false);
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) =>
      AuthRepository(ref.watch(appDependenciesProvider).authRemoteDataSource),
);
