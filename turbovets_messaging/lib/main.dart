import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'models/message.dart';
import 'screens/messages_screen.dart';
import 'screens/dashboard_screen.dart';
import 'services/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(MessageSenderAdapter());
  Hive.registerAdapter(MessageAdapter());
  await Hive.openBox<Message>('messages');

  // İzinleri başlangıçta iste
  await _requestPermissions();

  runApp(MyApp(key: MyApp.appKey));
}

Future<void> _requestPermissions() async {
  // Kamera ve galeri izinlerini iste
  await [Permission.camera, Permission.photos].request();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static final GlobalKey<MyAppState> appKey = GlobalKey<MyAppState>();

  static void setThemeMode(BuildContext context, ThemeMode mode) {
    appKey.currentState?.setThemeMode(mode);
  }

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeService.getThemeMode();

  void setThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
    ThemeService.setThemeMode(mode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TurboVets Messaging',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Modern indigo
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBarTheme: const AppBarTheme(elevation: 0, centerTitle: false),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Modern indigo
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        appBarTheme: const AppBarTheme(elevation: 0, centerTitle: false),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      initialRoute: '/messages',
      routes: {
        '/messages': (_) => const MessagesScreen(),
        '/dashboard': (_) => const DashboardScreen(),
      },
    );
  }
}
