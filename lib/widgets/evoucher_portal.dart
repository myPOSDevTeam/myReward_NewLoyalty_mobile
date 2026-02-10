import 'package:flutter/material.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';

class EVoucherPortalCard extends StatelessWidget {
  const EVoucherPortalCard({super.key});

  Future<void> _openEVoucherPortal() async {
    final Uri url = Uri.parse('https://evoucher.24x7retail.store/');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        double maxW = constraints.maxWidth;
        double scale = (maxW / 400).clamp(0.7, 1.0);

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            vertical: 16 * scale,
            horizontal: 16 * scale,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16 * scale),
            image: const DecorationImage(
              image: AssetImage("assets/evoucher_bg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 8 * scale),

              Text(
                t.t("access_your"),
                style: TextStyle(
                  fontSize: 16 * scale,
                  color: Colors.brown.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 4 * scale),

              Text(
                t.t("evoucher_portal"),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26 * scale,
                  height: 1.1,
                  letterSpacing: 1,
                  color: Colors.brown.shade800,
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 18 * scale),

              SizedBox(
                width: 130 * scale,
                height: 42 * scale,
                child: ElevatedButton(
                  onPressed: _openEVoucherPortal,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Common.isThemeApplied ? AppColors.redPrimary :   const Color(0xFF6A0DAD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10 * scale),
                    ),
                  ),
                  child: Text(
                    t.t("open"),
                    style: TextStyle(
                      fontSize: 16 * scale,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10 * scale),
            ],
          ),
        );
      },
    );
  }
}
