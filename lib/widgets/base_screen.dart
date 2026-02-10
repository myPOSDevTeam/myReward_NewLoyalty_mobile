import 'package:loyaltyapp/services/common.dart';
import 'package:loyaltyapp/theme_manjari/appColors.dart';
import 'package:loyaltyapp/widgets/custom_app_bar.dart';
import 'package:loyaltyapp/screens/profile_screens/myqr_page.dart';
import 'package:flutter/material.dart';
import 'bottom_nav_bar.dart';

const kPurple = Color(0xFF7A4DFF);

class BaseScreen extends StatelessWidget {
  final Widget body;
  final int currentIndex;
  final Widget? floatingActionButton;

  const BaseScreen(
      {super.key,
      required this.body,
      required this.currentIndex,
      this.floatingActionButton});

  void _navigate(BuildContext context, int index) {
    if (index == currentIndex) return;

    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/home');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/arrivals');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/rewards');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  void _openMyQRPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MyQRPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Container(

             decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/background.png"), // 🔴 your image
          fit: BoxFit.cover,
        ),
      ),
        
        
        child: body),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (i) => _navigate(context, i),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor:Common.isThemeApplied ? AppColors.redPrimary : kPurple,
        shape: const CircleBorder(),
        onPressed: () => _openMyQRPage(context),
        child:  Icon(
          Icons.qr_code, color:
           Colors.white,
          ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
