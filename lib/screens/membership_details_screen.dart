import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:loyaltyapp/controllers/membership_controller.dart';
import 'package:loyaltyapp/models/membership_model.dart';
import 'package:loyaltyapp/models/rewards_category.dart';
import '../widgets/membership_tier_card.dart';
import '../l10n/app_localizations.dart';

// class MembershipDetailsScreen extends StatefulWidget {
//   // final int points;
//    final MembershipData membershipData;

//   const MembershipDetailsScreen({super.key, required this.membershipData});

//   @override
//   State<MembershipDetailsScreen> createState() =>
//       _MembershipDetailsScreenState();
// }

// class _MembershipDetailsScreenState extends State<MembershipDetailsScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   final List<Color> _tabColors = [
//     Colors.grey,
//     Colors.amber,
//     Color(0xFFE5E4E2),
//   ];

//   // @override
//   // void initState() {
//   //   super.initState();
//   //   _tabController = TabController(length: 3, vsync: this);
//   //   _tabController.addListener(() {
//   //     setState(() {});
//   //   });
//   // }

//   @override
// void initState() {
//   super.initState();

//   _tabController = TabController(length: 3, vsync: this);

//   // Auto select tab based on current points
//   final points = widget.membershipData.currentPoints;
//   final nextGroup = widget.membershipData.nextLoyaltyGroup;

//   if (nextGroup.toLowerCase() == "gold") {
//     _tabController.index = 0; // still Silver
//   } else if (nextGroup.toLowerCase() == "platinum") {
//     _tabController.index = 1; // Gold
//   } else if (nextGroup.toLowerCase() == "na") {
//     _tabController.index = 2; // Platinum
//   }

//   _tabController.addListener(() {
//     setState(() {});
//   });
// }

//   Widget _buildTierCard(AppLocalizations t) {
//     final points = widget.membershipData.currentPoints.toInt();

//     switch (_tabController.index) {
//       case 0:
//         return MembershipTierCard(
//           tierName: t.t("silver"),
//           points: points,
//           completedMissions: 2,
//           totalMissions: 8,
//           backgroundImage: "assets/membership_silver.png",
//         );
//       case 1:
//         return MembershipTierCard(
//           tierName: t.t("gold"),
//           points: points,
//           completedMissions: 4,
//           totalMissions: 8,
//           backgroundImage: "assets/membership_gold.png",
//         );
//       case 2:
//         return MembershipTierCard(
//           tierName: t.t("platinum"),
//           points: points,
//           completedMissions: 6,
//           totalMissions: 8,
//           backgroundImage: "assets/membership_platinum.png",
//         );
//       default:
//         return const SizedBox();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context);
//     final activeColor = _tabColors[_tabController.index];

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color(0xFFF1EFEC),
//         iconTheme: const IconThemeData(color: Colors.black),
//         title: Text(
//           t.t("membership_level"),
//           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           _buildTierCard(t),

//           TabBar(
//             controller: _tabController,
//             indicatorColor: activeColor,
//             labelColor: activeColor,
//             unselectedLabelColor: Colors.grey,
//             tabs: [
//               Tab(text: t.t("silver")),
//               Tab(text: t.t("gold")),
//               Tab(text: t.t("platinum")),
//             ],
//           ),

//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 _buildBenefitsList(t.t("silver_benefits"), [
//                   {"title": t.t("birthday_treat"), "desc": t.t("silver_birthday_desc")},
//                   {"title": t.t("earn_rate"), "desc": t.t("earn_rate_desc")},
//                   {"title": t.t("support"), "desc": t.t("support_desc")}
//                 ], _tabColors[0]),

//                 _buildBenefitsList(t.t("gold_benefits"), [
//                   {"title": t.t("birthday_treat"), "desc": t.t("gold_birthday_desc")},
//                   {"title": t.t("bonus_challenges"), "desc": t.t("bonus_challenges_desc")},
//                   {"title": t.t("priority_support"), "desc": t.t("priority_support_desc")}
//                 ], _tabColors[1]),

