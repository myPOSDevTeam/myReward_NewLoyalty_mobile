import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:loyaltyapp/controllers/location_controller.dart';
import 'package:loyaltyapp/models/location_models.dart';
import 'package:loyaltyapp/l10n/app_localizations.dart';

class StoreLocationsPage extends StatefulWidget {
  const StoreLocationsPage({super.key});

  @override
  State<StoreLocationsPage> createState() => _StoreLocationsPageState();
}

class _StoreLocationsPageState extends State<StoreLocationsPage> {
  bool isLoading = true;
  List<LocationModel> locations = [];

  @override
  void initState() {
    super.initState();
    _loadLocations();
  }

  Future<void> _loadLocations() async {
    try {
      final result = await LocationController.fetchLocations();
      setState(() {
        locations = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)
                .t("error_load_locations")
                .replaceAll("{error}", e.toString()),
          ),
        ),
      );
    }
  }

  /// Launch phone dialer
  Future<void> _callNumber(String number) async {
    final Uri url = Uri(scheme: 'tel', path: number.replaceAll(' ', ''));
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).t("cannot_make_call")),
        ),
      );
    }
  }

  /// Open Google Maps
  Future<void> _openMap(String? lat, String? lng, String? label) async {
    if (lat == null || lng == null || lat.isEmpty || lng.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text(AppLocalizations.of(context).t("location_not_available")),
        ),
      );
      return;
    }

    final encodedLabel = Uri.encodeComponent(
        label ?? AppLocalizations.of(context).t("location"));
    final Uri googleMapUrl = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$lat,$lng($encodedLabel)",
    );

    if (await canLaunchUrl(googleMapUrl)) {
      await launchUrl(googleMapUrl, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).t("cannot_open_map")),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).t("store_locations")),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadLocations,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: locations.length,
                itemBuilder: (context, index) {
                  final loc = locations[index];

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      title: Text(
                        loc.locationDescription ??
                            AppLocalizations.of(context).t("unknown_location"),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            loc.locationAddress?.isNotEmpty == true
                                ? loc.locationAddress!
                                : AppLocalizations.of(context).t("no_address"),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            loc.locationPhone?.isNotEmpty == true
                                ? "${AppLocalizations.of(context).t("tel")}: ${loc.locationPhone}"
                                : AppLocalizations.of(context).t("no_phone"),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.call,
                                color: Color(0xFF7A4DFF)),
                            onPressed: loc.locationPhone?.isNotEmpty == true
                                ? () => _callNumber(loc.locationPhone!)
                                : null,
                          ),
                          IconButton(
                            icon: const Icon(Icons.location_on,
                                color: Color(0xFF7A4DFF)),
                            onPressed: () => _openMap(
                              loc.locationLatitude,
                              loc.locationLongtude,
                              loc.locationDescription,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
