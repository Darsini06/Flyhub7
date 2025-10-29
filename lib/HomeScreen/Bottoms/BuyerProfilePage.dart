// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import '../../MyCartPage.dart';
// // import '../../wishlistPage.dart';
// // import './admin_login.dart';
// // import 'SellerFormDialog.dart';
// // import './SellerPage.dart';
// // import '../../MyCartPage.dart';
// //
// // class BuyerProfilePage extends StatefulWidget {
// //   const BuyerProfilePage({super.key});
// //
// //   @override
// //   State<BuyerProfilePage> createState() => _BuyerProfilePageState();
// // }
// //
// // class _BuyerProfilePageState extends State<BuyerProfilePage> {
// //   XFile? selectedPhoto; // Profile photo (optional)
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Buyer Profile'),
// //         leading: const Icon(Icons.arrow_back),
// //         backgroundColor: Colors.white,
// //         foregroundColor: Colors.black,
// //         elevation: 1,
// //         actions: [
// //           Padding(
// //             padding: const EdgeInsets.only(right: 8),
// //             child: Row(
// //               children: [
// //                 // Edit profile icon
// //                 IconButton(
// //                   onPressed: () {
// //                     // TODO: Add edit profile functionality
// //                   },
// //                   icon: const Icon(Icons.edit, color: Colors.purple, size: 20),
// //                   tooltip: 'Edit Profile',
// //                 ),
// //                 const SizedBox(width: 8),
// //
// //                 // Switch to Seller button
// //                 GestureDetector(
// //                   onTap: () {
// //                     SellerFormDialog.show(context);
// //                   },
// //                   child: Container(
// //                     padding: const EdgeInsets.symmetric(
// //                       horizontal: 16,
// //                       vertical: 8,
// //                     ),
// //                     decoration: BoxDecoration(
// //                       gradient: const LinearGradient(
// //                         colors: [Colors.purple, Colors.deepPurpleAccent],
// //                         begin: Alignment.topLeft,
// //                         end: Alignment.bottomRight,
// //                       ),
// //                       borderRadius: BorderRadius.circular(30),
// //                       boxShadow: [
// //                         BoxShadow(
// //                           color: Colors.purple.withOpacity(0.4),
// //                           offset: const Offset(0, 4),
// //                           blurRadius: 6,
// //                         ),
// //                       ],
// //                     ),
// //                     child: Row(
// //                       children: const [
// //                         Icon(
// //                           Icons.switch_account,
// //                           color: Colors.white,
// //                           size: 18,
// //                         ),
// //                         SizedBox(width: 6),
// //                         Text(
// //                           'Switch to Seller',
// //                           style: TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 12,
// //                             fontWeight: FontWeight.w600,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             const SizedBox(height: 20),
// //
// //             // Profile Info
// //             const CircleAvatar(
// //               radius: 35,
// //               backgroundColor: Colors.black,
// //               child: Text(
// //                 'RK',
// //                 style: TextStyle(color: Colors.white, fontSize: 22),
// //               ),
// //             ),
// //             const SizedBox(height: 10),
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: const [
// //                 Text(
// //                   'Raj Kumar',
// //                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// //                 ),
// //                 SizedBox(width: 4),
// //                 Icon(Icons.verified, color: Colors.blue, size: 18),
// //               ],
// //             ),
// //             const SizedBox(height: 4),
// //             const Text(
// //               'Drone Buyer · Chennai, Tamil Nadu',
// //               style: TextStyle(fontSize: 12, color: Colors.grey),
// //             ),
// //
// //             const SizedBox(height: 20),
// //
// //             // Language Option
// //             ListTile(
// //               leading: const Icon(Icons.language),
// //               title: const Text("Language"),
// //               trailing: Container(
// //                 padding: const EdgeInsets.symmetric(
// //                   horizontal: 10,
// //                   vertical: 4,
// //                 ),
// //                 decoration: BoxDecoration(
// //                   color: Colors.purple,
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //                 child: const Text(
// //                   "English",
// //                   style: TextStyle(color: Colors.white, fontSize: 12),
// //                 ),
// //               ),
// //             ),
// //
// //             // Buyer Dashboard
// //             Padding(
// //               padding: const EdgeInsets.all(16.0),
// //               child: Container(
// //                 decoration: BoxDecoration(
// //                   color: Colors.grey[100],
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //                 child: Column(
// //                   children: [
// //                     const Padding(
// //                       padding: EdgeInsets.all(10.0),
// //                       child: Align(
// //                         alignment: Alignment.centerLeft,
// //                         child: Text(
// //                           "Buyer Dashboard",
// //                           style: TextStyle(fontWeight: FontWeight.bold),
// //                         ),
// //                       ),
// //                     ),
// //                     const Divider(height: 1),
// //                     buildDashboardRow("My Orders", Icons.shopping_bag_outlined),
// //                     buildDashboardRow(
// //                       "Wishlist",
// //                       Icons.favorite_border,
// //                       onTap: () {
// //                         Navigator.push(
// //                           context,
// //                           MaterialPageRoute(
// //                             builder: (context) => const WishlistPage(),
// //                           ),
// //                         );
// //                       },
// //                     ),
// //                     buildDashboardRow(
// //                       "Cart",
// //                       Icons.shopping_cart_outlined,
// //                       onTap: () {
// //                         Navigator.push(
// //                           context,
// //                           MaterialPageRoute(
// //                             builder: (context) => const MyCartPage(),
// //                           ),
// //                         );
// //                       },
// //                     ),
// //                     buildDashboardRow(
// //                       "Drone Rentals",
// //                       Icons.flight_takeoff_outlined,
// //                     ),
// //                     buildDashboardRow("Purchase History", Icons.history),
// //                     buildDashboardRow("Feedback", Icons.feedback_outlined),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //
// //             const SizedBox(height: 20),
// //
// //             // Account Settings
// //             Padding(
// //               padding: const EdgeInsets.symmetric(horizontal: 16),
// //               child: Container(
// //                 decoration: BoxDecoration(
// //                   color: Colors.grey[100],
// //                   borderRadius: BorderRadius.circular(12),
// //                 ),
// //                 child: Column(
// //                   children: [
// //                     const Padding(
// //                       padding: EdgeInsets.all(10.0),
// //                       child: Align(
// //                         alignment: Alignment.centerLeft,
// //                         child: Text(
// //                           "Account Settings",
// //                           style: TextStyle(fontWeight: FontWeight.bold),
// //                         ),
// //                       ),
// //                     ),
// //                     const Divider(height: 1),
// //                     buildSettingsRow(
// //                       "Personal Information",
// //                       icon: Icons.person_outline,
// //                     ),
// //                     buildSettingsRow(
// //                       "Payment Methods",
// //                       icon: Icons.credit_card,
// //                     ),
// //                     buildSettingsRow(
// //                       "Notifications",
// //                       badge: "1",
// //                       icon: Icons.notifications_outlined,
// //                     ),
// //                     buildSettingsRow(
// //                       "Help & Support",
// //                       icon: Icons.help_outline,
// //                     ),
// //                     buildSettingsRow(
// //                       "Admin Login",
// //                       icon: Icons.admin_panel_settings,
// //                       onTap: () {
// //                         Navigator.push(
// //                           context,
// //                           MaterialPageRoute(
// //                             builder: (context) => AdminLoginPage(),
// //                           ),
// //                         );
// //                       },
// //                     ),
// //                     const SizedBox(height: 10),
// //                     ElevatedButton(
// //                       onPressed: () {},
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.white12,
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(10),
// //                         ),
// //                       ),
// //                       child: const Text("Logout"),
// //                     ),
// //                     const SizedBox(height: 10),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //
// //             const SizedBox(height: 20),
// //
// //             // Footer Links
// //             buildFooterLink(Icons.help_outline, "Help & support"),
// //             buildFooterLink(Icons.question_answer, "FAQs"),
// //             buildFooterLink(Icons.description, "Terms and Conditions"),
// //             buildFooterLink(Icons.lock_outline, "Privacy Policy"),
// //             buildFooterLink(Icons.feedback_outlined, "Send Feedback"),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   // ---------------- Helper Methods ----------------
// //
// //   Widget buildDashboardRow(String label, IconData icon, {VoidCallback? onTap}) {
// //     return ListTile(
// //       leading: Icon(icon, color: Colors.purple),
// //       title: Text(label),
// //       trailing: const Icon(Icons.chevron_right),
// //       onTap: onTap,
// //     );
// //   }
// //
// //   Widget buildSettingsRow(
// //     String label, {
// //     String? badge,
// //     IconData? icon,
// //     VoidCallback? onTap,
// //   }) {
// //     return ListTile(
// //       leading: icon != null ? Icon(icon, color: Colors.purple) : null,
// //       title: Text(label),
// //       trailing: badge != null
// //           ? Stack(
// //               alignment: Alignment.center,
// //               children: [
// //                 const Icon(Icons.chevron_right),
// //                 Positioned(
// //                   top: 4,
// //                   right: 16,
// //                   child: Container(
// //                     padding: const EdgeInsets.symmetric(
// //                       horizontal: 6,
// //                       vertical: 2,
// //                     ),
// //                     decoration: BoxDecoration(
// //                       color: Colors.black,
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                     child: Text(
// //                       badge,
// //                       style: const TextStyle(color: Colors.white, fontSize: 10),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             )
// //           : const Icon(Icons.chevron_right),
// //       onTap: onTap,
// //     );
// //   }
// //
// //   Widget buildFooterLink(IconData icon, String title) {
// //     return ListTile(
// //       leading: Icon(icon),
// //       title: Text(title),
// //       trailing: const Icon(Icons.chevron_right),
// //       onTap: () {},
// //     );
// //   }
// // }
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flyhub/Help_Support_Page.dart';
// import 'package:flyhub/PrivacyPolicy.dart';
// import 'package:flyhub/Terms_Conditions.dart';
// import 'package:flyhub/feedback_form.dart';
// import '../../BuyerDetails/DroneRentalConfirmation.dart';
// import '../../BuyerDetails/MyCartPage.dart';
// import '../../BuyerDetails/Pilot_Booking_Status.dart';
// import '../../BuyerDetails/Pilot_Booking_Status.dart';
// import 'SellerFormDialog.dart';
// import 'BuyerPersonalDetail.dart';
// import '../../Regulatory.dart';
//
// class BuyerProfilePage extends StatefulWidget {
//   const BuyerProfilePage({super.key});
//
//   @override
//   State<BuyerProfilePage> createState() => _BuyerProfilePageState();
// }
//
// class _BuyerProfilePageState extends State<BuyerProfilePage> {
//   Map<String, String>? userProfile;
//   bool notificationsEnabled = true;
//
//   final Color primaryColor = const Color(0xFF1A0A5B);
//
//   @override
//   Widget build(BuildContext context) {
//     final name = userProfile?['name'] ?? 'Raj Kumar';
//     final location = userProfile?['location'] ?? 'Chennai, Tamil Nadu';
//     final role = userProfile?['role'] ?? 'Drone Buyer';
//
//     return Scaffold(
//       backgroundColor: Colors.white, // ✅ Entire background is white
//       appBar: AppBar(
//         title: const Text('Buyer Profile'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 1,
//         actions: [
//           GestureDetector(
//             onTap: () {
//               SellerFormDialog.show(context);
//             },
//             child: Container(
//               margin: const EdgeInsets.only(right: 10),
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//               decoration: BoxDecoration(
//                 color: primaryColor,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(
//                 children: [
//                   Icon(Icons.switch_account, color: Colors.white, size: 18),
//                   const SizedBox(width: 6),
//                   Text(
//                     'Switch to Seller',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 12,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 25),
//
//             // 👤 Profile Photo with Edit Icon
//             Stack(
//               children: [
//                 CircleAvatar(
//                   radius: 45,
//                   backgroundColor: primaryColor.withOpacity(0.15),
//                   backgroundImage: userProfile?['profileImage'] != null &&
//                           userProfile!['profileImage']!.isNotEmpty
//                       ? FileImage(File(userProfile!['profileImage']!))
//                       : null,
//                   child: userProfile?['profileImage'] == null ||
//                           userProfile!['profileImage']!.isEmpty
//                       ? const Icon(Icons.person, size: 45, color: Colors.white)
//                       : null,
//                 ),
//                 Positioned(
//                   bottom: 0,
//                   right: 0,
//                   child: GestureDetector(
//                     onTap: () async {
//                       final updatedData = await Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => PersonalInformationPage(
//                               existingData: userProfile),
//                         ),
//                       );
//                       if (updatedData != null && mounted) {
//                         setState(() => userProfile = updatedData);
//                       }
//                     },
//                     child: Container(
//                       height: 25,
//                       width: 25,
//                       decoration: BoxDecoration(
//                         color: primaryColor,
//                         shape: BoxShape.circle,
//                         border: Border.all(color: Colors.white, width: 2),
//                       ),
//                       child: const Icon(
//                         Icons.edit,
//                         color: Colors.white,
//                         size: 15,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 10),
//
//             // Name and badge
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(name,
//                     style: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold)),
//                 const SizedBox(width: 5),
//                 Icon(Icons.verified, color: primaryColor, size: 18),
//               ],
//             ),
//             const SizedBox(height: 4),
//             Text('$role · $location',
//                 style: const TextStyle(fontSize: 12, color: Colors.grey)),
//
//             const SizedBox(height: 25),
//
//             // ================= Dashboard =================
//             buildDashboardRow("My Orders", Icons.shopping_bag_outlined),
//             buildDashboardRow("Wishlist", Icons.favorite_border),
//             buildDashboardRow(
//               "Cart",
//               Icons.shopping_cart_outlined,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => const RegulatoryPage()),
//                 );
//               },
//             ),
//
//             buildDashboardRow(
//               "Pilot Booking Status",
//               Icons.shopping_cart_outlined,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                       builder: (context) => const PilotBookingStatusPage()),
//                 );
//               },
//             ),
//             buildDashboardRow(
//               "Drone Rentals",
//               Icons.flight_takeoff_outlined,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => DroneRentalApprovalPage(),
//                   ),
//                 );
//               },
//             ),
//
//             const SizedBox(height: 25),
//
//             // ================= Account Settings =================
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text("Account Settings",
//                     style:
//                         TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//               ),
//             ),
//             const Divider(),
//
//             buildSettingsRow(
//               "Notifications",
//               icon: Icons.notifications_active_outlined,
//               trailing: Switch(
//                 value: notificationsEnabled,
//                 activeColor: primaryColor,
//                 onChanged: (val) => setState(() => notificationsEnabled = val),
//               ),
//             ),
//             buildSettingsRow("Help & Support", icon: Icons.help_outline,
//                 onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const HelpAndSupportPage()),
//               );
//             }),
//             buildSettingsRow("Terms and Conditions",
//                 icon: Icons.description_outlined, onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const TermsAndConditionsPage()),
//               );
//             }),
//             buildSettingsRow("Privacy Policy", icon: Icons.privacy_tip_outlined,
//                 onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const PrivacyPolicyPage()),
//               );
//             }),
//             buildSettingsRow("Send Feedback", icon: Icons.feedback_outlined,
//                 onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (context) => const FeedbackFormPage()),
//               );
//             }),
//
//             const SizedBox(height: 25),
//
//             // Logout button
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: ElevatedButton.icon(
//                 onPressed: () {},
//                 icon: const Icon(Icons.logout, color: Colors.white),
//                 label: const Text(
//                   "Logout",
//                   style: TextStyle(
//                       color: Colors.white, fontWeight: FontWeight.bold),
//                 ),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: primaryColor,
//                   minimumSize: const Size(double.infinity, 45),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10)),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 10),
//             const Text("Version 1.0.0",
//                 style: TextStyle(fontSize: 12, color: Colors.grey)),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildDashboardRow(String label, IconData icon, {VoidCallback? onTap}) {
//     return ListTile(
//       leading: Icon(icon, color: primaryColor),
//       title: Text(label),
//       onTap: onTap,
//     );
//   }
//
//   Widget buildSettingsRow(String label,
//       {IconData? icon, Widget? trailing, VoidCallback? onTap}) {
//     return ListTile(
//       leading: Icon(icon, color: primaryColor),
//       title: Text(label),
//       trailing: trailing,
//       onTap: onTap,
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'package:flyhub/Help_Support_Page.dart';
import 'package:flyhub/PrivacyPolicy.dart';
import 'package:flyhub/Terms_Conditions.dart';
import 'package:flyhub/feedback_form.dart';
import '../../BuyerDetails/DroneRentalConfirmation.dart';
import '../../BuyerDetails/MyCartPage.dart';
import '../../BuyerDetails/Pilot_Booking_Status.dart';
import 'SellerFormDialog.dart';
import 'BuyerPersonalDetail.dart';
import '../../Regulatory.dart';

class BuyerProfilePage extends StatefulWidget {
  const BuyerProfilePage({super.key});

  @override
  State<BuyerProfilePage> createState() => _BuyerProfilePageState();
}

class _BuyerProfilePageState extends State<BuyerProfilePage> {
  Map<String, String>? userProfile;
  bool notificationsEnabled = true;
  bool loading = true;

  final Color primaryColor = const Color(0xFF1A0A5B);
  final HttpLink httpLink = HttpLink("http://192.168.1.110:5001/graphql");

  @override
  void initState() {
    super.initState();
    fetchBuyerData();
  }

  Future<void> fetchBuyerData() async {
    final GraphQLClient client = GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    );

    const String query = """
      query {
        users {
          buyerId
          name
        }
      }
    """;

    final QueryResult result = await client.query(
      QueryOptions(document: gql(query)),
    );

    if (!result.hasException && result.data != null) {
      final userList = result.data!['users'] as List;
      if (userList.isNotEmpty) {
        setState(() {
          userProfile = {
            'buyerId': userList[0]['buyerId'] ?? '',
            'name': userList[0]['name'] ?? '',
            'role': 'Drone Buyer',
          };
          loading = false;
        });
      } else {
        setState(() => loading = false);
      }
    } else {
      print("GraphQL Error: ${result.exception}");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final name = userProfile?['name'] ?? 'Unknown Buyer';
    final buyerId = userProfile?['buyerId'] ?? 'N/A';
    final location = userProfile?['location'] ?? 'Chennai, Tamil Nadu';
    final role = userProfile?['role'] ?? 'Drone Buyer';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Buyer Profile'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          GestureDetector(
            onTap: () {
              SellerFormDialog.show(context);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.switch_account,
                      color: Colors.white, size: 18),
                  const SizedBox(width: 6),
                  const Text(
                    'Switch to Seller',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),

            // 👤 Profile Icon
            CircleAvatar(
              radius: 45,
              backgroundColor: primaryColor.withOpacity(0.1),
              child:
                  const Icon(Icons.person, size: 50, color: Color(0xFF1A0A5B)),
            ),

            const SizedBox(height: 10),

            // 🧾 Buyer Name + ID
            Text(name,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text("ID: $buyerId",
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 4),
            Text('$role · $location',
                style: const TextStyle(fontSize: 12, color: Colors.grey)),

            const SizedBox(height: 25),

            // ================= Dashboard =================
            buildDashboardRow("My Orders", Icons.shopping_bag_outlined),
            buildDashboardRow("Wishlist", Icons.favorite_border),
            buildDashboardRow(
              "Cart",
              Icons.shopping_cart_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyCartPage()),
                );
              },
            ),
            buildDashboardRow(
              "Pilot Booking Status",
              Icons.airplanemode_active_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const PilotBookingStatusPage()),
                );
              },
            ),
            buildDashboardRow(
              "Drone Rentals",
              Icons.flight_takeoff_outlined,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const DroneRentalApprovalPage()),
                );
              },
            ),

            const SizedBox(height: 25),

            // ================= Account Settings =================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Account Settings",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const Divider(),

            buildSettingsRow(
              "Notifications",
              icon: Icons.notifications_active_outlined,
              trailing: Switch(
                value: notificationsEnabled,
                activeColor: Colors.deepPurple,
                onChanged: (val) => setState(() => notificationsEnabled = val),
              ),
            ),
            buildSettingsRow("Help & Support", icon: Icons.help_outline,
                onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const HelpAndSupportPage()),
              );
            }),
            buildSettingsRow("Terms and Conditions",
                icon: Icons.description_outlined, onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const TermsAndConditionsPage()),
              );
            }),
            buildSettingsRow("Privacy Policy", icon: Icons.privacy_tip_outlined,
                onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyPage()),
              );
            }),
            buildSettingsRow("Send Feedback", icon: Icons.feedback_outlined,
                onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const FeedbackFormPage()),
              );
            }),

            const SizedBox(height: 25),

            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),

            const SizedBox(height: 10),
            const Text("Version 1.0.0",
                style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildDashboardRow(String label, IconData icon, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(label),
      onTap: onTap,
    );
  }

  Widget buildSettingsRow(String label,
      {IconData? icon, Widget? trailing, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(label),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
