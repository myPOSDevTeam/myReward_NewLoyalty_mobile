import 'package:loyaltyapp/screens/login_screens/phone_login_screen.dart';
import 'package:flutter/material.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';
import 'signup_screen.dart';
import '../../l10n/app_localizations.dart';

class LoginSignupScreen extends StatelessWidget {
  const LoginSignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF1EFEC),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Image.asset(
                  'assets/logo.png',
                  width: 200,
                  height: 200,
                ),

                const SizedBox(height: 60),

                // Login Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Common.isThemeApplied ? AppColors.redPrimary : const Color(0xFF7A4DFF),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PhoneLoginScreen(),
                      ),
                    );
                  },
                  child: Text(
                    t.t("login"),
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),

                const SizedBox(height: 16),

                // Sign Up Button
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    // side: const BorderSide(color: Color(0xFF7A4DFF)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignupScreen(),
                      ),
                    );
                  },
                  child: Text(
                    t.t("sign_up"),
                    style: const TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
