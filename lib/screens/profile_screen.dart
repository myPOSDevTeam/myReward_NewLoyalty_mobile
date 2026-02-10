import 'package:loyaltyapp/controllers/daily_checkin_controller.dart';
import 'package:loyaltyapp/controllers/daily_checkin_current_controller.dart';
import 'package:loyaltyapp/controllers/save_daily_streaks_controller.dart';
import 'package:loyaltyapp/models/daily_checkin_models.dart';
import 'package:loyaltyapp/services/secure_storage_service.dart';
import 'package:flutter/material.dart';
import '../widgets/base_screen.dart';
import '../widgets/daily_checkin_card.dart';
import '../l10n/app_localizations.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentDay = 0;
  int totalPoints = 0;
  List<DailyCheckInData> dailyPoints = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    // _loadProfileData();
  }

  // Future<void> _loadProfileData() async {
  //   final dayController = DailyCheckInController();
  //   final streakController = DailyStreakController();

  //   final dayRes = await dayController.getDailyCheckInPoints();
  //   final streakRes = await streakController.getDailyStreak();

  //   if (!mounted) return;

  //   if (dayRes?.data != null) {
  //     setState(() {
  //       dailyPoints = dayRes!.data!;
  //     });
  //   }

  //   if (streakRes?.data != null) {
  //     setState(() {
  //       currentDay = streakController.getStreakCount(streakRes!.data!);
  //       totalPoints = streakController.getTotalPoints(streakRes!.data!);
  //     });
  //   }
  // }

  Future<void> _loadProfileData() async {
    final dayController = DailyCheckInController();
    final streakController = DailyStreakController();

    final dayRes = await dayController.getDailyCheckInPoints();
    final streakRes = await streakController.getDailyStreak();

    if (!mounted) return;

    if (dayRes?.data != null) {
      setState(() {
        dailyPoints = dayRes!.data!;
      });
    }

    if (streakRes?.data != null) {
      final data = streakRes!.data!;
      final attempts = int.tryParse(data.totalAttempt) ?? 0;

      setState(() {
        totalPoints = streakController.getTotalPoints(data);
        currentDay =
            streakController.getUnlockedDayIndex(data.lastDate, attempts);
      });
    }
  }

  // Future<void> _handleDayTap(int dayIndex) async {
  //   final t = AppLocalizations.of(context);

  //   if (dayIndex != currentDay || isLoading) return;

  //   setState(() {
  //     isLoading = true;
  //   });

  //   final points = dayIndex < dailyPoints.length
  //       ? dailyPoints[dayIndex].dayDisplayPoint.toString()
  //       : "0";

  //   final saveController = SaveDailyStreakController();
  //   final result = await saveController.saveDailyStreak(points);

  //   if (!mounted) return;

  //   if (result?.success == true) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(t.t("points_redeemed")),
  //         backgroundColor: Colors.green,
  //       ),
  //     );

  //     await _loadProfileData();
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(result?.message ?? t.t("redeem_failed")),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }

  //   setState(() {
  //     isLoading = false;
  //   });
  // }

  //last change

//     Future<void> _handleDayTap(int dayIndex) async {
//   if (isLoading) return;

//   // ❌ Already claimed today
//   if (currentDay == -1) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("You have already claimed today."),
//         backgroundColor: Colors.red,
//       ),
//     );
//     return;
//   }

//   // ❌ Clicking wrong day (including previous day)
//   if (dayIndex != currentDay) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("You can only claim today's unlocked reward."),
//         backgroundColor: Colors.red,
//       ),
//     );
//     return;
//   }

//   setState(() => isLoading = true);

//   final points = dailyPoints[dayIndex].dayDisplayPoint.toString();
//   final result =
//       await SaveDailyStreakController().saveDailyStreak(points);

//   if (!mounted) return;

//   if (result?.success == true) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text("Points redeemed successfully!"),
//         backgroundColor: Colors.green,
//       ),
//     );

//     await _loadProfileData(); // 🔄 refresh unlock state
//   }

//   setState(() => isLoading = false);
// }

  Future<void> _handleDayTap(int dayIndex) async {
    if (isLoading) return;

    // ❌ Not today's unlocked day
    if (dayIndex != currentDay) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("You can only claim today's reward."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    final points = dailyPoints[dayIndex].dayDisplayPoint.toString();
    final result = await SaveDailyStreakController().saveDailyStreak(points);

    if (!mounted) return;

    if (result?.success == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Points redeemed successfully!"),
          backgroundColor: Colors.green,
        ),
      );

      await _loadProfileData(); // 🔄 backend decides next unlocked day
    }

    setState(() => isLoading = false);
  }

  Widget _buildMenuItem(
      BuildContext context, String titleKey, String routeName) {
    final t = AppLocalizations.of(context);

    return ListTile(
      title: Text(t.t(titleKey), style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () => Navigator.pushNamed(context, routeName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return BaseScreen(
      currentIndex: 3,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: DailyCheckInCard(
            //     currentDay: currentDay,
            //     totalPoints: totalPoints,
            //     dailyPoints: dailyPoints,
            //     onDayTap: _handleDayTap,
            //     isLoading: isLoading,
            //   ),
            // ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Text(
                t.t("general"),
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            _buildMenuItem(context, "account_info", "/account"),
            _buildMenuItem(context, "my_qr", "/my_qr"),
            _buildMenuItem(context, "transactions", "/transactions"),
            _buildMenuItem(context, "store_locations", "/stores"),
            _buildMenuItem(context, "settings", "/settings"),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
              child: GestureDetector(
                onTap: () async {
                  await SecureStorageService.deleteToken();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(t.t("logout_success")),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                child: Text(
                  t.t("logout"),
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
