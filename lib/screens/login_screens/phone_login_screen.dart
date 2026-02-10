import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/services.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../controllers/auth_controller.dart';
import '../login_screens/login_signup_screen.dart';
import 'otp_verification_screen.dart';
import '../../l10n/app_localizations.dart';

class PhoneLoginScreen extends StatefulWidget {
  const PhoneLoginScreen({super.key});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  String _countryCode = "+94";
  bool _isLoading = false;

  final Map<String, int> countryPhoneLengths = {
    "+94": 9,
    "+91": 10,
    "+1": 10,
    "+44": 10,
  };

  static const String _termsText = """
Welcome to Loyalty Plus.

By accessing or using our loyalty application, you agree to the following Terms of Service.
""";

  static const String _privacyText = """
Your privacy is important to us. This Privacy Policy explains how Loyalty Plus collects, uses, and protects your information.
""";

  bool validatePhone(String countryCode, String phone) {
    if (!RegExp(r'^[0-9]+$').hasMatch(phone)) return false;
    if (phone.startsWith("0")) return false;

    int? expectedLength = countryPhoneLengths[countryCode];
    if (expectedLength != null && phone.length != expectedLength) return false;

    return true;
  }

  Future<void> _validateAndProceed() async {
    final t = AppLocalizations.of(context);
    String phone = _phoneController.text.trim();

    if (!validatePhone(_countryCode, phone)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.t("phone_invalid")),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    final authController = AuthController();
    final result = await authController.sendOtp(_countryCode, phone);

    setState(() => _isLoading = false);

    if (result["success"]) {
      final challengeId = result["data"]["data"]["challengeId"];

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpVerificationScreen(
            phoneNumber: phone,
            challengeId: challengeId,
            countryCode: _countryCode,
          ),
        ),
      );
    }
  }

  void _showBottomSheet(BuildContext context, String title, String content) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text(content),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final maxLength = countryPhoneLengths[_countryCode] ?? 12;
    final bool keyboardOpen =
        MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.center,
            colors: [
            Common.isThemeApplied ? AppColors.redPrimary : Color(0xFFB388FF),
              Color(0xFFF7F4F7),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16, top: 10),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const LoginSignupScreen(),
                        ),
                      );
                    },
                    child: Text(
                      t.t("back"),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 24),
                  decoration: const BoxDecoration(
                    color: Color(0xFFF7F4F7),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Image.asset(
                                'assets/logo.png',
                                width: 200,
                                height: 200,
                              ),

                              const SizedBox(height: 25),

                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  t.t("phone_title"),
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 12),

                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    CountryCodePicker(
                                      initialSelection: 'LK',
                                      favorite: ['+94', 'LK', '+91', 'IN'],
                                      onChanged: (country) {
                                        setState(() {
                                          _countryCode =
                                              country.dialCode ?? "+94";
                                        });
                                      },
                                    ),
                                    Expanded(
                                      child: TextField(
                                        controller: _phoneController,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(
                                              maxLength),
                                        ],
                                        decoration: InputDecoration(
                                          hintText: t.t("phone_hint"),
                                          border: InputBorder.none,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 35),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: _isLoading
                                      ? null
                                      : _validateAndProceed,
                                  style: ElevatedButton.styleFrom(
                                    
                                    backgroundColor:
                                        Common.isThemeApplied ? AppColors.redPrimary : const Color(0xFF7A4DFF),
                                    disabledBackgroundColor:
                                        Common.isThemeApplied ? AppColors.redPrimary : const Color(0xFF7A4DFF),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 15),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(14),
                                    ),
                                    elevation: 0,
                                  ),
                                  child: _isLoading
                                      ? const CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        )
                                      : Text(
                                          t.t("next"),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                  children: [
                                    TextSpan(text: t.t("terms_continue")),
                                    WidgetSpan(
                                      child: GestureDetector(
                                        onTap: () => _showBottomSheet(
                                            context,
                                            t.t("terms_title"),
                                            t.t("terms_text")),
                                        child: Text(
                                          t.t("terms_title"),
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: t.t("and")),
                                    WidgetSpan(
                                      child: GestureDetector(
                                        onTap: () => _showBottomSheet(
                                            context,
                                            t.t("privacy_title"),
                                            t.t("privacy_text")),
                                        child: Text(
                                          t.t("privacy_title"),
                                          style: const TextStyle(
                                            color: Colors.blue,
                                            decoration:
                                                TextDecoration.underline,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (!keyboardOpen)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: RichText(
                            text: TextSpan(
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.black45,
                              ),
                              children: [
                                TextSpan(text: t.t("powered_by") + " "),
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () async {
                                      final url = Uri.parse(
                                          "https://www.24x7retail.online");
                                      if (await canLaunchUrl(url)) {
                                        await launchUrl(url,
                                            mode: LaunchMode
                                                .externalApplication);
                                      }
                                    },
                                    child: const Text(
                                      "24x7 Retail Software Solutions",
                                      style: TextStyle(
                                        color: Colors.blue,
                                        decoration: TextDecoration.underline,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
