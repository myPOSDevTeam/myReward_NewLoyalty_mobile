import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class VoucherCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String memberType;
  final String points;
  final String? promotionStartDate;
  final String? promotionEndDate;
  final Color gradientStart;
  final Color gradientEnd;

  final bool showRedeemButton;

  /// NEW: Pass this bool to know if already redeemed
  final bool isRedeemed;

  const VoucherCard({
    super.key,
    required this.title,
    this.subtitle = '',
    this.memberType = '',
    this.points = '',
    this.promotionStartDate,
    this.promotionEndDate,
    required this.gradientStart,
    required this.gradientEnd,
    this.showRedeemButton = true,

    /// Default not redeemed
    this.isRedeemed = false,
  });

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) return '';
    try {
      final parsed = DateTime.parse(date);
      return DateFormat('dd MMM yyyy').format(parsed);
    } catch (_) {
      return date;
    }
  }

  /// NEW: Bottom Sheet
  void _showMoreInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Redemption Details",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 15),
              Text("Invoice No : INV-001245"),
              Text("Points Deducted : 500"),
              Text("Purchase Date : 12 Nov 2025"),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final titleFontSize = screenWidth * 0.05;
    final subtitleFontSize = screenWidth * 0.03;
    final pointsFontSize = screenWidth * 0.032;

    final formattedStart = _formatDate(promotionStartDate);
    final formattedEnd = _formatDate(promotionEndDate);

    return Container(
      constraints: const BoxConstraints(minHeight: 150),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 🔹 Top Gradient Section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              gradient: LinearGradient(
                colors: [gradientStart, gradientEnd],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                if (memberType.isNotEmpty)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      memberType,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // 🔹 Bottom Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: subtitleFontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                if (points.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    points,
                    style: TextStyle(
                      fontSize: pointsFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],

                if (promotionStartDate != null && promotionEndDate != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Valid: $formattedStart - $formattedEnd',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey,
                    ),
                  ),
                ],

                const SizedBox(height: 12),

                // 🔹 Redeem / Claimed Button
                if (showRedeemButton)
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor:
                            isRedeemed ? Colors.grey : Colors.deepPurple,
                        side: BorderSide(
                          color: isRedeemed
                              ? Colors.grey
                              : Colors.deepPurple,
                        ),
                        textStyle: const TextStyle(fontSize: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed:
                          isRedeemed ? null : () {/* redeem logic later */},
                      child: Text(
                        isRedeemed ? "Claimed" : "Redeem",
                      ),
                    ),
                  ),

                // 🔹 More Info (only after redeemed)
                if (isRedeemed) ...[
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: () => _showMoreInfo(context),
                    child: const Text(
                      "More Info",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

