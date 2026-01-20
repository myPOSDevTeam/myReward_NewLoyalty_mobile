// import 'package:loyaltyapp/screens/home_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:pin_code_fields/pin_code_fields.dart';
// import 'package:flutter/services.dart';
// import 'package:loyaltyapp/controllers/signup_otp_controller.dart';
// import 'package:loyaltyapp/models/signup_otp_model.dart';

// class SignupOtpVerificationScreen extends StatefulWidget {
//   final String mobileNumber;
//   final String countryCode;
//   final String challengeId;
//   final String firstName;
//   final String lastName;
//   final String email;
//   final String dob;
//   final String nic;

//   const SignupOtpVerificationScreen({
//     super.key,
//     required this.mobileNumber,
//     required this.countryCode,
//     required this.challengeId,
//     required this.firstName,
//     required this.lastName,
//     required this.email,
//     required this.dob,
//     required this.nic,
//   });

//   @override
//   State<SignupOtpVerificationScreen> createState() =>
//       _SignupOtpVerificationScreenState();
// }

// class _SignupOtpVerificationScreenState extends State<SignupOtpVerificationScreen> {
//   final TextEditingController _otpController = TextEditingController();
//   bool _isVerifying = false;

//   String otpCode = "";

//   Future<void> _verifyOtp() async {
//     if (otpCode.length != 6) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Please enter a valid 6-digit OTP.")),
//       );
//       return;
//     }

//     setState(() => _isVerifying = true);

//     try {
//       final controller = SignupOtpController();
//       final request = SignupOtpVerificationRequest(
//         challengeId: widget.challengeId,
//         enteredOtp: otpCode.trim(),
//         mobileNumber: widget.mobileNumber,
//         countryCode: widget.countryCode,
//         firstName: widget.firstName,
//         lastName: widget.lastName,
//         email: widget.email,
//         dob: widget.dob,
//         nic: widget.nic,
//       );

//       final response = await controller.verifySignupOtp(request);

//       if (response.success) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(response.message ?? "Signup verification successful")),
//         );

//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const HomePage()),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text(response.message ?? "Invalid OTP")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     } finally {
//       setState(() => _isVerifying = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF1EFEC),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF1EFEC),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.symmetric(horizontal: 24.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // LOGO
//                 Image.asset(
//                   'assets/logo.png',
//                   width: 200,
//                   height: 200,
//                 ),
//                 const SizedBox(height: 40),

//                 // OTP BOXES UI
//                 PinCodeTextField(
//                   controller: _otpController,
//                   appContext: context,
//                   length: 6,
//                   onChanged: (value) {
//                     setState(() => otpCode = value);
//                   },
//                   pinTheme: PinTheme(
//                     shape: PinCodeFieldShape.box,
//                     borderRadius: BorderRadius.circular(12),
//                     fieldHeight: 50,
//                     fieldWidth: 45,
//                     activeFillColor: Colors.white,
//                     selectedFillColor: Colors.white,
//                     inactiveFillColor: Colors.white,
//                     activeColor: Colors.grey,
//                     selectedColor: const Color(0xFF7A4DFF),
//                     inactiveColor: Colors.grey.shade400,
//                   ),
//                   cursorColor: Colors.black,
//                   keyboardType: TextInputType.number,
//                   inputFormatters: [
//                     FilteringTextInputFormatter.digitsOnly,
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 Text(
//                   "Enter the 6-digit code sent to ${widget.countryCode} ${widget.mobileNumber}",
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(fontSize: 14, color: Colors.black87),
//                 ),

//                 const SizedBox(height: 30),

//                 // VERIFY BUTTON
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF7A4DFF),
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     onPressed: _isVerifying ? null : _verifyOtp,
//                     child: _isVerifying
//                         ? const SizedBox(
//                             width: 22,
//                             height: 22,
//                             child: CircularProgressIndicator(
//                               color: Colors.white,
//                               strokeWidth: 2,
//                             ),
//                           )
//                         : const Text(
//                             "Verify",
//                             style: TextStyle(fontSize: 16, color: Colors.white),
//                           ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:loyaltyapp/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/services.dart';
import 'package:loyaltyapp/controllers/signup_otp_controller.dart';
import 'package:loyaltyapp/models/signup_otp_model.dart';
import '../../l10n/app_localizations.dart';

class SignupOtpVerificationScreen extends StatefulWidget {
  final String mobileNumber;
  final String countryCode;
  final String challengeId;
  final String firstName;
  final String lastName;
  final String email;
  final String dob;
  final String nic;

  const SignupOtpVerificationScreen({
    super.key,
    required this.mobileNumber,
    required this.countryCode,
    required this.challengeId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.dob,
    required this.nic,
  });

  @override
  State<SignupOtpVerificationScreen> createState() =>
      _SignupOtpVerificationScreenState();
}

class _SignupOtpVerificationScreenState
    extends State<SignupOtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  bool _isVerifying = false;
  String otpCode = "";

  Future<void> _verifyOtp() async {
    final t = AppLocalizations.of(context);

    if (otpCode.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.t("signup_otp_invalid"))),
      );
      return;
    }

    setState(() => _isVerifying = true);

    try {
      final controller = SignupOtpController();
      final request = SignupOtpVerificationRequest(
        challengeId: widget.challengeId,
        enteredOtp: otpCode.trim(),
        mobileNumber: widget.mobileNumber,
        countryCode: widget.countryCode,
        firstName: widget.firstName,
        lastName: widget.lastName,
        email: widget.email,
        dob: widget.dob,
        nic: widget.nic,
      );

      final response = await controller.verifySignupOtp(request);

      if (response.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(response.message ?? t.t("signup_otp_success"))),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(response.message ?? t.t("signup_otp_invalid_msg"))),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => _isVerifying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final maskedNumber = "${widget.countryCode} ${widget.mobileNumber}";

    return Scaffold(
      backgroundColor: const Color(0xFFF1EFEC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF1EFEC),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/logo.png',
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 40),
                PinCodeTextField(
                  controller: _otpController,
                  appContext: context,
                  length: 6,
                  onChanged: (value) {
                    setState(() => otpCode = value);
                  },
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(12),
                    fieldHeight: 50,
                    fieldWidth: 45,
                    activeFillColor: Colors.white,
                    selectedFillColor: Colors.white,
                    inactiveFillColor: Colors.white,
                    activeColor: Colors.grey,
                    selectedColor: const Color(0xFF7A4DFF),
                    inactiveColor: Colors.grey.shade400,
                  ),
                  cursorColor: Colors.black,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  t.t("signup_otp_title").replaceAll("{number}", maskedNumber),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7A4DFF),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _isVerifying ? null : _verifyOtp,
                    child: _isVerifying
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            t.t("signup_otp_verify"),
                            style: const TextStyle(
                                fontSize: 16, color: Colors.white),
                          ),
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
