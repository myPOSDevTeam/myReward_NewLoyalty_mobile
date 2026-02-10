import 'package:loyaltyapp/controllers/daily_checkin_controller.dart';
import 'package:loyaltyapp/controllers/daily_checkin_current_controller.dart';
import 'package:loyaltyapp/controllers/save_daily_streaks_controller.dart';
import 'package:loyaltyapp/models/daily_checkin_models.dart';
import 'package:loyaltyapp/models/offers_models.dart';
import 'package:flutter/material.dart';
import 'package:loyaltyapp/controllers/offers_controller.dart';
import 'package:loyaltyapp/widgets/daily_checkin_card.dart';
import '../widgets/base_screen.dart';
import '../widgets/voucher_card.dart';
import '../widgets/mission_card.dart';

const kPurple = Color(0xFF7A4DFF);

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  // final OffersController _offersController = OffersController();
  // late Future<offers> _offersFuture;

  int currentDay = 0;
  int totalPoints = 0;
  List<DailyCheckInData> dailyPoints = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // _offersFuture = _offersController.fetchOffers();
    _loadProfileData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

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

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      currentIndex: 2, // Rewards tab
      body: Column(
        children: [
          // Tab Bar
          TabBar(
            controller: _tabController,
            indicatorColor: kPurple,
            labelColor: kPurple,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: "Earn Points"),
              Tab(text: "Redeem Points"),
            ],
          ),

          // 🔹 Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMissionList(),
                // _buildVoucherList(),
                _buildDailySteakPoints(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailySteakPoints() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: DailyCheckInCard(
        currentDay: currentDay,
        totalPoints: totalPoints,
        dailyPoints: dailyPoints,
        onDayTap: _handleDayTap,
        isLoading: isLoading,
      ),
    );
  }

  // // Voucher Grid
  // Widget _buildVoucherList() {
  //   return FutureBuilder<offers>(
  //     future: _offersFuture,
  //     builder: (context, snapshot) {
  //       if (snapshot.connectionState == ConnectionState.waiting) {
  //         return const Center(child: CircularProgressIndicator());
  //       } else if (snapshot.hasError) {
  //         return Center(child: Text("Error: ${snapshot.error}"));
  //       } else if (snapshot.hasData && snapshot.data!.data != null) {
  //         final offers = snapshot.data!.data!;
  //         if (offers.isEmpty) {
  //           return const Center(child: Text("No offers available"));
  //         }

  //         return Padding(
  //           padding: const EdgeInsets.all(16.0),
  //           child: GridView.builder(
  //             itemCount: offers.length,
  //             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //               crossAxisCount: 2,
  //               crossAxisSpacing: 12,
  //               mainAxisSpacing: 12,
  //               childAspectRatio: 0.75,
  //             ),
  //             itemBuilder: (context, index) {
  //               final offer = offers[index];

  //               return VoucherCard(
  //                 title: offer.promotionDescription ?? "No title",
  //                 subtitle: offer.promotionNarration ?? "",
  //                 memberType: offer.promotionCusDescription ?? "All members",
  //                 points: offer.promotionGroup ?? "",
  //                 gradientStart: const Color(0xFF7A4DFF),
  //                 gradientEnd: const Color(0xFFE64DFF),
  //                 isRedeemed: true,
  //               );
  //             },
  //           ),
  //         );
  //       } else {
  //         return const Center(child: Text("No data found"));
  //       }
  //     },
  //   );
  // }

  // Mission Grid
  Widget _buildMissionList() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.count(
        shrinkWrap: true,
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
        children: [
          // MissionCard(
          //   title: "Social Media Engagement",
          //   description: "",
          //   reward: "Get +500 points",
          //   backgroundColor: Color(0xFFF5B7B1),
          // ),
          MissionCard(
              title: "Daily Streak Bonus",
              description: "",
              reward: "Get +500 points",
              backgroundColor: Color(0xFFAED6F1),
              onViewMission: () {
                _tabController.animateTo(1);
              })
          // MissionCard(
          //   title: "Interactive Challenges",
          //   description: "",
          //   reward: "Get +500 points",
          //   backgroundColor: Color(0xFFA9DFBF),
          // ),
          // MissionCard(
          //   title: "Social Media Challenges",
          //   description: "",
          //   reward: "Get +500 points",
          //   backgroundColor: Color(0xFFFAD7A0),
          // ),
          // MissionCard(
          //   title: "Weekly Mystery Missions",
          //   description: "",
          //   reward: "Get +700 points",
          //   backgroundColor: Color(0xFFD2B4DE),
          // ),
          // MissionCard(
          //   title: "User-generated Content Rewards",
          //   description: "",
          //   reward: "Get +400 points",
          //   backgroundColor: Color(0xFFAED6F1),
          // ),
        ],
      ),
    );
  }
}
