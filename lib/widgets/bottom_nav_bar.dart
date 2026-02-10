import 'package:loyaltyapp/screens/profile_screens/myqr_page.dart';
import 'package:flutter/material.dart';
import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';
import '../../l10n/app_localizations.dart';

const kPurple = Color(0xFF7A4DFF);

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  void _openMyQRPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const MyQRPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 6,
      child: SizedBox(
        height: 65,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home, t.t("home"), 0),
            _buildNavItem(Icons.shopping_bag, t.t("arrivals"), 1),
            const SizedBox(width: 40),
            _buildNavItem(Icons.card_giftcard, t.t("rewards"), 2),
            _buildNavItem(Icons.person, t.t("n_profile"), 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color:
                isActive ? Common.isThemeApplied ? AppColors.redPrimary : const Color(0xFF7A4DFF) : Colors.grey,
          ),
          Text(
            label,
            style: TextStyle(
              color: isActive ? kPurple : Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
