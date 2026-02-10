import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:loyaltyapp/controllers/device_register_controller.dart';
import 'package:loyaltyapp/models/device_register_model.dart';
import 'package:loyaltyapp/screens/chat_screen.dart';
import 'package:loyaltyapp/widgets/chat_bubble.dart';
import 'package:loyaltyapp/widgets/evoucher_portal.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

// Widgets
import '../widgets/base_screen.dart';
import '../widgets/membership_banner.dart';
import 'package:loyaltyapp/widgets/ad_carousel.dart';
import 'package:loyaltyapp/widgets/quick_actions.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    _requestPermissions();
    _requestFCMPermission();
    _getFCMToken();
  }

  Future<void> _requestPermissions() async {
    await _checkAndRequestPermission(Permission.notification, "Notifications");
    await _checkAndRequestPermission(Permission.location, "Location");
  }

  Future<void> _requestFCMPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    print('FCM permission: ${settings.authorizationStatus}');
  }

  // Future<void> _getFCMToken() async {
  //   String? token = await FirebaseMessaging.instance.getToken();
  //   print("❤️❤️❤️FCM Token❤️❤️❤️: $token");
  // }

  Future<void> _getFCMToken() async {
    String? token = await FirebaseMessaging.instance.getToken();

    print("❤️❤️❤️FCM Token❤️❤️❤️: $token");

    if (token != null) {
      // Save or send token to server
      await _registerDevice(token);
    }
  }

  Future<void> _registerDevice(String token) async {
    try {
      final deviceModel = DeviceRegisterModel(
        fcmToken: token,
        deviceType: Platform.isAndroid ? "Android" : "iOS",
        deviceModel:
            "${Platform.operatingSystem} ${Platform.operatingSystemVersion}",
        appVersion: "1.0.0",
      );

      DeviceRegisterResult result =
          await DeviceController.registerDevice(deviceModel);

      if (result.success == true) {
        print(result.message); // FCM Token updated successfully.
      } else {
        print("Device registration failed: ${result.message}");
      }
    } catch (e) {
      print("Failed to register device: $e");
    }
  }

  Future<void> openWhatsApp({
    required String phoneNumber,
    required String message,
  }) async {
    final encodedMessage = Uri.encodeComponent(message);

    final Uri whatsappUri = Uri.parse(
      "https://wa.me/$phoneNumber?text=$encodedMessage",
    );

    if (!await launchUrl(
      whatsappUri,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not open WhatsApp';
    }
  }

  // _register() {
  //   final data = {
  //     'device_id': 'your_device_id',
  //     'device_type': 'android', // or 'ios'
  //     'device_name': 'your_device_name',
  //   };
  // }

  Future<void> _checkAndRequestPermission(
      Permission permission, String permissionName) async {
    final status = await permission.status;

    if (status.isGranted) {
      debugPrint("$permissionName permission granted");
    } else if (status.isDenied) {
      final result = await permission.request();
      if (result.isGranted) {
        debugPrint("$permissionName permission granted after request");
      } else if (result.isPermanentlyDenied) {
        _showPermissionDialog(permissionName);
      }
    } else if (status.isPermanentlyDenied) {
      _showPermissionDialog(permissionName);
    }
  }

  void _showPermissionDialog(String permissionName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("$permissionName Permission Required"),
        content: Text(
          "Please enable $permissionName permission in app settings to use all features.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              openAppSettings();
              Navigator.pop(context);
            },
            child: const Text("Open Settings"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      currentIndex: 0,
      body: Stack(
        children: [
          // MAIN SCROLL CONTENT
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                MembershipBanner(
                  points: null,
                ),

                SizedBox(height: 20),

                HomeQuickActions(),

                SizedBox(height: 15),

                HomeAdCarousel(),
                SizedBox(height: 8),

                // ⭐ E-VOUCHER PORTAL CARD HERE
                EVoucherPortalCard(),

                SizedBox(height: 20),
              ],
            ),
          ),

          // Chat Bubble Floating
          Positioned(
            right: 16,
            bottom: 1,
            child: AnimatedChatBubble(
              onTap: () async {
                await openWhatsApp(
                    phoneNumber: '94772066072',
                    message: 'Hello, I need assistance.');

                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) => const InlineExpandableChat()),
                // );
              },
            ),
          ),
        ],
      ),
    );
  }
}
