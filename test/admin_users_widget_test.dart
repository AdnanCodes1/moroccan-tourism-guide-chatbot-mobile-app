import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/network/page_response.dart';
import 'package:mo_tourism_chatbot/features/admin/data/admin_remote_data_source.dart';
import 'package:mo_tourism_chatbot/features/admin/data/admin_repository.dart';
import 'package:mo_tourism_chatbot/features/admin/domain/admin_models.dart';
import 'package:mo_tourism_chatbot/features/admin/presentation/admin_users_screen.dart';

import 'admin_test_support.dart';

class _UsersRemote extends AdminRemoteDataSource {
  _UsersRemote() : super(Dio());

  String? lastQuery;

  @override
  Future<PageResponse<AdminUser>> users({
    String? query,
    String? role,
    bool? enabled,
    required int page,
    int size = 20,
  }) async {
    lastQuery = query;
    return PageResponse(
      content: [
        _user('admin-id', 'admin', ['ROLE_ADMIN']),
        _user('traveler-id', 'traveler', ['ROLE_USER']),
      ],
      page: page,
      size: size,
      totalElements: 2,
      totalPages: 1,
      first: true,
      last: true,
    );
  }
}

AdminUser _user(String id, String username, List<String> roles) => AdminUser(
  id: id,
  username: username,
  email: '$username@example.com',
  enabled: true,
  roles: roles,
  createdAt: DateTime.utc(2024),
  lastLoginAt: null,
  conversationCount: 2,
  messageCount: 5,
);

void main() {
  testWidgets('users list applies search and blocks self-disable', (
    tester,
  ) async {
    final remote = _UsersRemote();
    await tester.pumpWidget(
      adminTestApp(
        repository: AdminRepository(remote),
        home: const AdminUsersScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('admin'), findsOneWidget);
    expect(find.text('traveler'), findsOneWidget);
    final disableButtons = find.widgetWithText(
      OutlinedButton,
      'Disable account',
    );
    expect(
      tester.widget<OutlinedButton>(disableButtons.first).onPressed,
      isNull,
    );
    expect(
      tester.widget<OutlinedButton>(disableButtons.last).onPressed,
      isNotNull,
    );

    await tester.enterText(find.byType(TextField).first, 'traveler');
    await tester.tap(find.text('Apply filters'));
    await tester.pumpAndSettle();
    expect(remote.lastQuery, 'traveler');
  });
}
