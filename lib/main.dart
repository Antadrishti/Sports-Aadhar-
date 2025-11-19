import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/models/user.dart';
import 'core/services/auth_service.dart';
import 'core/services/local_db_service.dart';
import 'core/services/pose_detection_service.dart';
import 'core/services/sync_service.dart';
import 'features/auth/login_screen.dart';
import 'features/home/home_screen.dart';
import 'features/auth/register_screen.dart';
import 'features/tests/test_list_screen.dart';
import 'features/tests/record_test_screen.dart';
import 'features/tests/video_upload_screen.dart';
import 'features/leaderboard/leaderboard_screen.dart';
import 'features/profile/profile_screen.dart';
import 'ui/theme/app_theme.dart';
import 'ui/widgets/splash_screen.dart';

class AppState extends ChangeNotifier {
  User? user;
  bool initialized = false;

  final AuthService _authService;
  final SyncService _syncService;

  AppState(this._authService, this._syncService);

  Future<void> init() async {
    user = await _authService.getCurrentUser();
    initialized = true;

    if (user != null) {
      await _syncService.syncPendingResults(user!);
    }
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final loggedIn = await _authService.login(email, password);
    user = loggedIn;
    await _syncService.syncPendingResults(loggedIn);
    notifyListeners();
  }

  Future<void> register(String name, String email, String password) async {
    final registered = await _authService.register(name, email, password);
    user = registered;
    await _syncService.syncPendingResults(registered);
    notifyListeners();
  }

  Future<void> logout() async {
    await _authService.logout();
    user = null;
    notifyListeners();
  }

  Future<void> refreshProfile() async {
    final updated = await _authService.fetchProfileAndUpdate();
    user = updated;
    notifyListeners();
  }
}

void main() {
  final authService = AuthService();
  final localDb = LocalDbService();
  final syncService = SyncService(localDb);
  final poseDetectionService = PoseDetectionService();

  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => AppState(authService, syncService)..init(),
      ),
      Provider.value(value: localDb),
      Provider.value(value: syncService),
      Provider.value(value: poseDetectionService),
    ],
    child: const SAIApp(),
  ));
}

class SAIApp extends StatelessWidget {
  const SAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, state, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SAI Talent Platform',
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.system,
          // If a web URL provides an initial route (e.g., /register),
          // routes below will resolve it even before initialization completes.
          home: !state.initialized
              ? const SplashScreen()
              : state.user == null
                  ? const LoginScreen()
                  : const HomeScreen(),
          routes: {
            '/login': (_) => const LoginScreen(),
            '/register': (_) => const RegisterScreen(),
            '/home': (_) => const HomeScreen(),
            '/tests': (_) => const TestListScreen(),
            '/record-test': (_) => const RecordTestScreen(),
            '/upload-video': (_) => const VideoUploadScreen(),
            '/leaderboard': (_) => const LeaderboardScreen(),
            '/profile': (_) => const ProfileScreen(),
          },
        );
      },
    );
  }
}