//                 _buildBenefitsList(t.t("platinum_benefits"), [
//                   {"title": t.t("birthday_treat"), "desc": t.t("platinum_birthday_desc")},
//                   {"title": t.t("double_earn_rate"), "desc": t.t("double_earn_rate_desc")},
//                   {"title": t.t("premium_support"), "desc": t.t("premium_support_desc")}
//                 ], _tabColors[2]),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBenefitsList(
//       String title, List<Map<String, String>> benefits, Color color) {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: ListView.separated(
//         itemCount: benefits.length,
//         separatorBuilder: (_, __) => const SizedBox(height: 20),
//         itemBuilder: (context, index) {
//           final benefit = benefits[index];
//           return ListTile(
//             leading: Icon(Icons.card_giftcard, color: color),
//             title: Text(benefit["title"]!, style: const TextStyle(fontWeight: FontWeight.w600)),
//             subtitle: Text(benefit["desc"]!),
//           );
//         },
//       ),
//     );
//   }
// }

class MembershipDetailsScreen extends StatefulWidget {
  final MembershipData membershipData;

  const MembershipDetailsScreen({super.key, required this.membershipData});

  @override
  State<MembershipDetailsScreen> createState() =>
      _MembershipDetailsScreenState();
}

class _MembershipDetailsScreenState extends State<MembershipDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  RewardResponse? _rewardsCategories;

  final List<Color> _tabColors = [
    Colors.grey,
    Colors.amber,
    Color(0xFFE5E4E2),
  ];

  int _getUserTierIndex() {
    final group = widget.membershipData.loyaltyGroupName?.toLowerCase() ?? "";

    if (group.contains("platinum")) return 2;
    if (group.contains("gold")) return 1;
    return 0; // default Silver
  }

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    // Set current tab based on API data
    _tabController.index = _getUserTierIndex();
    _loadRewardsCategories();

    _tabController.addListener(() {
      setState(() {});
    });
  }

  Future<void> _loadRewardsCategories() async {
    final rewardsCategories =
        await MembershipController().fetchRewardsCategories();

    setState(() {
      _rewardsCategories = rewardsCategories;
    });
  }

  Widget _buildTierCard(AppLocalizations t) {
    final points = widget.membershipData.currentPoints.toInt();
    // final rewardsCategories= _rewardsCategories?.data[0].categoryName ?? "";
    // print(  "Rewards Categories: $rewardsCategories");

    switch (_tabController.index) {
      case 0:
        return MembershipTierCard(
          tierName:
              _rewardsCategories?.data[_tabController.index].categoryName ?? "",
          points: points,
          completedMissions: 2,
          totalMissions: 8,
          backgroundImage: "assets/membership_silver.png",
        );
      case 1:
        return MembershipTierCard(
          tierName:
              _rewardsCategories?.data[_tabController.index].categoryName ?? "",
          points: points,
          completedMissions: 4,
          totalMissions: 8,
          backgroundImage: "assets/membership_gold.png",
        );
      case 2:
        return MembershipTierCard(
          tierName:
              _rewardsCategories?.data[_tabController.index].categoryName ?? "",
          points: points,
          completedMissions: 6,
          totalMissions: 8,
          backgroundImage: "assets/membership_platinum.png",
        );
      default:
        return const SizedBox();
    }
  }

  int _maxAllowedTabIndex() {
    final tier = widget.membershipData.loyaltyGroupName;

    // 🚨 VERY IMPORTANT
    if (tier == null || tier.isEmpty) {
      return 0; // ONLY Silver allowed
    }

    final value = tier.toLowerCase();

    if (value.contains('platinum')) return 2;
    if (value.contains('gold')) return 1;

    return 0; // Default to Silver
  }

  int _currentTierIndex() {
    final tier = widget.membershipData.loyaltyGroupName?.toLowerCase() ?? "";

    if (tier.contains("platinum")) return 2;
    if (tier.contains("gold")) return 1;
    return 0; // Silver or null
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final activeColor = _tabColors[_tabController.index];
    
    if(_rewardsCategories !=null && _rewardsCategories!.data.isNotEmpty){
       return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF1EFEC),
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          t.t("membership_level"),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildTierCard(t),
          TabBar(
            controller: _tabController,
            indicatorColor: activeColor,
            labelColor: activeColor,
            unselectedLabelColor: Colors.grey,
            onTap: (index) {
              final maxIndex = _maxAllowedTabIndex();

              if (index > maxIndex) {
                EasyLoading.showToast(
                  "This level is locked. Earn more points to unlock.",
                  toastPosition: EasyLoadingToastPosition.bottom,
                );
                return; // 🚫 BLOCK NAVIGATION
              }

              _tabController.animateTo(index);
            },
            tabs: List.generate(
              _rewardsCategories!.data.length,
              (i) => Tab(text: _rewardsCategories!.data[i].categoryName ?? ""),
            ),
          ),
          Expanded(
            child: TabBarView(
              physics: const NeverScrollableScrollPhysics(),
              controller: _tabController,
              children: List.generate(
                _rewardsCategories?.data.length ?? 0,
                (index) {
                  final category = _rewardsCategories!.data[index];
                  final categoryName =
                      category.categoryName?.toUpperCase() ?? "";

                  return _buildBenefitsList(
                    categoryName.toLowerCase(),
                    category.rewards
                            ?.map(
                              (reward) => {
                                "title": reward.rewardTitle ?? "",
                                "desc": reward.rewardDescription ?? "",
                              },
                            )
                            .toList() ??
                        [],
                    _tabColors[index % _tabColors.length],
                  );
                },
              ),

              //  [
              //   _buildBenefitsList(
              //       t.t("silver_benefits"),
              //       [
              //         {
              //           "title": t.t("birthday_treat"),
              //           "desc": t.t("silver_birthday_desc")
              //         },
              //         {
              //           "title": t.t("earn_rate"),
              //           "desc": t.t("earn_rate_desc")
              //         },
              //         {"title": t.t("support"), "desc": t.t("support_desc")}
              //       ],
              //       _tabColors[0]),
              //   _buildBenefitsList(
              //       t.t("gold_benefits"),
              //       [
              //         {
              //           "title": t.t("birthday_treat"),
              //           "desc": t.t("gold_birthday_desc")
              //         },
              //         {
              //           "title": t.t("bonus_challenges"),
              //           "desc": t.t("bonus_challenges_desc")
              //         },
              //         {
              //           "title": t.t("priority_support"),
              //           "desc": t.t("priority_support_desc")
              //         }
              //       ],
              //       _tabColors[1]),
              //   _buildBenefitsList(
              //       t.t("platinum_benefits"),
              //       [
              //         {
              //           "title": t.t("birthday_treat"),
              //           "desc": t.t("platinum_birthday_desc")
              //         },
              //         {
              //           "title": t.t("double_earn_rate"),
              //           "desc": t.t("double_earn_rate_desc")
              //         },
              //         {
              //           "title": t.t("premium_support"),
              //           "desc": t.t("premium_support_desc")
              //         }
              //       ],
              //       _tabColors[2]),
              // ],
            ),
          ),
        ],
      ),
    );
    } else {
      return Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: const Color(0xFFF1EFEC),
          iconTheme: const IconThemeData(color: Colors.black),
          title: Text(
            t.t("membership_level"),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
                                      
  }

  Widget _buildBenefitsList(
      String title, List<Map<String, String>> benefits, Color color) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ListView.separated(
        itemCount: benefits.length,
        separatorBuilder: (_, __) => const SizedBox(height: 20),
        itemBuilder: (context, index) {
          final benefit = benefits[index];
          return ListTile(
            leading: Icon(Icons.card_giftcard, color: color),
            title: Text(
              benefit["title"]!,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(benefit["desc"]!),
          );
        },
      ),
    );
  }
}
