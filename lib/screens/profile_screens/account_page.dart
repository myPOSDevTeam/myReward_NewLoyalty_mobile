import 'dart:io';

import 'package:flutter/material.dart';
import 'package:loyaltyapp/controllers/user_controller.dart';
import 'package:loyaltyapp/l10n/app_localizations.dart';
import 'package:loyaltyapp/models/user_models.dart';
import 'package:image_picker/image_picker.dart';

// class AccountPage extends StatefulWidget {
//   const AccountPage({super.key});

//   @override
//   State<AccountPage> createState() => _AccountPageState();
// }

// class _AccountPageState extends State<AccountPage> {
//   UserProfile? user;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadUserData();
//   }

//   Future<void> _loadUserData() async {
//     try {
//       final userData = await UserController().getUserDetails();
//       setState(() {
//         user = userData;
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             AppLocalizations.of(context)
//                 .t("errorLoadUser")
//                 .replaceAll("{error}", e.toString()),
//           ),
//         ),
//       );
//     }
//   }

//   Future<void> _saveUserData() async {
//     if (user == null) return;

//     try {
//       bool success = await UserController().updateUserDetails(user!);

//       if (success) {
//         setState(() {
//           user!.fullName =
//               "${user!.firstName ?? ''} ${user!.lastName ?? ''}".trim();
//         });

//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               AppLocalizations.of(context).t("profileUpdated"),
//             ),
//           ),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             AppLocalizations.of(context)
//                 .t("errorUpdateProfile")
//                 .replaceAll("{error}", e.toString()),
//           ),
//         ),
//       );
//     }
//   }

//   Future<void> _editField(
//       String title, String currentValue, Function(String) onSave) async {
//     TextEditingController controller = TextEditingController(text: currentValue);

//     await showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(
//           AppLocalizations.of(context)
//               .t("editField")
//               .replaceAll("{field}", title),
//         ),
//         content: TextField(
//           controller: controller,
//           decoration: InputDecoration(
//             hintText: AppLocalizations.of(context)
//                 .t("enterField")
//                 .replaceAll("{field}", title),
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text(AppLocalizations.of(context).t("cancel")),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               onSave(controller.text);
//               Navigator.pop(context);
//               await _saveUserData();
//             },
//             child: Text(AppLocalizations.of(context).t("save")),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _selectDate(DateTime? dob) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: dob ?? DateTime.now(),
//       firstDate: DateTime(1900),
//       lastDate: DateTime.now(),
//     );

//     if (picked != null) {
//       setState(() => user?.dob = picked);
//       await _saveUserData();
//     }
//   }

//   void _selectGender() {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         final genders = [
//           AppLocalizations.of(context).t("male"),
//           AppLocalizations.of(context).t("female"),
//           AppLocalizations.of(context).t("other"),
//         ];

//         return Column(
//           mainAxisSize: MainAxisSize.min,
//           children: genders.map((g) {
//             return ListTile(
//               title: Text(g),
//               onTap: () {
//                 setState(() {
//                   user?.gender = g;
//                 });
//                 Navigator.pop(context);
//                 _saveUserData();
//               },
//             );
//           }).toList(),
//         );
//       },
//     );
//   }

//   String _monthName(int month) {
//   const months = [
//     "January",
//     "February",
//     "March",
//     "April",
//     "May",
//     "June",
//     "July",
//     "August",
//     "September",
//     "October",
//     "November",
//     "December"
//   ];
//   return months[month - 1];
// }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (user == null) {
//       return Scaffold(
//         body: Center(
//           child: Text(AppLocalizations.of(context).t("noUserData")),
//         ),
//       );
//     }

//     final dob = user!.dob;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(AppLocalizations.of(context).t("accountInformation")),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _buildSectionTitle(
//                 AppLocalizations.of(context).t("profile")),

//             Center(
//               child: Column(
//                 children: [
//                   const CircleAvatar(
//                     radius: 40,
//                     backgroundImage: AssetImage("assets/profile.jpg"),
//                   ),
//                   TextButton(
//                     onPressed: () {},
//                     child: Text(
//                       AppLocalizations.of(context)
//                           .t("changeProfilePicture"),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("fullName"),
//               user!.fullName ?? "-",
//               editable: false,
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("firstName"),
//               user!.firstName ?? "-",
//               onTap: () {
//                 _editField(
//                   AppLocalizations.of(context).t("firstName"),
//                   user!.firstName ?? "-",
//                   (val) => setState(() => user!.firstName = val),
//                 );
//               },
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("lastName"),
//               user!.lastName ?? "-",
//               onTap: () {
//                 _editField(
//                   AppLocalizations.of(context).t("lastName"),
//                   user!.lastName ?? "-",
//                   (val) => setState(() => user!.lastName = val),
//                 );
//               },
//             ),

//             _buildSectionTitle(
//                 AppLocalizations.of(context).t("personalInfo")),

//             ListTile(
//               title: Text(AppLocalizations.of(context).t("userCode")),
//               trailing: Text(user!.code ?? "-"),
//             ),

//             ListTile(
//               title: Text(AppLocalizations.of(context).t("dateOfBirth")),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     dob != null
//                         ? "${dob.day} ${_monthName(dob.month)} ${dob.year}"
//                         : "-",
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.edit, size: 18),
//                     onPressed: () => _selectDate(dob),
//                   ),
//                 ],
//               ),
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("phoneNumber"),
//               user!.mobile1 ?? "-",
//               editable: false,
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("email"),
//               user!.email ?? "-",
//               onTap: () {
//                 _editField(
//                   AppLocalizations.of(context).t("email"),
//                   user!.email ?? "-",
//                   (val) => setState(() => user!.email = val),
//                 );
//               },
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("gender"),
//               user!.gender ?? "-",
//               onTap: _selectGender,
//             ),

