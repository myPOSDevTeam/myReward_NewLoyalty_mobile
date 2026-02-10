import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:loyaltyapp/models/offers_models.dart';
import 'package:loyaltyapp/models/promotion.dart';
import 'package:loyaltyapp/services/api_service.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  late Future<PromotionResponse?> _offers;

  @override
  void initState() {
    super.initState();
    _offers = fetchOffers();
  }

  Future<PromotionResponse?> fetchOffers() async {

    final res = await ApiService.call(
      "Offers/offers",
      ApiMethod.GET,
      authorized: true,
      successCode: 200,
      errorToast: true,
    );
    if (res != null) {
      return PromotionResponse.fromJson(res.data);
    } else {
      // Handle error or no data
      EasyLoading.showError("Failed to load offers");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background image
        Image.asset(
          "assets/offers_background.png",
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
        ),

        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text(
              'Offers',
              style: TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: FutureBuilder<PromotionResponse?>(
              future: _offers,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (!snapshot.hasData || snapshot.data!.data.isEmpty) {
                  return const Center(
                    child: Text(
                      "No offers available",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                final offers = snapshot.data!.data;

                return ListView.builder(
                  itemCount: offers.length,
                  itemBuilder: (context, index) {
                    return OfferCard(promotion: offers[index]);
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class OfferCard extends StatefulWidget {
  final PromotionData promotion;

  const OfferCard({
    super.key,
    required this.promotion,
  });

  @override
  State<OfferCard> createState() => _OfferCardState();
}

class _OfferCardState extends State<OfferCard> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.zero,
        child: InkWell(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color.fromARGB(217, 76, 6, 99),
                  Color.fromARGB(217, 97, 11, 125),
                  Color.fromARGB(217, 121, 19, 156),
                  Color.fromARGB(217, 180, 39, 227),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                // Icon
                Expanded(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 90,
                        color: Colors.white24,
                        child: const Icon(
                          Icons.local_offer,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),

                // Promotion text
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.promotion.promotionDescription ?? "Special Offer",
                          style: TextStyle(
                            fontSize: screenWidth / 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Starts on ${widget.promotion.promotionStartDate ?? '-'}",
                          style: TextStyle(
                            fontSize: screenWidth / 25,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
