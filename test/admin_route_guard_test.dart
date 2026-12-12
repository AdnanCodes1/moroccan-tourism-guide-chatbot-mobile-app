import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/config/app_router.dart';
import 'package:mo_tourism_chatbot/features/auth/domain/user.dart';
import 'package:mo_tourism_chatbot/features/auth/presentation/session_controller.dart';

void main() {
  test('non-admin users are redirected from all admin routes', () {
    final session = SessionState(
      isLoading: false,
      user: User(
        id: 'user-id',
        username: 'traveler',
        email: 'traveler@example.com',
        roles: const ['ROLE_USER'],
        createdAt: DateTime.utc(2024),
      ),
    );

    expect(routeRedirect(session, '/admin/dashboard'), '/chat');
    expect(routeRedirect(session, '/admin/users/user-id'), '/chat');
    expect(routeRedirect(session, '/admin/ingestion'), '/chat');
  });

  test('admin users can access the admin routes', () {
    final session = SessionState(
      isLoading: false,
      user: User(
        id: 'admin-id',
        username: 'admin',
        email: 'admin@example.com',
        roles: const ['ROLE_ADMIN'],
        createdAt: DateTime.utc(2024),
      ),
    );

    expect(routeRedirect(session, '/admin/dashboard'), isNull);
  });
}