//             _buildEditableRow(
//               AppLocalizations.of(context).t("nic"),
//               user!.nic ?? "-",
//               editable: false,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 14,
//           fontWeight: FontWeight.bold,
//           color: Colors.grey,
//         ),
//       ),
//     );
//   }

//   Widget _buildEditableRow(String title, String value,
//       {bool editable = true, Function()? onTap}) {
//     return ListTile(
//       title: Text(title),
//       trailing: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(value.isNotEmpty ? value : "-"),
//           if (editable)
//             const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
//         ],
//       ),
//       onTap: editable ? onTap : null,
//     );
//   }
// }

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  UserProfile? user;
  bool isLoading = true;
  bool hasChanges = false;

  final ImagePicker _picker = ImagePicker();

  String imageUrl = "";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final userData = await UserController().getUserDetails();
      setState(() {
        user = userData;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)
                .t("errorLoadUser")
                .replaceAll("{error}", e.toString()),
          ),
        ),
      );
    }
  }

  Future<void> _saveUserData() async {
    if (user == null) return;

    try {
      bool success = await UserController().updateUserDetails(user!);

      if (success) {
        setState(() {
          user!.fullName =
              "${user!.firstName ?? ''} ${user!.lastName ?? ''}".trim();
          hasChanges = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).t("profileUpdated"),
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)
                .t("errorUpdateProfile")
                .replaceAll("{error}", e.toString()),
          ),
        ),
      );
    }
  }

  Future<void> _editField(
    String title,
    String currentValue,
    Function(String) onSave,
  ) async {
    final controller = TextEditingController(text: currentValue);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          AppLocalizations.of(context)
              .t("editField")
              .replaceAll("{field}", title),
        ),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).t("cancel")),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text != currentValue) {
                setState(() {
                  onSave(controller.text);
                  hasChanges = true;
                });
              }
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context).t("save")),
          ),
        ],
      ),
    );
  }

  void _selectGender() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final genders = [
          AppLocalizations.of(context).t("male"),
          AppLocalizations.of(context).t("female"),
          AppLocalizations.of(context).t("other"),
        ];

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: genders.map((g) {
            return ListTile(
              title: Text(g),
              onTap: () {
                setState(() {
                  user?.gender = g;
                  hasChanges = true;
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  String _monthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return months[month - 1];
  }

  Future<void> _pickImageFromGallery() async {
    final pickedFile =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (pickedFile != null) {
      final res = await UserController().uploadProfilePicture(
        imagePath: pickedFile.path,
        customerCode: user?.code,
      );

      if (res != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text(
              "Profile picture updated successfully",
              // AppLocalizations.of(context).t("profilePictureUpdated"),
            ),
          ),
        );

        setState(() {
          imageUrl = res.url;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Failed to update profile picture",
              // AppLocalizations.of(context).t("errorUpdateProfilePicture"),
            ),
          ),
        );
      }

      // setState(() {
      //   // _image = File(pickedFile.path);
      //   // Common.imagePath = pickedFile.path;
      // });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (user == null) {
      return Scaffold(
        body: Center(
          child: Text(AppLocalizations.of(context).t("noUserData")),
        ),
      );
    }

    final dob = user!.dob;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).t("accountInformation")),
      ),

      /// 🔽 Bottom Save Button
      bottomNavigationBar: hasChanges
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  height: 48,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _saveUserData,
                    child: Text(
                      AppLocalizations.of(context).t("Save Changes"),
                    ),
                  ),
                ),
              ),
            )
          : null,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(AppLocalizations.of(context).t("profile")),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage:
                        // imageUrl.isNotEmpty || imageUrl != null
                        //     ? (imageUrl) as ImageProvider
                        //     :
                        AssetImage("assets/profile.jpg"),
                  ),
                  TextButton(
                    onPressed: () {
                      _pickImageFromGallery();
                    },
                    child: Text(
                      AppLocalizations.of(context).t("changeProfilePicture"),
                    ),
                  ),
                ],
              ),
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("fullName"),
              user!.fullName ?? "-",
              editable: false,
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("firstName"),
              user!.firstName ?? "-",
              onTap: () {
                _editField(
                  AppLocalizations.of(context).t("firstName"),
                  user!.firstName ?? "",
                  (val) => user!.firstName = val,
                );
              },
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("lastName"),
              user!.lastName ?? "-",
              onTap: () {
                _editField(
                  AppLocalizations.of(context).t("lastName"),
                  user!.lastName ?? "",
                  (val) => user!.lastName = val,
                );
              },
            ),
            _buildSectionTitle(AppLocalizations.of(context).t("personalInfo")),
            ListTile(
              title: Text(AppLocalizations.of(context).t("userCode")),
              trailing: Text(user!.code ?? "-"),
            ),
            ListTile(
              title: Text(AppLocalizations.of(context).t("dateOfBirth")),
              trailing: Text(
                dob != null
                    ? "${dob.day} ${_monthName(dob.month)} ${dob.year}"
                    : "-",
              ),
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("phoneNumber"),
              user!.mobile1 ?? "-",
              editable: false,
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("email"),
              user!.email ?? "-",
              onTap: () {
                _editField(
                  AppLocalizations.of(context).t("email"),
                  user!.email ?? "",
                  (val) => user!.email = val,
                );
              },
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("gender"),
              user!.gender ?? "-",
              onTap: _selectGender,
            ),
            _buildEditableRow(
              AppLocalizations.of(context).t("nic"),
              user!.nic ?? "-",
              editable: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildEditableRow(
    String title,
    String value, {
    bool editable = true,
    Function()? onTap,
  }) {
    return ListTile(
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value.isNotEmpty ? value : "-"),
          if (editable)
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
      onTap: editable ? onTap : null,
    );
  }
}
