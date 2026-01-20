import 'package:loyaltyapp/screens/rewards_screen.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class MembershipTierCard extends StatelessWidget {
  final String tierName;
  final int points;
  final int completedMissions;
  final int totalMissions;
  final String backgroundImage;

  const MembershipTierCard({
    super.key,
    required this.tierName,
    required this.points,
    required this.completedMissions,
    required this.totalMissions,
    required this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    double progress = completedMissions / totalMissions;

    String completeText = t
        .t("complete_missions")
        .replaceAll("{total}", totalMissions.toString());

    String completedText = t
        .t("completed_missions")
        .replaceAll("{count}", completedMissions.toString());

    return Container(
      margin: const EdgeInsets.all(16),
      height: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: AssetImage(backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tierName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              /// Redeem Points Button
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RewardsScreen(),
                    ),
                  );
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.20),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    t.t("redeem_points"),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Points
          Text(
            "$points ${t.t("points_label")}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          Text(
            completeText,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),

          const SizedBox(height: 6),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white.withOpacity(0.30),
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            completedText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
