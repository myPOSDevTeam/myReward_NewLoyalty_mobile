// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';

// import 'firebase_options.dart';

// // Screens
// import 'screens/home_screen.dart';
// import 'screens/arrivals_screen.dart';
// import 'screens/rewards_screen.dart';
// import 'screens/profile_screen.dart';
// import 'screens/login_screens/splash_screen.dart';
// import 'screens/login_screens/login_signup_screen.dart';
// import 'screens/notifications_screen.dart';

// // Profile subpages
// import 'screens/profile_screens/account_page.dart';
// import 'screens/profile_screens/transaction_page.dart';
// import 'screens/profile_screens/store_locations.dart';
// import 'screens/profile_screens/settings_page.dart';
// import 'screens/profile_screens/myqr_page.dart';

// // 🔹 Localization
// import 'l10n/app_localizations.dart';

// // Background message handler
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print('Background message received: ${message.messageId}');
// }

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();

//   FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//   await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
//     alert: true,
//     badge: true,
//     sound: true,
//   );

//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       // 🔹 Localization setup (ADDED)
//       locale: const Locale('en'), // default language
//       supportedLocales: const [
//         Locale('en'), // English
//         Locale('si'), // Sinhala
//         Locale('ta'), // Tamil
//       ],
//       localizationsDelegates: const [
//         AppLocalizations.delegate,
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],

//       // 🔹 Existing config (UNCHANGED)
//       initialRoute: '/splash',
//       routes: {
//         '/splash': (context) => SplashScreen(),
//         '/login': (context) => const LoginSignupScreen(),
//         '/home': (context) => const HomePage(),
//         '/arrivals': (context) => const ArrivalsPage(),
//         '/rewards': (context) => const RewardsScreen(),
//         '/profile': (context) => const ProfilePage(),
//         '/notifications': (context) => const NotificationsPage(),

//         // Profile subpages
//         '/account': (context) => const AccountPage(),
//         '/transactions': (context) => const TransactionPage(),
//         '/stores': (context) => const StoreLocationsPage(),
//         '/settings': (context) => const SettingsPage(),
//         '/my_qr': (context) => const MyQRPage(),
//       },
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';

// import 'firebase_options.dart';

// // Screens
// import 'screens/home_screen.dart';
// import 'screens/arrivals_screen.dart';
// import 'screens/rewards_screen.dart';
// import 'screens/profile_screen.dart';
// import 'screens/login_screens/splash_screen.dart';
// import 'screens/login_screens/login_signup_screen.dart';
// import 'screens/notifications_screen.dart';

// // Profile subpages
// import 'screens/profile_screens/account_page.dart';
// import 'screens/profile_screens/transaction_page.dart';
// import 'screens/profile_screens/store_locations.dart';
// import 'screens/profile_screens/settings_page.dart';
// import 'screens/profile_screens/myqr_page.dart';

// // Localization
// import 'l10n/app_localizations.dart';

// // Background message handler
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
// }

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   FirebaseMessaging.onBackgroundMessage(
//     _firebaseMessagingBackgroundHandler,
//   );

//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   static _MyAppState of(BuildContext context) =>
//       context.findAncestorStateOfType<_MyAppState>()!;

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   Locale _locale = const Locale('en');

//   void changeLanguage(Locale locale) {
//     setState(() {
//       _locale = locale;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       locale: _locale,

//       supportedLocales: const [
//         Locale('en'),
//         Locale('si'),
//         Locale('ta'),
//       ],

//       localizationsDelegates: const [
//         AppLocalizations.delegate,
//         GlobalMaterialLocalizations.delegate,
//         GlobalWidgetsLocalizations.delegate,
//         GlobalCupertinoLocalizations.delegate,
//       ],

//       initialRoute: '/splash',
//       routes: {
//         '/splash': (context) => SplashScreen(),
//         '/login': (context) => const LoginSignupScreen(),
//         '/home': (context) => const HomePage(),
//         '/arrivals': (context) => const ArrivalsPage(),
//         '/rewards': (context) => const RewardsScreen(),
//         '/profile': (context) => const ProfilePage(),
//         '/notifications': (context) => const NotificationsPage(),
//         '/account': (context) => const AccountPage(),
//         '/transactions': (context) => const TransactionPage(),
//         '/stores': (context) => const StoreLocationsPage(),
//         '/settings': (context) => const SettingsPage(),
//         '/my_qr': (context) => const MyQRPage(),
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:loyaltyapp/app_theme.dart';
import 'package:loyaltyapp/theme_manjari/appTheme.dart';
import 'firebase_options.dart';

// Screens
import 'screens/home_screen.dart';
import 'screens/arrivals_screen.dart';
import 'screens/rewards_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screens/splash_screen.dart';
import 'screens/login_screens/login_signup_screen.dart';
import 'screens/notifications_screen.dart';

// Profile subpages
import 'screens/profile_screens/account_page.dart';
import 'screens/profile_screens/transaction_page.dart';
import 'screens/profile_screens/store_locations.dart';
import 'screens/profile_screens/settings_page.dart';
import 'screens/profile_screens/myqr_page.dart';

// Localization
import 'l10n/app_localizations.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // DO NOT initialize Firebase here
  debugPrint('Background message received: ${message.messageId}');
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔥 THIS IS THE REAL FIX
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } on FirebaseException catch (e) {
    if (e.code != 'duplicate-app') {
      rethrow;
    }
    // ✅ Ignore duplicate-app safely
  }

  FirebaseMessaging.onBackgroundMessage(
    _firebaseMessagingBackgroundHandler,
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale _locale = const Locale('en');

  void changeLanguage(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme2.lightTheme,
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('si'),
        Locale('ta'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => SplashScreen(),
        '/login': (context) => const LoginSignupScreen(),
        '/home': (context) => const HomePage(),
        '/arrivals': (context) => const ArrivalsPage(),
        '/rewards': (context) => const RewardsScreen(),
        '/profile': (context) => const ProfilePage(),
        '/notifications': (context) => const NotificationsPage(),
        '/account': (context) => const AccountPage(),
        '/transactions': (context) => const TransactionPage(),
        '/stores': (context) => const StoreLocationsPage(),
        '/settings': (context) => const SettingsPage(),
        '/my_qr': (context) => const MyQRPage(),
      },
    );
  }
}
