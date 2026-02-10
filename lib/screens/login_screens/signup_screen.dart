import 'package:loyaltyapp/controllers/signup_controller.dart';
import 'package:loyaltyapp/models/signup_model.dart';
import 'package:loyaltyapp/screens/login_screens/login_signup_screen.dart';
import 'package:loyaltyapp/screens/login_screens/signup_otp_verification.dart';
import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/services.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nicController = TextEditingController();

  bool _isLoading = false;

  String _selectedCountryCode = "+94";
  final Map<String, int> _countryPhoneLengths = {
    "+94": 9,
    "+91": 10,
    "+1": 10,
    "+44": 10,
  };

  static const String _termsText = """
Welcome to Loyalty Plus.

By accessing or using our loyalty application, you agree to the following Terms of Service:

1. You must provide accurate information when registering an account.
2. You are responsible for maintaining the confidentiality of your account.
3. Points, rewards, or benefits offered in the app may change at any time without prior notice.
4. Misuse of the app, including fraudulent activities, may result in suspension or termination of your account.
5. We reserve the right to modify or update these terms at any time.
6. Continued usage of the app after updates means you agree to the revised terms.
""";

  static const String _privacyText = """
Your privacy is important to us. This Privacy Policy explains how Loyalty Plus collects, uses, and protects your information.

1. We collect your phone number only for authentication and profile creation.
2. We may store basic profile details such as your name, email, and loyalty points.
3. We do NOT sell, rent, or share your personal information with third-party advertisers.
4. Your data is securely stored and used only to improve your loyalty experience.
5. You can request account deletion or data removal at any time through our support team.
6. We may update this policy periodically, and changes will be reflected in the app.
""";

  void _showTerms(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Terms of Service",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text(
                  _termsText,
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showPrivacy(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Privacy Policy",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 15),
                Text(
                  _privacyText,
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final maxLength = _countryPhoneLengths[_selectedCountryCode] ?? 12;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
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
              // BACK BUTTON
              Padding(
                padding: const EdgeInsets.only(left: 16, top: 10),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginSignupScreen(),
                      ),
                    );
                  },
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "< Back",
                      style: TextStyle(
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
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFF7F4F7),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 28),
                    child: Column(
                      children: [
                        // Logo
                        Image.asset(
                          'assets/logo.png',
                          width: 200,
                          height: 200,
                          fit: BoxFit.contain,
                        ),

                        const SizedBox(height: 25),

                        // First Name
                        _buildTextField(
                          controller: _firstNameController,
                          label: "First Name",
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 16),

                        // Last Name
                        _buildTextField(
                          controller: _lastNameController,
                          label: "Last Name",
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 16),

                        // DOB
                        _buildTextField(
                          controller: _dobController,
                          label: "Date of Birth",
                          icon: Icons.calendar_today_outlined,
                          readOnly: true,
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime(2000),
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now(),
                            );
                            if (pickedDate != null) {
                              setState(() {
                                _dobController.text =
                                    "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 16),

                        // Phone Number (original style)
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: CountryCodePicker(
                                initialSelection: 'LK',
                                favorite: ['+94', 'LK', '+91', 'IN'],
                                onChanged: (country) {
                                  setState(() {
                                    _selectedCountryCode =
                                        country.dialCode ?? "+94";
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: _phoneController,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(maxLength),
                                ],
                                decoration: InputDecoration(
                                  labelText: "Phone Number",
                                  filled: true,
                                  fillColor: Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 14),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Email
                        _buildTextField(
                          controller: _emailController,
                          label: "Email",
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),

                        // NIC
                        _buildTextField(
                          controller: _nicController,
                          label: "NIC",
                          icon: Icons.badge_outlined,
                        ),
                        const SizedBox(height: 30),

                        // Sign Up Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              
                              backgroundColor: Common.isThemeApplied ? AppColors.redPrimary : const Color(0xFF7A4DFF),
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            onPressed: _isLoading ? null : _handleSignup,
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  )
                                : const Text(
                                    "Sign Up",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 16),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Clickable Terms & Privacy
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: const TextStyle(
                                fontSize: 12, color: Colors.black54),
                            children: [
                              const TextSpan(
                                  text: "By continuing, you agree to our "),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => _showTerms(context),
                                  child: const Text(
                                    "Terms of Service",
                                    style: TextStyle(
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                              const TextSpan(text: " and "),
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () => _showPrivacy(context),
                                  child: const Text(
                                    "Privacy Policy",
                                    style: TextStyle(
                                      color: Colors.blue,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Footer
                        const Text(
                          "Powered by 24x7 Retail Software Solutions",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, color: Colors.black45),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
    VoidCallback? onTap,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey[700]),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Future<void> _handleSignup() async {
    if (_firstNameController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all required fields.")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final signupController = SignupController();
      final request = SignupRequest(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        mobileNumber: _phoneController.text.trim(),
        countryCode: _selectedCountryCode,
        email: _emailController.text.trim(),
        dob: _dobController.text.trim(),
        nic: _nicController.text.trim(),
      );

      final response = await signupController.signup(request);

      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message ?? "Signup successful")),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SignupOtpVerificationScreen(
              mobileNumber: request.mobileNumber,
              countryCode: request.countryCode,
              challengeId: response.challengeId ?? '',
              firstName: request.firstName,
              lastName: request.lastName,
              email: request.email,
              dob: request.dob,
              nic: request.nic,
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.message ?? "Signup failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }
}
