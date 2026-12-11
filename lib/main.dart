import 'package:boston_flavio_app/constants/app_colors.dart';
import 'package:boston_flavio_app/constants/app_typography.dart';
import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/features/auth/presentation/auth_provider.dart';
import 'package:boston_flavio_app/features/auth/presentation/login_screen.dart';
import 'package:boston_flavio_app/features/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart' show initializeDateFormatting;
import 'package:shared_preferences/shared_preferences.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('id_ID', "");
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.listenManual(authProvider, (previous, next) {
        final navigator = navigatorKey.currentState;
        if (kDebugMode) {
          print('navigator $navigator');
          print('next.value ${next.value}');
        }

        if (next.value != null) {
          navigator?.pushReplacement(
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        } else {
          navigator?.pushReplacement(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        }
      }, fireImmediately: true);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Flutter Demo',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(backgroundColor: Colors.white),
        primaryColor: AppColors.primary,
        inputDecorationTheme: InputDecorationTheme(
          //
        ),
      ),
      home: Scaffold(
        body: Center(
          child: auth.maybeWhen(
            loading: () => SizedBox.square(
              dimension: 10,
              child: CircularProgressIndicator(),
            ),
            error: (error, stackTrace) => Text(
              "Something went wrong. $error",
              style: AppTypography.caption1Regular,
            ),
            orElse: () => Text("here"),
          ),
        ),
      ),
    );
  }
}
