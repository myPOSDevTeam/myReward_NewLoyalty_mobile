import 'package:loyaltyapp/screens/offers_screen.dart';
import 'package:loyaltyapp/screens/profile_screens/store_locations.dart';
import 'package:loyaltyapp/screens/profile_screens/transaction_page.dart';
import 'package:flutter/material.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';
import '../screens/rewards_screen.dart';
import '../l10n/app_localizations.dart';

class HomeQuickActions extends StatelessWidget {
  const HomeQuickActions({super.key});

  Widget _buildActionItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 237, 220, 255),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 28,
              color: Common.isThemeApplied ? AppColors.redPrimary : const Color(0xFF7A4DFF),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildActionItem(
          icon: Icons.card_giftcard,
          label: t.t("home_offers"),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const OffersScreen()),
          ),
        ),
        _buildActionItem(
          icon: Icons.flag_circle,
          label: t.t("home_missions"),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RewardsScreen()),
          ),
        ),
        _buildActionItem(
          icon: Icons.store_mall_directory,
          label: t.t("home_stores"),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StoreLocationsPage()),
          ),
        ),
        _buildActionItem(
          icon: Icons.receipt_long,
          label: t.t("home_transactions"),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TransactionPage()),
          ),
        ),
      ],
    );
  }
}
