// lib/common/app_router.dart
import 'package:go_router/go_router.dart';
import 'package:todo_app/screens/login_screen.dart';
import 'package:todo_app/screens/theme_setting_screen.dart';
import 'package:todo_app/screens/todo_list_screen.dart';
// TODO: 필요한 screen import 추가

class AppRouter {
  static final GoRouter router = GoRouter(
    // TODO: initialLocation 설정 (홈 화면 경로)
    initialLocation: '/',
    // TODO: routes 리스트 정의
    routes: [
      // 여기에 라우트 정의
      GoRoute(path: '/', builder: (context, state) => const TodoListScreen()),
      GoRoute(path: '/theme-settings', builder: (context, state) => const ThemeSettingScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    ],
  );
}


