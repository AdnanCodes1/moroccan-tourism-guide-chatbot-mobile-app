import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin/presentation/admin_home_screen.dart';
import '../../features/admin/presentation/admin_analytics_screen.dart';
import '../../features/admin/presentation/admin_conversations_screen.dart';
import '../../features/admin/presentation/admin_documents_screen.dart';
import '../../features/admin/presentation/admin_feedback_screen.dart';
import '../../features/admin/presentation/admin_ingestion_screen.dart';
import '../../features/admin/presentation/admin_settings_screen.dart';
import '../../features/admin/presentation/admin_users_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/auth/presentation/session_controller.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/chat/presentation/chat_home_screen.dart';
import '../../features/conversations/presentation/conversation_history_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = _RouterRefreshNotifier();
  ref.listen<SessionState>(
    sessionControllerProvider,
    (previous, next) => refreshNotifier.refresh(),
  );
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refreshNotifier,
    redirect: (context, routeState) => routeRedirect(
      ref.read(sessionControllerProvider),
      routeState.matchedLocation,
    ),
    routes: [
      GoRoute(path: '/admin', redirect: (context, state) => '/admin/dashboard'),
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/chat',
        builder: (context, state) => const ChatHomeScreen(),
      ),
      GoRoute(
        path: '/chat/:conversationId',
        builder: (context, state) => ChatHomeScreen(
          conversationId: state.pathParameters['conversationId'],
        ),
      ),
      GoRoute(
        path: '/conversations',
        builder: (context, state) => const ConversationHistoryScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const AdminHomeScreen(),
      ),
      GoRoute(
        path: '/admin/users',
        builder: (context, state) => const AdminUsersScreen(),
      ),
      GoRoute(
        path: '/admin/users/:userId',
        builder: (context, state) =>
            AdminUserDetailsScreen(userId: state.pathParameters['userId']!),
      ),
      GoRoute(
        path: '/admin/conversations',
        builder: (context, state) => const AdminConversationsScreen(),
      ),
      GoRoute(
        path: '/admin/conversations/:conversationId/messages',
        builder: (context, state) => AdminConversationMessagesScreen(
          conversationId: state.pathParameters['conversationId']!,
        ),
      ),
      GoRoute(
        path: '/admin/feedback',
        builder: (context, state) => const AdminFeedbackScreen(),
      ),
      GoRoute(
        path: '/admin/analytics',
        builder: (context, state) => const AdminAnalyticsScreen(),
      ),
      GoRoute(
        path: '/admin/settings',
        builder: (context, state) => const AdminSettingsScreen(),
      ),
      GoRoute(
        path: '/admin/documents',
        builder: (context, state) => const AdminDocumentsScreen(),
      ),
      GoRoute(
        path: '/admin/ingestion',
        builder: (context, state) => const AdminIngestionScreen(),
      ),
    ],
  );
});

String? routeRedirect(SessionState session, String location) {
  final isAuthRoute = location == '/login' || location == '/register';
  final isAdminRoute = location.startsWith('/admin');

  if (session.isLoading) {
    return location == '/splash' ? null : '/splash';
  }
  if (session.failure != null && !session.isAuthenticated) {
    return location == '/splash' || isAuthRoute ? null : '/splash';
  }
  if (!session.isAuthenticated) {
    return isAuthRoute ? null : '/login';
  }
  if (isAuthRoute || location == '/splash') return '/chat';
  if (isAdminRoute && !session.isAdmin) return '/chat';
  return null;
}

class _RouterRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}
