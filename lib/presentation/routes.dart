import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/presentation/screens/albums_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/create_post_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/error_lab_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/home_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/post_detail_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/posts_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/settings_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/todos_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/user_detail_screen.dart';
import 'package:optx_datadog_demo/presentation/screens/users_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String HOME = '/';
  static const String POSTS = '/posts';
  static const String POST_DETAIL = '/post-detail';
  static const String USERS = '/users';
  static const String USER_DETAIL = '/user-detail';
  static const String TODOS = '/todos';
  static const String CREATE_POST = '/create-post';
  static const String ALBUMS = '/albums';
  static const String SETTINGS = '/settings';
  static const String ERROR_LAB = '/error-lab';

  /// Route names are set on [RouteSettings] so DatadogNavigationObserver
  /// reports them as RUM views, same as the OPTX app.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final Object? args = settings.arguments;
    final Widget page = switch (settings.name) {
      POSTS => const PostsScreen(),
      POST_DETAIL => PostDetailScreen(postId: args as int? ?? 1),
      USERS => const UsersScreen(),
      USER_DETAIL => UserDetailScreen(userId: args as int? ?? 1),
      TODOS => const TodosScreen(),
      CREATE_POST => const CreatePostScreen(),
      ALBUMS => const AlbumsScreen(),
      SETTINGS => const SettingsScreen(),
      ERROR_LAB => const ErrorLabScreen(),
      _ => const HomeScreen(),
    };
    return MaterialPageRoute<dynamic>(settings: settings, builder: (_) => page);
  }
}
