import 'package:loyaltyapp/controllers/user_controller.dart';
import 'package:loyaltyapp/models/user_models.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../l10n/app_localizations.dart';

class MyQRPage extends StatelessWidget {
  const MyQRPage({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController userController = UserController();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).t('my_qr_code')),
      ),
      body: FutureBuilder<UserProfile?>(
        future: userController.getUserDetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                snapshot.error.toString(),
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return Center(
              child: Text(
                AppLocalizations.of(context).t('user_data_not_available'),
              ),
            );
          }

          final String userId = snapshot.data!.code ?? "";

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context).t('present_at_outlet'),
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 40),
                userId.isEmpty
                    ? Text(
                        AppLocalizations.of(context).t('user_id_not_available'),
                        style: const TextStyle(color: Colors.red),
                      )
                    : QrImageView(
                        data: userId,
                        size: 280,
                      ),
                const SizedBox(height: 20),
                Text(
                  "${AppLocalizations.of(context).t('user_id_label')}: $userId",
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontSize: 18),
                ),
                const SizedBox(height: 40),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context).t('how_to_use_qr'),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                _buildInstruction(
                  icon: Icons.shopping_cart,
                  title: AppLocalizations.of(context).t('show_qr_checkout'),
                  description:
                      AppLocalizations.of(context).t('cashier_scan_qr'),
                  context: context,
                ),
                _buildInstruction(
                  icon: Icons.qr_code_scanner,
                  title: AppLocalizations.of(context).t('scan_collect_points'),
                  description: AppLocalizations.of(context).t('earn_points'),
                  context: context,
                ),
                _buildInstruction(
                  icon: Icons.card_giftcard,
                  title: AppLocalizations.of(context).t('redeem_rewards'),
                  description:
                      AppLocalizations.of(context).t('use_points_rewards'),
                  context: context,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  static Widget _buildInstruction({
    required IconData icon,
    required String title,
    required String description,
    required BuildContext context,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30, color: Theme.of(context).primaryColor),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(description,
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
