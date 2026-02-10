// import 'package:loyaltyapp/models/offers_models.dart';
// import 'package:loyaltyapp/services/api_service.dart';

// class OffersController {
//   // Fetch offers (promotions) from API
//   // Future<offers> fetchOffers() async {
//   //   try {
//   //     final response = await ApiService.getRequest(
//   //       "Offers/offers",
//   //       headers: const {},
//   //     );

//   //     if (response.statusCode == 200) {
//   //       final data = offers.fromJson(response.data);
//   //       return data;
//   //     } else {
//   //       throw Exception("Failed to fetch offers: ${response.statusCode}");
//   //     }
//   //   } catch (e) {
//   //     throw Exception("Error fetching offers: $e");
//   //   }
//   // }

//   Future<offers> fetchOffers() async {
//   try {
//     final response = await ApiService.call(
//       "Offers/offers",
//       ApiMethod.GET,
//       authorized: true,  // change to false if this endpoint is public
//       successCode: 200,
//       errorToast: true,
//     );

//     if (response == null) {
//       throw Exception("No response from server");
//     }

//     if (response.statusCode == 200) {
//       return offers.fromJson(response.data);
//     } else {
//       throw Exception("Failed to fetch offers: ${response.statusCode}");
//     }
//   } catch (e) {
//     throw Exception("Error fetching offers: $e");
//   }
// }

// }
