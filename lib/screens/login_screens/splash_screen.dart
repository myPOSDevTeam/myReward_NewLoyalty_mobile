import 'dart:async';
import 'package:loyaltyapp/services/api_service.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:loyaltyapp/screens/home_screen.dart';
import 'package:loyaltyapp/screens/login_screens/login_signup_screen.dart';
import '../../services/secure_storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    // Splash display
    await Future.delayed(const Duration(seconds: 3));

    final token = await SecureStorageService.getToken();
    Common.bearerToken = token ?? '';
    ApiService.bearerToken = token ?? '';

    if (token != null && token.isNotEmpty) {
      bool isExpired = JwtDecoder.isExpired(token);

      if (!isExpired) {
        // Token exists and still valid
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
        return;
      }
    }

    // Token missing or expired — go to login
    await SecureStorageService.deleteToken(); // clear any old/invalid token
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginSignupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1EFEC),
      body: Center(
        child: Image.asset(
          'assets/logo.png',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:loyaltyapp/screens/home_screen.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateToHome();
//   }

//   Future<void> _navigateToHome() async {
//     // Show splash for 3 seconds
//     await Future.delayed(const Duration(seconds: 3));

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const HomePage()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF1EFEC),
//       body: Center(
//         child: Image.asset(
//           'assets/logo.png',
//           width: 200,
//           height: 200,
//         ),
//       ),
//     );
//   }
// }

