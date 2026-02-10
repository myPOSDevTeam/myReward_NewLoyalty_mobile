import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:loyaltyapp/controllers/membership_controller.dart';
import 'package:loyaltyapp/models/membership_model.dart';
import 'package:loyaltyapp/models/rewards_category.dart';
import '../screens/membership_details_screen.dart';
import '../controllers/user_controller.dart';
import '../models/points_model.dart';
import '../services/secure_storage_service.dart';
import '../models/user_models.dart';
import '../controllers/points_controller.dart';
import 'package:loyaltyapp/l10n/app_localizations.dart';

// class MembershipBanner extends StatefulWidget {
//   final String membership;

//   const MembershipBanner({
//     super.key,
//     this.membership = "",
//   });

//   @override
//   State<MembershipBanner> createState() => _MembershipBannerState();
// }

// class _MembershipBannerState extends State<MembershipBanner> {
//   final List<String> _tiers = ["silver", "gold", "platinum"];
//   int _currentIndex = 0;

//   UserProfile? _user;
//   LoyaltyPoints? _loyalty;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadUserAndPoints();
//   }

//   // Future<void> _loadUserAndPoints() async {
//   //   try {
//   //     final userController = UserController();
//   //     final pointsController = PointsController();

//   //     final userData = await userController.getUserDetails();
//   //     final token = await SecureStorageService.getToken();

//   //     LoyaltyPoints? pointsData;
//   //     if (token != null) {
//   //       pointsData = await pointsController.fetchTotalLoyaltyPoints(token);
//   //     }

//   //     setState(() {
//   //       _user = userData;
//   //       _loyalty = pointsData;
//   //       _isLoading = false;
//   //     });
//   //   } catch (e) {
//   //     setState(() => _isLoading = false);
//   //   }
//   // }

//   Future<void> _loadUserAndPoints() async {
//     try {
//       final userController = UserController();
//       final pointsController = PointsController();

//       final userData = await userController.getUserDetails();

//       // No need to read token here anymore
//       final pointsData = await pointsController.fetchTotalLoyaltyPoints();

//       setState(() {
//         _user = userData;
//         _loyalty = pointsData;
//         _isLoading = false;
//       });
//     } catch (e) {
//       setState(() => _isLoading = false);
//     }
//   }

//   String get _membership =>
//       widget.membership.isNotEmpty ? widget.membership : _tiers[_currentIndex];

//   String _getGreeting(AppLocalizations t) {
//     final hour = DateTime.now().hour;
//     if (hour < 12) return t.t("good_morning");
//     if (hour < 17) return t.t("good_afternoon");
//     if (hour < 20) return t.t("good_evening");
//     return t.t("good_night");
//   }

//   String _getMembershipImage() {
//     switch (_membership.toLowerCase()) {
//       case "gold":
//         return "assets/gold_tier.png";
//       case "platinum":
//         return "assets/platinum_tier.png";
//       case "silver":
//       default:
//         return "assets/silver_tier.png";
//     }
//   }

//   String _getPointsImage() {
//     switch (_membership.toLowerCase()) {
//       case "gold":
//         return "assets/gold_points.png";
//       case "platinum":
//         return "assets/platinum_points.png";
//       case "silver":
//       default:
//         return "assets/silver_points.png";
//     }
//   }

//   String _getBackgroundImage() {
//     switch (_membership.toLowerCase()) {
//       case "gold":
//         return "assets/bg_golden.jpg";
//       case "platinum":
//         return "assets/bg_platinum.jpg";
//       case "silver":
//       default:
//         return "assets/bg_silver.jpg";
//     }
//   }

//   void _nextTier() {
//     setState(() {
//       _currentIndex = (_currentIndex + 1) % _tiers.length;
//     });
//   }

//   void _openMembershipDetails() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => MembershipDetailsScreen(
//             points: _loyalty?.data.loyaltyTotalPoints ?? 0),
//       ),
//     );
//   }

//   Widget _glassBox({required Widget child}) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(12),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.2),
//             borderRadius: BorderRadius.circular(12),
//             border: Border.all(color: Colors.white.withOpacity(0.3)),
//           ),
//           child: child,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context);

//     if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     final String displayName = _user?.firstName ?? t.t("guest");
//     final int points = _loyalty?.data.loyaltyTotalPoints ?? 0;

