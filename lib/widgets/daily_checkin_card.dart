import 'package:flutter/material.dart';
import 'package:loyaltyapp/models/daily_checkin_models.dart';
import '../l10n/app_localizations.dart';

// class DailyCheckInCard extends StatelessWidget {
//   final int currentDay;
//   final int totalPoints;
//   final List<DailyCheckInData> dailyPoints;
//   final Function(int) onDayTap;
//   final bool isLoading;

//   const DailyCheckInCard({
//     super.key,
//     required this.currentDay,
//     required this.totalPoints,
//     required this.dailyPoints,
//     required this.onDayTap,
//     this.isLoading = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context);

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF7A4DFF), Color(0xFF9D7DFF)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             t.t("daily_checkin_title"),
//             style: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             t.t("daily_checkin_desc"),
//             style: const TextStyle(fontSize: 12, color: Colors.white70),
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: List.generate(7, (index) {
//               return Expanded(child: _buildDayCard(context, index));
//             }),
//           ),
//           const SizedBox(height: 16),
//           Center(
//             child: Text(
//               "${t.t("total_points")}: $totalPoints",
//               style: const TextStyle(
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDayCard(BuildContext context, int index) {
//     final t = AppLocalizations.of(context);

//     final bool isRedeemed = index < currentDay;
//     final bool isAvailable = index == currentDay;

//     final String points = index < dailyPoints.length
//         ? dailyPoints[index].dayDisplayPoint.toString()
//         : "0";

//     Color bgColor;
//     Color textColor;
//     String label;

//     if (isRedeemed) {
//       bgColor = const Color(0xFFFFA726);
//       textColor = Colors.white;
//       label = t.t("done");
//     } else if (isAvailable) {
//       bgColor = Colors.white;
//       textColor = const Color(0xFFFF6B35);
//       label = "${t.t("day")} ${index + 1}";
//     } else {
//       bgColor = Colors.white.withOpacity(0.3);
//       textColor = Colors.white70;
//       label = "${t.t("day")} ${index + 1}";
//     }

//     return GestureDetector(
//       onTap: isAvailable && !isLoading ? () => onDayTap(index) : null,
//       child: Container(
//         height: 90,
//         margin: const EdgeInsets.symmetric(horizontal: 2),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: bgColor,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Stack(
//               alignment: Alignment.center,
//               children: [
//                 Container(
//                   width: 32,
//                   height: 32,
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFFFC107),
//                     shape: BoxShape.circle,
//                     border: Border.all(
//                       color: Colors.orange.shade700,
//                       width: 2,
//                     ),
//                   ),
//                 ),
//                 Text(
//                   points,
//                   style: TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.brown.shade900,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 6),
//             Text(
//               label,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 10,
//                 fontWeight: isAvailable ? FontWeight.bold : FontWeight.normal,
//                 color: textColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class DailyCheckInCard extends StatelessWidget {
  final int currentDay;
  final int totalPoints;
  final List<DailyCheckInData> dailyPoints;
  final Function(int) onDayTap;
  final bool isLoading;

  const DailyCheckInCard({
    super.key,
    required this.currentDay,
    required this.totalPoints,
    required this.dailyPoints,
    required this.onDayTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7A4DFF), Color(0xFF9D7DFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.t("daily_checkin_title"),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            t.t("daily_checkin_desc"),
            style: TextStyle(fontSize: 12, color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(7, (index) {
              return Expanded(
                  // child: _buildDayCard(index as BuildContext),
                  child: _buildDayCard(context, index));
            }),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              "${t.t("total_points")}: $totalPoints",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildDayCard(BuildContext context, int index) {
  //   final t = AppLocalizations.of(context);

  //   // final bool isRedeemed = index < currentDay;
  //   // final bool isAvailable = index == currentDay;
  //   // final bool isLocked = index > currentDay;

  //   final int dayNumber = index + 1;

  //   final bool isRedeemed = dayNumber < currentDay;
  //   final bool isAvailable = dayNumber == currentDay;
  //   final bool isLocked = dayNumber > currentDay;

  //   final String points = index < dailyPoints.length
  //       ? dailyPoints[index].dayDisplayPoint.toString()
  //       : "0";

  //   Color bgColor;
  //   Color textColor;
  //   String label;

  //   if (isRedeemed) {
  //     bgColor = const Color(0xFFFFA726);
  //     textColor = Colors.white;
  //     // label = "Done";
  //     label = t.t("done");
  //   } else if (isAvailable) {
  //     bgColor = Colors.white;
  //     textColor = const Color(0xFFFF6B35);
  //     // label = "Day ${index + 1}";
  //     label = "${t.t("day")} ${index + 1}";
  //   } else {
  //     bgColor = Colors.white.withOpacity(0.3);
  //     textColor = Colors.white70;
  //     // label = "Day ${index + 1}";
  //     label = "${t.t("day")} ${index + 1}";
  //   }

  //   return GestureDetector(
  //     // onTap: isAvailable && !isLoading ? () => onDayTap(index) : null,
  //     onTap: isLoading ? null : () => onDayTap(index),

  //     // onTap: (!isLoading && isAvailable) ? () => onDayTap(index) : null,
  //     child: Container(
  //       height: 90,
  //       margin: const EdgeInsets.symmetric(horizontal: 2),
  //       padding: const EdgeInsets.all(8),
  //       decoration: BoxDecoration(
  //         color: bgColor,
  //         borderRadius: BorderRadius.circular(12),
  //       ),
  //       child: Column(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           Stack(
  //             alignment: Alignment.center,
  //             children: [
  //               Container(
  //                 width: 32,
  //                 height: 32,
  //                 decoration: BoxDecoration(
  //                   color: const Color(0xFFFFC107),
  //                   shape: BoxShape.circle,
  //                   border: Border.all(
  //                     color: Colors.orange.shade700,
  //                     width: 2,
  //                   ),
  //                 ),
  //               ),
  //               Text(
  //                 points,
  //                 style: TextStyle(
  //                   fontSize: 11,
  //                   fontWeight: FontWeight.bold,
  //                   color: Colors.brown.shade900,
  //                 ),
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 6),
  //           Text(
  //             label,
  //             textAlign: TextAlign.center,
  //             style: TextStyle(
  //               fontSize: 10,
  //               fontWeight: isAvailable ? FontWeight.bold : FontWeight.normal,
  //               color: textColor,
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildDayCard(BuildContext context, int index) {
  final t = AppLocalizations.of(context);

  final bool isRedeemed = index < currentDay;
  final bool isAvailable = index == currentDay;
  final bool isLocked = index > currentDay;

  final String points = index < dailyPoints.length
      ? dailyPoints[index].dayDisplayPoint.toString()
      : "0";

  Color bgColor;
  Color textColor;
  String label;

  if (isRedeemed) {
    bgColor = const Color(0xFFFFA726); // claimed
    textColor = Colors.white;
    label = t.t("done");
  } else if (isAvailable) {
    bgColor = Colors.white;
    textColor = const Color(0xFFFF6B35);
    label = "${t.t("day")} ${index + 1}";
  } else {
    bgColor = Colors.white.withOpacity(0.3);
    textColor = Colors.white70;
    label = "${t.t("day")} ${index + 1}";
  }

  return GestureDetector(
    // onTap: (!isLoading && isAvailable)
    //     ? () => onDayTap(index)
    //     : null,
        onTap: isLoading ? null : () => onDayTap(index),

    child: Container(
      height: 90,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC107),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.orange.shade700,
                    width: 2,
                  ),
                ),
              ),
              Text(
                points,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight:
                  isAvailable ? FontWeight.bold : FontWeight.normal,
              color: textColor,
            ),
          ),
        ],
      ),
    ),
  );
}

}
