import 'package:loyaltyapp/models/offers_models.dart';
import 'package:flutter/material.dart';
import 'package:loyaltyapp/controllers/offers_controller.dart';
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
  final OffersController _offersController = OffersController();
  late Future<offers> _offersFuture;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _offersFuture = _offersController.fetchOffers();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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
              Tab(text: "Redeem Points"),
              Tab(text: "Earn Points"),
            ],
          ),

          // 🔹 Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildVoucherList(),
                _buildMissionList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Voucher Grid
  Widget _buildVoucherList() {
    return FutureBuilder<offers>(
      future: _offersFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (snapshot.hasData && snapshot.data!.data != null) {
          final offers = snapshot.data!.data!;
          if (offers.isEmpty) {
            return const Center(child: Text("No offers available"));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: GridView.builder(
              itemCount: offers.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final offer = offers[index];

                return VoucherCard(
                  title: offer.promotionDescription ?? "No title",
                  subtitle: offer.promotionNarration ?? "",
                  memberType: offer.promotionCusDescription ?? "All members",
                  points: offer.promotionGroup ?? "",
                  gradientStart: const Color(0xFF7A4DFF),
                  gradientEnd: const Color(0xFFE64DFF),
                  isRedeemed: true,
                );
              },
            ),
          );
        } else {
          return const Center(child: Text("No data found"));
        }
      },
    );
  }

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
        children: const [
          MissionCard(
            title: "Social Media Engagement",
            description: "",
            reward: "Get +500 points",
            backgroundColor: Color(0xFFF5B7B1),
          ),
          MissionCard(
            title: "Daily Streak Bonus",
            description: "",
            reward: "Get +500 points",
            backgroundColor: Color(0xFFAED6F1),
          ),
          MissionCard(
            title: "Interactive Challenges",
            description: "",
            reward: "Get +500 points",
            backgroundColor: Color(0xFFA9DFBF),
          ),
          MissionCard(
            title: "Social Media Challenges",
            description: "",
            reward: "Get +500 points",
            backgroundColor: Color(0xFFFAD7A0),
          ),
          MissionCard(
            title: "Weekly Mystery Missions",
            description: "",
            reward: "Get +700 points",
            backgroundColor: Color(0xFFD2B4DE),
          ),
          MissionCard(
            title: "User-generated Content Rewards",
            description: "",
            reward: "Get +400 points",
            backgroundColor: Color(0xFFAED6F1),
          ),
        ],
      ),
    );
  }
}