//     return GestureDetector(
//       onTap: widget.membership.isEmpty ? _nextTier : null,
//       child: Container(
//         height: 150,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           image: DecorationImage(
//             image: AssetImage(_getBackgroundImage()),
//             fit: BoxFit.cover,
//             colorFilter: ColorFilter.mode(
//                 Colors.black.withOpacity(0.15), BlendMode.darken),
//           ),
//         ),
//         child: Container(
//           decoration: BoxDecoration(
//             color: Colors.black.withOpacity(0.25),
//             borderRadius: BorderRadius.circular(16),
//           ),
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "${_getGreeting(t)} $displayName!",
//                 style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w900,
//                     color: Colors.white),
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: _openMembershipDetails,
//                       child: _glassBox(
//                         child: Row(
//                           children: [
//                             Image.asset(_getMembershipImage(),
//                                 width: 28, height: 28),
//                             const SizedBox(width: 8),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   _membership[0].toUpperCase() +
//                                       _membership.substring(1),
//                                   style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.white),
//                                 ),
//                                 Text(
//                                   t.t("membership"),
//                                   style: const TextStyle(
//                                       color: Colors.white70, fontSize: 12),
//                                 ),
//                               ],
//                             ),
//                             const Spacer(),
//                             const Icon(Icons.arrow_forward_ios,
//                                 size: 14, color: Colors.white70),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 18),
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: _openMembershipDetails,
//                       child: _glassBox(
//                         child: Row(
//                           children: [
//                             Image.asset(_getPointsImage(),
//                                 width: 28, height: 28),
//                             const SizedBox(width: 8),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   points.toString(),
//                                   style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.white),
//                                 ),
//                                 Text(
//                                   t.t("points"),
//                                   style: const TextStyle(
//                                       color: Colors.white70, fontSize: 12),
//                                 ),
//                               ],
//                             ),
//                             const Spacer(),
//                             const Icon(Icons.arrow_forward_ios,
//                                 size: 14, color: Colors.white70),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class MembershipBanner extends StatefulWidget {
  final String membership;
  final double? points;

  const MembershipBanner({
    super.key,
    this.membership = "",
    this.points,
  });

  @override
  State<MembershipBanner> createState() => _MembershipBannerState();
}

class _MembershipBannerState extends State<MembershipBanner> {
  final List<String> _tiers = ["silver", "gold", "platinum"];
  int _currentIndex = 0;

  UserProfile? _user;
  MembershipResult? _membershipResult;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserAndPoints();
  }

  Future<void> _loadUserAndPoints() async {
    try {
      final userController = UserController();

      // Get user
      final userData = await userController.getUserDetails();

      // Get membership data
      final membershipData =
          await MembershipController.fetchMembershipDetails();

      setState(() {
        _user = userData;
        _membershipResult = membershipData;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

 

  String get _membership =>
      widget.membership.isNotEmpty ? widget.membership : _tiers[_currentIndex];

  String _getGreeting(AppLocalizations t) {
    final hour = DateTime.now().hour;
    if (hour < 12) return t.t("good_morning");
    if (hour < 17) return t.t("good_afternoon");
    if (hour < 20) return t.t("good_evening");
    return t.t("good_night");
  }

  String _getMembershipImage() {
    switch (_membership.toLowerCase()) {
      case "gold":
        return "assets/gold_tier.png";
      case "platinum":
        return "assets/platinum_tier.png";
      case "silver":
      default:
        return "assets/silver_tier.png";
    }
  }

  String _getPointsImage() {
    switch (_membership.toLowerCase()) {
      case "gold":
        return "assets/gold_points.png";
      case "platinum":
        return "assets/platinum_points.png";
      case "silver":
      default:
        return "assets/silver_points.png";
    }
  }

  String _getBackgroundImage() {
    switch (_membership.toLowerCase()) {
      case "gold":
        return "assets/bg_golden.jpg";
      case "platinum":
        return "assets/bg_platinum.jpg";
      case "silver":
      default:
        return "assets/bg_silver.jpg";
    }
  }

  void _nextTier() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _tiers.length;
    });
  }

  void _openMembershipDetails() {
    Navigator.push(
      context,
      // MaterialPageRoute(
      //   builder: (context) => MembershipDetailsScreen(
      //     points: _membershipResult?.data?.currentPoints ?? 0,
      //   ),
      // ),

      // MaterialPageRoute(
      //   builder: (context) => MembershipDetailsScreen(
      //     points: (_membershipResult?.data?.currentPoints ?? 0).toInt(),
      //   ),
      // ),
      MaterialPageRoute(
        builder: (context) => MembershipDetailsScreen(
          membershipData: _membershipResult!.data!,
        ),
      ),
    );
  }

  Widget _glassBox({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final String displayName = _user?.firstName ?? t.t("guest");
    final num points = _membershipResult?.data?.currentPoints ?? 0;

    return GestureDetector(
      onTap: widget.membership.isEmpty ? _nextTier : null,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(_getBackgroundImage()),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.15),
              BlendMode.darken,
            ),
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.25),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${_getGreeting(t)} $displayName!",
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Colors.white),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: _openMembershipDetails,
                      child: _glassBox(
                        child: Row(
                          children: [
                            Image.asset(_getMembershipImage(),
                                width: 28, height: 28),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Text(
                                //   _membership[0].toUpperCase() +
                                //       _membership.substring(1),
                                //   style: const TextStyle(
                                //       fontSize: 16,
                                //       fontWeight: FontWeight.bold,
                                //       color: Colors.white),
                                // ),

                                Text(
                                  _membershipResult?.data?.loyaltyGroupName ??
                                      (_membership[0].toUpperCase() +
                                          _membership.substring(1)),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  t.t("membership"),
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 12),
                                ),
                              ],
                            ),
                            const Spacer(),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.white70),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: GestureDetector(
                      onTap: _openMembershipDetails,
                      child: _glassBox(
                        child: Row(
                          children: [
                            Image.asset(_getPointsImage(),
                                width: 28, height: 28),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  points.toString(),
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                                Text(
                                  t.t("points"),
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 12),
                                ),
                              ],
                            ),
                            const Spacer(),
                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.white70),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
