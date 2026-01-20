import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/services.dart';
import '../../controllers/otp_controller.dart';
import '../../l10n/app_localizations.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  final String challengeId;
  final String countryCode;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.challengeId,
    required this.countryCode,
  });

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final OtpController _otpController = OtpController();
  final TextEditingController _otpNumberController = TextEditingController();

  String otpCode = "";
  bool isLoading = false;
  bool isResending = false;

  String _maskPhoneNumber(String number) {
    if (number.length <= 3) return number;
    String lastDigits = number.substring(number.length - 3);
    return "XXXXXXX$lastDigits";
  }

  Future<void> _verifyOtp({required String otp}) async {
    final t = AppLocalizations.of(context);

    if (otp.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t.t("otp_invalid"))),
      );
      return;
    }

    setState(() => isLoading = true);

    final result = await _otpController.validateOtp(
      challengeId: widget.challengeId,
      enteredOtp: otp,
      mobileNumber: widget.phoneNumber,
      countryCode: widget.countryCode,
    );

    setState(() => isLoading = false);

    final bool verified = result["success"] == true;

    if (verified) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"] ?? t.t("otp_verified")),
          backgroundColor: Colors.green,
        ),
      );

      await _otpController.fetchUserInfo();
      Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"] ?? t.t("otp_failed")),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _resendOtp() async {
    final t = AppLocalizations.of(context);
    setState(() => isResending = true);

    final result = await _otpController.resendOtp(
      mobileNumber: widget.phoneNumber,
      countryCode: widget.countryCode,
    );

    setState(() => isResending = false);

    if (result["success"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"] ?? t.t("otp_resent")),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"] ?? t.t("otp_resend_failed")),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final maskedNumber = _maskPhoneNumber(widget.phoneNumber);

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
              children: [
                Image.asset('assets/logo.png', width: 200, height: 200),
                const SizedBox(height: 40),

                PinCodeTextField(
                  controller: _otpNumberController,
                  appContext: context,
                  length: 6,
                  onChanged: (value) => setState(() => otpCode = value),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),

                const SizedBox(height: 20),

                Text(
                  "${t.t("otp_enter_code")} $maskedNumber",
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : () => _verifyOtp(otp: otpCode),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(t.t("otp_verify")),
                  ),
                ),

                const SizedBox(height: 20),

                GestureDetector(
                  onTap: isResending ? null : _resendOtp,
                  child: Text(
                        isResending ? t.t("otp_resending") : t.t("otp_resend"),
                        style: const TextStyle(
                        decoration: TextDecoration.underline,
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
