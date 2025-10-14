// // // // import 'dart:io';
// // // // import 'package:flutter/material.dart';
// // // //
// // // // // 🔸 Core pages
// // // // import './BuyerProfilePage.dart';
// // // //
// // // // // 🔸 Product Status Pages
// // // // import '../../Sold_Product_Page.dart';
// // // // import '../../Rejected_Product_Page.dart';
// // // // import '../../Pending_Product_Page.dart';
// // // // import '../../Approval_Product_Page.dart';
// // // // import '../../Return_Product_Page.dart';
// // // //
// // // // // 🔸 Add Product Pages
// // // // import '../../add_drone_form.dart';
// // // // import '../../add_spare_parts.dart';
// // // // import '../../add_accessories_form.dart';
// // // // import '../../add_service_form.dart';
// // // // import '../../add_hire_pilots_form.dart';
// // // // import '../../drone_rental_form.dart';
// // // // import '../../add_job_form.dart';
// // // //
// // // // // 🔸 Settings Pages
// // // // import 'package:flyhub/Help_Support_Page.dart';
// // // // import 'package:flyhub/PrivacyPolicy.dart';
// // // // import 'package:flyhub/Terms_Conditions.dart';
// // // // import '../../feedback_form.dart';
// // // // import './admin_login.dart';
// // // //
// // // // // 🔸 Bottom Pages
// // // // import './MarketPage.dart';
// // // // import './PilotPage.dart';
// // // // import './RentalsPage.dart';
// // // // import './homescreen.dart';
// // // //
// // // // class SellerPage extends StatefulWidget {
// // // //   final int selectedIndex;
// // // //   const SellerPage({this.selectedIndex = 0, super.key});
// // // //
// // // //   @override
// // // //   State<SellerPage> createState() => _SellerPageState();
// // // // }
// // // //
// // // // class _SellerPageState extends State<SellerPage> {
// // // //   int _selectedIndex = 0;
// // // //   bool notificationsEnabled = true;
// // // //
// // // //   final Color primaryColor = const Color(0xFF1A0A5B);
// // // //
// // // //   late final List<Widget> _screens;
// // // //
// // // //   // Seller data
// // // //   Map<String, String> sellerData = {
// // // //     'name': 'Raj Kumar',
// // // //     'company': 'FlyHubs',
// // // //     'location': 'Chennai, Tamil Nadu',
// // // //     'role': 'Drone Seller',
// // // //     'profileImage': '',
// // // //     'sellerId': 'FLYHUBS001',
// // // //   };
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _selectedIndex = widget.selectedIndex;
// // // //     _screens = [
// // // //       HomeScreen(),
// // // //       MarketPage(),
// // // //       PilotPage(),
// // // //       RentalsPage(),
// // // //       buildProfilePage(),
// // // //     ];
// // // //   }
// // // //
// // // //   void _onItemTapped(int index) {
// // // //     setState(() => _selectedIndex = index);
// // // //   }
// // // //
// // // //   // =================== PROFILE PAGE ===================
// // // //   Widget buildProfilePage() {
// // // //     return SingleChildScrollView(
// // // //       padding: const EdgeInsets.symmetric(vertical: 20),
// // // //       child: Column(
// // // //         children: [
// // // //           // ================== APP BAR ==================
// // // //           AppBar(
// // // //             title: const Text('Seller Profile'),
// // // //             backgroundColor: primaryColor,
// // // //             foregroundColor: Colors.white,
// // // //             leading: const Icon(Icons.arrow_back),
// // // //             actions: [
// // // //               InkWell(
// // // //                 onTap: () {
// // // //                   Navigator.push(
// // // //                     context,
// // // //                     MaterialPageRoute(
// // // //                       builder: (context) => const BuyerProfilePage(),
// // // //                     ),
// // // //                   );
// // // //                 },
// // // //                 child: Container(
// // // //                   margin: const EdgeInsets.only(right: 10),
// // // //                   padding: const EdgeInsets.symmetric(
// // // //                     horizontal: 12,
// // // //                     vertical: 8,
// // // //                   ),
// // // //                   decoration: BoxDecoration(
// // // //                     color: primaryColor,
// // // //                     borderRadius: BorderRadius.circular(20),
// // // //                   ),
// // // //                   child: Row(
// // // //                     children: const [
// // // //                       Icon(Icons.switch_account, color: Colors.white, size: 18),
// // // //                       SizedBox(width: 6),
// // // //                       Text(
// // // //                         'Switch to Buyer',
// // // //                         style: TextStyle(
// // // //                           color: Colors.white,
// // // //                           fontSize: 12,
// // // //                           fontWeight: FontWeight.w600,
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //
// // // //           const SizedBox(height: 20),
// // // //
// // // //           // ================== PROFILE ==================
// // // //           CircleAvatar(
// // // //             radius: 45,
// // // //             backgroundColor: primaryColor,
// // // //             backgroundImage: sellerData['profileImage']!.isNotEmpty
// // // //                 ? FileImage(File(sellerData['profileImage']!))
// // // //                 : null,
// // // //             child: sellerData['profileImage']!.isEmpty
// // // //                 ? Text(
// // // //                     sellerData['name']!.isNotEmpty
// // // //                         ? sellerData['name']![0].toUpperCase()
// // // //                         : 'RK',
// // // //                     style: const TextStyle(color: Colors.white, fontSize: 22),
// // // //                   )
// // // //                 : null,
// // // //           ),
// // // //
// // // //           const SizedBox(height: 10),
// // // //           Row(
// // // //             mainAxisAlignment: MainAxisAlignment.center,
// // // //             children: [
// // // //               Text(
// // // //                 sellerData['name'] ?? 'Raj Kumar',
// // // //                 style: const TextStyle(
// // // //                   fontSize: 18,
// // // //                   fontWeight: FontWeight.bold,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 5),
// // // //               Icon(Icons.verified, color: primaryColor, size: 18),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 4),
// // // //           Text(
// // // //             'Seller ID: ${sellerData['sellerId'] ?? 'FLYHUBS001'}',
// // // //             style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
// // // //           ),
// // // //           const SizedBox(height: 4),
// // // //           Text(
// // // //             '${sellerData['role'] ?? 'Drone Seller'} · ${sellerData['location'] ?? 'Chennai, Tamil Nadu'}',
// // // //             style: TextStyle(fontSize: 12, color: Colors.grey[700]),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Product Status"),
// // // //           const Divider(),
// // // //           buildListTile(
// // // //             Icons.shopping_cart_outlined,
// // // //             "Sold Products",
// // // //             const SoldProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.cancel_outlined,
// // // //             "Rejected Products",
// // // //             const RejectedProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.pending_actions_outlined,
// // // //             "Pending Products",
// // // //             const PendingProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.verified_outlined,
// // // //             "Approval Products",
// // // //             const ApprovalProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.keyboard_return_outlined,
// // // //             "Return Products",
// // // //             const ReturnedProductsPage(),
// // // //           ),
// // // //
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Seller Dashboard"),
// // // //           const Divider(),
// // // //           buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
// // // //           buildAddRow("Add Drone (Rental)", openAddDroneRentalForm: true),
// // // //           buildAddRow("Add Jobs", openAddJobsForm: true),
// // // //           buildAddRow("Add Hire Pilots", openAddHirePilotsForm: true),
// // // //           buildAddRow("Add Service", openAddServiceForm: true),
// // // //           buildAddRow("Add Spare Parts", openAddSpareForm: true),
// // // //           buildAddRow("Add Accessories", openAddAccessoryForm: true),
// // // //
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Account Settings"),
// // // //           const Divider(),
// // // //           buildSettingsRow(
// // // //             Icons.notifications_none_outlined,
// // // //             "Notifications",
// // // //             trailing: Transform.scale(
// // // //               scale: 0.8,
// // // //               child: Switch(
// // // //                 value: notificationsEnabled,
// // // //                 activeColor: primaryColor,
// // // //                 onChanged: (value) {
// // // //                   setState(() {
// // // //                     notificationsEnabled = value;
// // // //                   });
// // // //                 },
// // // //               ),
// // // //             ),
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.admin_panel_settings_outlined,
// // // //             "Admin Login",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(builder: (_) => AdminLoginPage()),
// // // //               );
// // // //             },
// // // //           ),
// // // //
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Help & Support"),
// // // //           const Divider(),
// // // //           buildSettingsRow(
// // // //             Icons.help_outline,
// // // //             "Help & Support",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(builder: (context) => HelpAndSupportPage()),
// // // //               );
// // // //             },
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.description_outlined,
// // // //             "Terms & Conditions",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (context) => const TermsAndConditionsPage(),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.privacy_tip_outlined,
// // // //             "Privacy Policy",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (context) => const PrivacyPolicyPage(),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.feedback_outlined,
// // // //             "Send Feedback",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (context) => const FeedbackFormPage(),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //
// // // //           const SizedBox(height: 25),
// // // //           Padding(
// // // //             padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //             child: ElevatedButton.icon(
// // // //               onPressed: () {},
// // // //               icon: const Icon(Icons.logout, color: Colors.white, size: 18),
// // // //               label: const Text(
// // // //                 "Logout",
// // // //                 style: TextStyle(
// // // //                   fontWeight: FontWeight.bold,
// // // //                   color: Colors.white,
// // // //                   fontSize: 14,
// // // //                 ),
// // // //               ),
// // // //               style: ElevatedButton.styleFrom(
// // // //                 backgroundColor: primaryColor,
// // // //                 minimumSize: const Size(double.infinity, 45),
// // // //                 shape: RoundedRectangleBorder(
// // // //                   borderRadius: BorderRadius.circular(10),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 12),
// // // //           const Text(
// // // //             "Version 1.0.0",
// // // //             style: TextStyle(fontSize: 12, color: Colors.grey),
// // // //           ),
// // // //           const SizedBox(height: 20),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   // =================== REUSABLE WIDGETS ===================
// // // //   Widget _buildSectionTitle(String title) {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //       child: Align(
// // // //         alignment: Alignment.centerLeft,
// // // //         child: Text(
// // // //           title,
// // // //           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget buildListTile(IconData icon, String title, Widget page) {
// // // //     return ListTile(
// // // //       leading: Icon(icon, color: primaryColor),
// // // //       title: Text(title),
// // // //       onTap: () =>
// // // //           Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
// // // //     );
// // // //   }
// // // //
// // // //   Widget buildAddRow(
// // // //     String title, {
// // // //     bool openAddDroneForm = false,
// // // //     bool openAddSpareForm = false,
// // // //     bool openAddAccessoryForm = false,
// // // //     bool openAddServiceForm = false,
// // // //     bool openAddHirePilotsForm = false,
// // // //     bool openAddDroneRentalForm = false,
// // // //     bool openAddJobsForm = false,
// // // //   }) {
// // // //     return ListTile(
// // // //       leading: Icon(Icons.add_circle_outline, color: primaryColor),
// // // //       title: Text(title),
// // // //       onTap: () {
// // // //         if (openAddDroneForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddDroneForm()),
// // // //           );
// // // //         } else if (openAddSpareForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddSparePartForm()),
// // // //           );
// // // //         } else if (openAddDroneRentalForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
// // // //           );
// // // //         } else if (openAddAccessoryForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddAccessoryForm()),
// // // //           );
// // // //         } else if (openAddHirePilotsForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddHirePilotForm()),
// // // //           );
// // // //         } else if (openAddJobsForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddJobForm()),
// // // //           );
// // // //         } else if (openAddServiceForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddServiceForm()),
// // // //           );
// // // //         }
// // // //       },
// // // //     );
// // // //   }
// // // //
// // // //   Widget buildSettingsRow(
// // // //     IconData icon,
// // // //     String label, {
// // // //     Widget? trailing,
// // // //     VoidCallback? onTap,
// // // //   }) {
// // // //     return ListTile(
// // // //       leading: Icon(icon, color: primaryColor),
// // // //       title: Text(label),
// // // //       trailing: trailing,
// // // //       onTap: onTap,
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       body: IndexedStack(index: _selectedIndex, children: _screens),
// // // //       bottomNavigationBar: BottomNavigationBar(
// // // //         elevation: 20,
// // // //         backgroundColor: Colors.white,
// // // //         currentIndex: _selectedIndex,
// // // //         onTap: _onItemTapped,
// // // //         type: BottomNavigationBarType.fixed,
// // // //         selectedItemColor: primaryColor,
// // // //         unselectedItemColor: Colors.grey,
// // // //         items: const [
// // // //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.shopping_bag),
// // // //             label: 'Market',
// // // //           ),
// // // //           BottomNavigationBarItem(icon: Icon(Icons.person_pin), label: 'Pilot'),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.car_rental),
// // // //             label: 'Rentals',
// // // //           ),
// // // //           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // // import 'dart:io';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:graphql_flutter/graphql_flutter.dart';
// // // //
// // // // // 🔸 Core pages
// // // // import './BuyerProfilePage.dart';
// // // //
// // // // // 🔸 Product Status Pages
// // // // import '../../Sold_Product_Page.dart';
// // // // import '../../Rejected_Product_Page.dart';
// // // // import '../../Pending_Product_Page.dart';
// // // // import '../../Approval_Product_Page.dart';
// // // // import '../../Return_Product_Page.dart';
// // // //
// // // // // 🔸 Add Product Pages
// // // // import '../../add_drone_form.dart';
// // // // import '../../add_spare_parts.dart';
// // // // import '../../add_accessories_form.dart';
// // // // import '../../add_service_form.dart';
// // // // import '../../add_hire_pilots_form.dart';
// // // // import '../../drone_rental_form.dart';
// // // // import '../../add_job_form.dart';
// // // //
// // // // // 🔸 Settings Pages
// // // // import 'package:flyhub/Help_Support_Page.dart';
// // // // import 'package:flyhub/PrivacyPolicy.dart';
// // // // import 'package:flyhub/Terms_Conditions.dart';
// // // // import '../../feedback_form.dart';
// // // // import './admin_login.dart';
// // // //
// // // // // 🔸 Bottom Pages
// // // // import './MarketPage.dart';
// // // // import './PilotPage.dart';
// // // // import './RentalsPage.dart';
// // // // import './homescreen.dart';
// // // //
// // // // class SellerPage extends StatefulWidget {
// // // //   final int selectedIndex;
// // // //   final String customId; // Pass seller customId to fetch data
// // // //   const SellerPage({this.selectedIndex = 0, required this.customId, super.key});
// // // //
// // // //   @override
// // // //   State<SellerPage> createState() => _SellerPageState();
// // // // }
// // // //
// // // // class _SellerPageState extends State<SellerPage> {
// // // //   int _selectedIndex = 0;
// // // //   bool notificationsEnabled = true;
// // // //
// // // //   final Color primaryColor = const Color(0xFF1A0A5B);
// // // //
// // // //   Map<String, String> sellerData = {
// // // //     'name': '',
// // // //     'sellerId': '',
// // // //     'address': '',
// // // //     'role': 'Seller',
// // // //   };
// // // //
// // // //   bool loading = true;
// // // //   late GraphQLClient client;
// // // //   final String backendUrl = "http://192.168.1.110:5001/graphql";
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _selectedIndex = widget.selectedIndex;
// // // //
// // // //     final HttpLink httpLink = HttpLink(backendUrl);
// // // //     client = GraphQLClient(
// // // //       link: httpLink,
// // // //       cache: GraphQLCache(store: HiveStore()),
// // // //     );
// // // //
// // // //     _fetchSellerDetails();
// // // //   }
// // // //
// // // //   void _onItemTapped(int index) {
// // // //     setState(() => _selectedIndex = index);
// // // //   }
// // // //
// // // //   Future<void> _fetchSellerDetails() async {
// // // //     const String query = r'''
// // // //       query GetSeller($customId: String!) {
// // // //         getSellerById(customId: $customId) {
// // // //           customId
// // // //           name
// // // //           address
// // // //         }
// // // //       }
// // // //     ''';
// // // //
// // // //     final result = await client.query(
// // // //       QueryOptions(
// // // //         document: gql(query),
// // // //         variables: {"customId": widget.customId},
// // // //         fetchPolicy: FetchPolicy.networkOnly,
// // // //       ),
// // // //     );
// // // //
// // // //     if (result.hasException) {
// // // //       ScaffoldMessenger.of(context).showSnackBar(
// // // //         SnackBar(content: Text("❌ ${result.exception.toString()}")),
// // // //       );
// // // //       setState(() => loading = false);
// // // //       return;
// // // //     }
// // // //
// // // //     final data = result.data?['getSellerById'];
// // // //
// // // //     setState(() {
// // // //       sellerData['name'] = data?['name'] ?? '';
// // // //       sellerData['sellerId'] = data?['customId'] ?? '';
// // // //       sellerData['address'] = data?['address'] ?? '';
// // // //       loading = false;
// // // //     });
// // // //   }
// // // //
// // // //   Widget buildProfilePage() {
// // // //     if (loading) return const Center(child: CircularProgressIndicator());
// // // //
// // // //     return SingleChildScrollView(
// // // //       padding: const EdgeInsets.symmetric(vertical: 20),
// // // //       child: Column(
// // // //         children: [
// // // //           AppBar(
// // // //             title: const Text('Seller Profile'),
// // // //             backgroundColor: primaryColor,
// // // //             foregroundColor: Colors.white,
// // // //             leading: const Icon(Icons.arrow_back),
// // // //             actions: [
// // // //               InkWell(
// // // //                 onTap: () {
// // // //                   Navigator.push(
// // // //                     context,
// // // //                     MaterialPageRoute(
// // // //                       builder: (context) => const BuyerProfilePage(),
// // // //                     ),
// // // //                   );
// // // //                 },
// // // //                 child: Container(
// // // //                   margin: const EdgeInsets.only(right: 10),
// // // //                   padding: const EdgeInsets.symmetric(
// // // //                     horizontal: 12,
// // // //                     vertical: 8,
// // // //                   ),
// // // //                   decoration: BoxDecoration(
// // // //                     color: primaryColor,
// // // //                     borderRadius: BorderRadius.circular(20),
// // // //                   ),
// // // //                   child: Row(
// // // //                     children: const [
// // // //                       Icon(Icons.switch_account, color: Colors.white, size: 18),
// // // //                       SizedBox(width: 6),
// // // //                       Text(
// // // //                         'Switch to Buyer',
// // // //                         style: TextStyle(
// // // //                           color: Colors.white,
// // // //                           fontSize: 12,
// // // //                           fontWeight: FontWeight.w600,
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 20),
// // // //           CircleAvatar(
// // // //             radius: 45,
// // // //             backgroundColor: primaryColor,
// // // //             child: Text(
// // // //               (sellerData['name']?.isNotEmpty ?? false)
// // // //                   ? sellerData['name']![0].toUpperCase()
// // // //                   : 'S',
// // // //               style: const TextStyle(color: Colors.white, fontSize: 22),
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 10),
// // // //           Row(
// // // //             mainAxisAlignment: MainAxisAlignment.center,
// // // //             children: [
// // // //               Text(
// // // //                 sellerData['name'] ?? 'Seller Name',
// // // //                 style: const TextStyle(
// // // //                   fontSize: 18,
// // // //                   fontWeight: FontWeight.bold,
// // // //                 ),
// // // //               ),
// // // //               const SizedBox(width: 5),
// // // //               Icon(Icons.verified, color: primaryColor, size: 18),
// // // //             ],
// // // //           ),
// // // //           const SizedBox(height: 4),
// // // //           Text(
// // // //             'Seller ID: ${sellerData['sellerId'] ?? 'FLYHUBS001'}',
// // // //             style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
// // // //           ),
// // // //           const SizedBox(height: 4),
// // // //           Text(
// // // //             '${sellerData['role']} · ${sellerData['address'] ?? 'Chennai, TN'}',
// // // //             style: TextStyle(fontSize: 12, color: Colors.grey[700]),
// // // //           ),
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Product Status"),
// // // //           const Divider(),
// // // //           buildListTile(
// // // //             Icons.shopping_cart_outlined,
// // // //             "Sold Products",
// // // //             const SoldProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.cancel_outlined,
// // // //             "Rejected Products",
// // // //             const RejectedProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.pending_actions_outlined,
// // // //             "Pending Products",
// // // //             const PendingProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.verified_outlined,
// // // //             "Approval Products",
// // // //             const ApprovalProductsPage(),
// // // //           ),
// // // //           buildListTile(
// // // //             Icons.keyboard_return_outlined,
// // // //             "Return Products",
// // // //             const ReturnedProductsPage(),
// // // //           ),
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Seller Dashboard"),
// // // //           const Divider(),
// // // //           buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
// // // //           buildAddRow("Add Drone (Rental)", openAddDroneRentalForm: true),
// // // //           buildAddRow("Add Jobs", openAddJobsForm: true),
// // // //           buildAddRow("Add Hire Pilots", openAddHirePilotsForm: true),
// // // //           buildAddRow("Add Service", openAddServiceForm: true),
// // // //           buildAddRow("Add Spare Parts", openAddSpareForm: true),
// // // //           buildAddRow("Add Accessories", openAddAccessoryForm: true),
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Account Settings"),
// // // //           const Divider(),
// // // //           buildSettingsRow(
// // // //             Icons.notifications_none_outlined,
// // // //             "Notifications",
// // // //             trailing: Transform.scale(
// // // //               scale: 0.8,
// // // //               child: Switch(
// // // //                 value: notificationsEnabled,
// // // //                 activeColor: primaryColor,
// // // //                 onChanged: (value) {
// // // //                   setState(() => notificationsEnabled = value);
// // // //                 },
// // // //               ),
// // // //             ),
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.admin_panel_settings_outlined,
// // // //             "Admin Login",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(builder: (_) => AdminLoginPage()),
// // // //               );
// // // //             },
// // // //           ),
// // // //           const SizedBox(height: 25),
// // // //           _buildSectionTitle("Help & Support"),
// // // //           const Divider(),
// // // //           buildSettingsRow(
// // // //             Icons.help_outline,
// // // //             "Help & Support",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(builder: (context) => HelpAndSupportPage()),
// // // //               );
// // // //             },
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.description_outlined,
// // // //             "Terms & Conditions",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (context) => const TermsAndConditionsPage(),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.privacy_tip_outlined,
// // // //             "Privacy Policy",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (context) => const PrivacyPolicyPage(),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //           buildSettingsRow(
// // // //             Icons.feedback_outlined,
// // // //             "Send Feedback",
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (context) => const FeedbackFormPage(),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //           const SizedBox(height: 25),
// // // //           Padding(
// // // //             padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //             child: ElevatedButton.icon(
// // // //               onPressed: () => Navigator.pop(context),
// // // //               icon: const Icon(Icons.logout, color: Colors.white, size: 18),
// // // //               label: const Text(
// // // //                 "Logout",
// // // //                 style: TextStyle(
// // // //                   fontWeight: FontWeight.bold,
// // // //                   color: Colors.white,
// // // //                   fontSize: 14,
// // // //                 ),
// // // //               ),
// // // //               style: ElevatedButton.styleFrom(
// // // //                 backgroundColor: primaryColor,
// // // //                 minimumSize: const Size(double.infinity, 45),
// // // //                 shape: RoundedRectangleBorder(
// // // //                   borderRadius: BorderRadius.circular(10),
// // // //                 ),
// // // //               ),
// // // //             ),
// // // //           ),
// // // //           const SizedBox(height: 12),
// // // //           const Text(
// // // //             "Version 1.0.0",
// // // //             style: TextStyle(fontSize: 12, color: Colors.grey),
// // // //           ),
// // // //           const SizedBox(height: 20),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget _buildSectionTitle(String title) {
// // // //     return Padding(
// // // //       padding: const EdgeInsets.symmetric(horizontal: 16),
// // // //       child: Align(
// // // //         alignment: Alignment.centerLeft,
// // // //         child: Text(
// // // //           title,
// // // //           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   Widget buildListTile(IconData icon, String title, Widget page) {
// // // //     return ListTile(
// // // //       leading: Icon(icon, color: primaryColor),
// // // //       title: Text(title),
// // // //       onTap: () =>
// // // //           Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
// // // //     );
// // // //   }
// // // //
// // // //   Widget buildAddRow(
// // // //     String title, {
// // // //     bool openAddDroneForm = false,
// // // //     bool openAddSpareForm = false,
// // // //     bool openAddAccessoryForm = false,
// // // //     bool openAddServiceForm = false,
// // // //     bool openAddHirePilotsForm = false,
// // // //     bool openAddDroneRentalForm = false,
// // // //     bool openAddJobsForm = false,
// // // //   }) {
// // // //     return ListTile(
// // // //       leading: Icon(Icons.add_circle_outline, color: primaryColor),
// // // //       title: Text(title),
// // // //       onTap: () {
// // // //         if (openAddDroneForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddDroneForm()),
// // // //           );
// // // //         } else if (openAddSpareForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddSparePartForm()),
// // // //           );
// // // //         } else if (openAddDroneRentalForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
// // // //           );
// // // //         } else if (openAddAccessoryForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddAccessoryForm()),
// // // //           );
// // // //         } else if (openAddHirePilotsForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddHirePilotForm()),
// // // //           );
// // // //         } else if (openAddJobsForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddJobForm()),
// // // //           );
// // // //         } else if (openAddServiceForm) {
// // // //           Navigator.push(
// // // //             context,
// // // //             MaterialPageRoute(builder: (_) => AddServiceForm()),
// // // //           );
// // // //         }
// // // //       },
// // // //     );
// // // //   }
// // // //
// // // //   Widget buildSettingsRow(
// // // //     IconData icon,
// // // //     String label, {
// // // //     Widget? trailing,
// // // //     VoidCallback? onTap,
// // // //   }) {
// // // //     return ListTile(
// // // //       leading: Icon(icon, color: primaryColor),
// // // //       title: Text(label),
// // // //       trailing: trailing,
// // // //       onTap: onTap,
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       body: IndexedStack(
// // // //         index: _selectedIndex,
// // // //         children: [
// // // //           HomeScreen(),
// // // //           MarketPage(),
// // // //           PilotPage(),
// // // //           RentalsPage(),
// // // //           buildProfilePage(), // rebuilt dynamically
// // // //         ],
// // // //       ),
// // // //       bottomNavigationBar: BottomNavigationBar(
// // // //         elevation: 20,
// // // //         backgroundColor: Colors.white,
// // // //         currentIndex: _selectedIndex,
// // // //         onTap: _onItemTapped,
// // // //         type: BottomNavigationBarType.fixed,
// // // //         selectedItemColor: primaryColor,
// // // //         unselectedItemColor: Colors.grey,
// // // //         items: const [
// // // //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.shopping_bag),
// // // //             label: 'Market',
// // // //           ),
// // // //           BottomNavigationBarItem(icon: Icon(Icons.person_pin), label: 'Pilot'),
// // // //           BottomNavigationBarItem(
// // // //             icon: Icon(Icons.car_rental),
// // // //             label: 'Rentals',
// // // //           ),
// // // //           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'dart:io';
// // // import 'package:flutter/material.dart';
// // // import 'package:graphql_flutter/graphql_flutter.dart';
// // //
// // // // Core pages
// // // import './BuyerProfilePage.dart';
// // //
// // // // Product Status Pages
// // // import '../../Sold_Product_Page.dart';
// // // import '../../Rejected_Product_Page.dart';
// // // import '../../Pending_Product_Page.dart';
// // // import '../../Approval_Product_Page.dart';
// // // import '../../Return_Product_Page.dart';
// // //
// // // // Add Product Pages
// // // import '../../add_drone_form.dart';
// // // import '../../add_spare_parts.dart';
// // // import '../../add_accessories_form.dart';
// // // import '../../add_service_form.dart';
// // // import '../../add_hire_pilots_form.dart';
// // // import '../../drone_rental_form.dart';
// // // import '../../add_job_form.dart';
// // //
// // // // Settings Pages
// // // import 'package:flyhub/Help_Support_Page.dart';
// // // import 'package:flyhub/PrivacyPolicy.dart';
// // // import 'package:flyhub/Terms_Conditions.dart';
// // // import '../../feedback_form.dart';
// // // import './admin_login.dart';
// // //
// // // // Bottom Pages
// // // import './MarketPage.dart';
// // // import './PilotPage.dart';
// // // import './RentalsPage.dart';
// // // import './homescreen.dart';
// // //
// // // class SellerPage extends StatefulWidget {
// // //   final int selectedIndex;
// // //   final String customId;
// // //
// // //   const SellerPage({this.selectedIndex = 0, required this.customId, super.key});
// // //
// // //   @override
// // //   State<SellerPage> createState() => _SellerPageState();
// // // }
// // //
// // // class _SellerPageState extends State<SellerPage> {
// // //   int _selectedIndex = 0;
// // //   bool notificationsEnabled = true;
// // //
// // //   final Color primaryColor = const Color(0xFF1A0A5B);
// // //
// // //   Map<String, String> sellerData = {
// // //     'name': '',
// // //     'sellerId': '',
// // //     'address': '',
// // //     'role': 'Seller',
// // //   };
// // //
// // //   bool loading = true;
// // //   late GraphQLClient client;
// // //   final String backendUrl =
// // //       "http://192.168.1.110:5001/graphql"; // Update to your backend IP/URL
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _selectedIndex = widget.selectedIndex;
// // //
// // //     final HttpLink httpLink = HttpLink(backendUrl);
// // //     client = GraphQLClient(
// // //       link: httpLink,
// // //       cache: GraphQLCache(store: HiveStore()),
// // //     );
// // //
// // //     _fetchSellerDetails();
// // //   }
// // //
// // //   void _onItemTapped(int index) {
// // //     setState(() => _selectedIndex = index);
// // //   }
// // //
// // //   Future<void> _fetchSellerDetails() async {
// // //     const String query = r'''
// // //       query GetSeller($customId: ID!) {
// // //         getSeller(customId: $customId) {
// // //           customId
// // //           name
// // //           address
// // //         }
// // //       }
// // //     ''';
// // //
// // //     final result = await client.query(
// // //       QueryOptions(
// // //         document: gql(query),
// // //         variables: {"customId": widget.customId},
// // //         fetchPolicy: FetchPolicy.networkOnly,
// // //       ),
// // //     );
// // //
// // //     if (result.hasException) {
// // //       ScaffoldMessenger.of(context).showSnackBar(
// // //         SnackBar(content: Text("❌ ${result.exception.toString()}")),
// // //       );
// // //       setState(() => loading = false);
// // //       return;
// // //     }
// // //
// // //     final data = result.data?['getSeller'];
// // //
// // //     setState(() {
// // //       sellerData['name'] = data?['name'] ?? '';
// // //       sellerData['sellerId'] = data?['customId'] ?? '';
// // //       sellerData['address'] = data?['address'] ?? '';
// // //       loading = false;
// // //     });
// // //   }
// // //
// // //   Widget buildProfilePage() {
// // //     if (loading) return const Center(child: CircularProgressIndicator());
// // //
// // //     return SingleChildScrollView(
// // //       padding: const EdgeInsets.symmetric(vertical: 20),
// // //       child: Column(
// // //         children: [
// // //           AppBar(
// // //             title: const Text('Seller Profile'),
// // //             backgroundColor: primaryColor,
// // //             foregroundColor: Colors.white,
// // //             leading: const Icon(Icons.arrow_back),
// // //             actions: [
// // //               InkWell(
// // //                 onTap: () {
// // //                   Navigator.push(
// // //                     context,
// // //                     MaterialPageRoute(
// // //                       builder: (context) => const BuyerProfilePage(),
// // //                     ),
// // //                   );
// // //                 },
// // //                 child: Container(
// // //                   margin: const EdgeInsets.only(right: 10),
// // //                   padding: const EdgeInsets.symmetric(
// // //                     horizontal: 12,
// // //                     vertical: 8,
// // //                   ),
// // //                   decoration: BoxDecoration(
// // //                     color: primaryColor,
// // //                     borderRadius: BorderRadius.circular(20),
// // //                   ),
// // //                   child: Row(
// // //                     children: const [
// // //                       Icon(Icons.switch_account, color: Colors.white, size: 18),
// // //                       SizedBox(width: 6),
// // //                       Text(
// // //                         'Switch to Buyer',
// // //                         style: TextStyle(
// // //                           color: Colors.white,
// // //                           fontSize: 12,
// // //                           fontWeight: FontWeight.w600,
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ),
// // //               ),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 20),
// // //           CircleAvatar(
// // //             radius: 45,
// // //             backgroundColor: primaryColor,
// // //             child: Text(
// // //               (sellerData['name']?.isNotEmpty ?? false)
// // //                   ? sellerData['name']![0].toUpperCase()
// // //                   : 'S',
// // //               style: const TextStyle(color: Colors.white, fontSize: 22),
// // //             ),
// // //           ),
// // //           const SizedBox(height: 10),
// // //           Row(
// // //             mainAxisAlignment: MainAxisAlignment.center,
// // //             children: [
// // //               Text(
// // //                 sellerData['name'] ?? 'Seller Name',
// // //                 style: const TextStyle(
// // //                   fontSize: 18,
// // //                   fontWeight: FontWeight.bold,
// // //                 ),
// // //               ),
// // //               const SizedBox(width: 5),
// // //               Icon(Icons.verified, color: primaryColor, size: 18),
// // //             ],
// // //           ),
// // //           const SizedBox(height: 4),
// // //           Text(
// // //             'Seller ID: ${sellerData['sellerId'] ?? 'FLYHUBS001'}',
// // //             style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
// // //           ),
// // //           const SizedBox(height: 4),
// // //           Text(
// // //             '${sellerData['role']} · ${sellerData['address'] ?? 'Chennai, TN'}',
// // //             style: TextStyle(fontSize: 12, color: Colors.grey[700]),
// // //           ),
// // //           const SizedBox(height: 25),
// // //           _buildSectionTitle("Product Status"),
// // //           const Divider(),
// // //           buildListTile(
// // //             Icons.shopping_cart_outlined,
// // //             "Sold Products",
// // //             const SoldProductsPage(),
// // //           ),
// // //           buildListTile(
// // //             Icons.cancel_outlined,
// // //             "Rejected Products",
// // //             const RejectedProductsPage(),
// // //           ),
// // //           buildListTile(
// // //             Icons.pending_actions_outlined,
// // //             "Pending Products",
// // //             const PendingProductsPage(),
// // //           ),
// // //           buildListTile(
// // //             Icons.verified_outlined,
// // //             "Approval Products",
// // //             const ApprovalProductsPage(),
// // //           ),
// // //           buildListTile(
// // //             Icons.keyboard_return_outlined,
// // //             "Return Products",
// // //             const ReturnedProductsPage(),
// // //           ),
// // //           const SizedBox(height: 25),
// // //           _buildSectionTitle("Seller Dashboard"),
// // //           const Divider(),
// // //           buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
// // //           buildAddRow("Add Drone (Rental)", openAddDroneRentalForm: true),
// // //           buildAddRow("Add Jobs", openAddJobsForm: true),
// // //           buildAddRow("Add Hire Pilots", openAddHirePilotsForm: true),
// // //           buildAddRow("Add Service", openAddServiceForm: true),
// // //           buildAddRow("Add Spare Parts", openAddSpareForm: true),
// // //           buildAddRow("Add Accessories", openAddAccessoryForm: true),
// // //           const SizedBox(height: 25),
// // //           _buildSectionTitle("Account Settings"),
// // //           const Divider(),
// // //           buildSettingsRow(
// // //             Icons.notifications_none_outlined,
// // //             "Notifications",
// // //             trailing: Transform.scale(
// // //               scale: 0.8,
// // //               child: Switch(
// // //                 value: notificationsEnabled,
// // //                 activeColor: primaryColor,
// // //                 onChanged: (value) {
// // //                   setState(() => notificationsEnabled = value);
// // //                 },
// // //               ),
// // //             ),
// // //           ),
// // //           buildSettingsRow(
// // //             Icons.admin_panel_settings_outlined,
// // //             "Admin Login",
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(builder: (_) => AdminLoginPage()),
// // //               );
// // //             },
// // //           ),
// // //           const SizedBox(height: 25),
// // //           _buildSectionTitle("Help & Support"),
// // //           const Divider(),
// // //           buildSettingsRow(
// // //             Icons.help_outline,
// // //             "Help & Support",
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(builder: (context) => HelpAndSupportPage()),
// // //               );
// // //             },
// // //           ),
// // //           buildSettingsRow(
// // //             Icons.description_outlined,
// // //             "Terms & Conditions",
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(
// // //                   builder: (context) => const TermsAndConditionsPage(),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //           buildSettingsRow(
// // //             Icons.privacy_tip_outlined,
// // //             "Privacy Policy",
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(
// // //                   builder: (context) => const PrivacyPolicyPage(),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //           buildSettingsRow(
// // //             Icons.feedback_outlined,
// // //             "Send Feedback",
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(
// // //                   builder: (context) => const FeedbackFormPage(),
// // //                 ),
// // //               );
// // //             },
// // //           ),
// // //           const SizedBox(height: 25),
// // //           Padding(
// // //             padding: const EdgeInsets.symmetric(horizontal: 16),
// // //             child: ElevatedButton.icon(
// // //               onPressed: () => Navigator.pop(context),
// // //               icon: const Icon(Icons.logout, color: Colors.white),
// // //               label: const Text("Logout"),
// // //               style: ElevatedButton.styleFrom(
// // //                 backgroundColor: Colors.red,
// // //                 minimumSize: const Size.fromHeight(50),
// // //               ),
// // //             ),
// // //           ),
// // //           const SizedBox(height: 30),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget _buildSectionTitle(String title) {
// // //     return Align(
// // //       alignment: Alignment.centerLeft,
// // //       child: Padding(
// // //         padding: const EdgeInsets.symmetric(horizontal: 16),
// // //         child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget buildListTile(IconData icon, String title, Widget nextPage) {
// // //     return ListTile(
// // //       leading: Icon(icon, color: primaryColor),
// // //       title: Text(title),
// // //       trailing: const Icon(Icons.arrow_forward_ios),
// // //       onTap: () => Navigator.push(
// // //         context,
// // //         MaterialPageRoute(builder: (context) => nextPage),
// // //       ),
// // //     );
// // //   }
// // //
// // //   Widget buildAddRow(
// // //     String label, {
// // //     bool openAddDroneForm = false,
// // //     bool openAddDroneRentalForm = false,
// // //     bool openAddHirePilotsForm = false,
// // //     bool openAddJobsForm = false,
// // //     bool openAddServiceForm = false,
// // //     bool openAddSpareForm = false,
// // //     bool openAddAccessoryForm = false,
// // //   }) {
// // //     return ListTile(
// // //       leading: Icon(Icons.add_box_outlined, color: primaryColor),
// // //       title: Text(label),
// // //       trailing: const Icon(Icons.arrow_forward_ios),
// // //       onTap: () {
// // //         if (openAddDroneForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddDroneForm()),
// // //           );
// // //         } else if (openAddDroneRentalForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
// // //           );
// // //         } else if (openAddHirePilotsForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddHirePilotForm()),
// // //           );
// // //         } else if (openAddJobsForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddJobForm()),
// // //           );
// // //         } else if (openAddServiceForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddServiceForm()),
// // //           );
// // //         } else if (openAddSpareForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddSparePartForm()),
// // //           );
// // //         } else if (openAddAccessoryForm) {
// // //           Navigator.push(
// // //             context,
// // //             MaterialPageRoute(builder: (_) => AddAccessoryForm()),
// // //           );
// // //         }
// // //       },
// // //     );
// // //   }
// // //
// // //   Widget buildSettingsRow(
// // //     IconData icon,
// // //     String label, {
// // //     Widget? page,
// // //     VoidCallback? onTap,
// // //     Widget? trailing,
// // //   }) {
// // //     return ListTile(
// // //       leading: Icon(icon, color: primaryColor),
// // //       title: Text(label),
// // //       trailing: trailing ?? const Icon(Icons.arrow_forward_ios),
// // //       onTap:
// // //           onTap ??
// // //           () =>
// // //               Navigator.push(context, MaterialPageRoute(builder: (_) => page!)),
// // //     );
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final List<Widget> pages = [
// // //       HomeScreen(),
// // //       MarketPage(),
// // //       PilotPage(),
// // //       RentalsPage(),
// // //       buildProfilePage(),
// // //     ];
// // //
// // //     return Scaffold(
// // //       body: pages[_selectedIndex],
// // //       bottomNavigationBar: BottomNavigationBar(
// // //         items: const [
// // //           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
// // //           BottomNavigationBarItem(
// // //             icon: Icon(Icons.shopping_bag),
// // //             label: "Market",
// // //           ),
// // //           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Pilots"),
// // //           BottomNavigationBarItem(icon: Icon(Icons.event), label: "Rentals"),
// // //           BottomNavigationBarItem(
// // //             icon: Icon(Icons.account_circle),
// // //             label: "Profile",
// // //           ),
// // //         ],
// // //         currentIndex: _selectedIndex,
// // //         selectedItemColor: primaryColor,
// // //         onTap: _onItemTapped,
// // //       ),
// // //     );
// // //   }
// // // }
// //
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
//
// // Core pages
// import './BuyerProfilePage.dart';
//
// // Product Status Pages
// import '../../Sold_Product_Page.dart';
// import '../../Rejected_Product_Page.dart';
// import '../../Pending_Product_Page.dart';
// import '../../Approval_Product_Page.dart';
// import '../../Return_Product_Page.dart';
//
// // Add Product Pages
// import '../../add_drone_form.dart';
// import '../../add_spare_parts.dart';
// import '../../add_accessories_form.dart';
// import '../../add_service_form.dart';
// import '../../add_hire_pilots_form.dart';
// import '../../drone_rental_form.dart';
// import '../../add_job_form.dart';
//
// // Settings Pages
// import 'package:flyhub/Help_Support_Page.dart';
// import 'package:flyhub/PrivacyPolicy.dart';
// import 'package:flyhub/Terms_Conditions.dart';
// import '../../feedback_form.dart';
// import './admin_login.dart';
//
// // Bottom Pages
// import './MarketPage.dart';
// import './PilotPage.dart';
// import './RentalsPage.dart';
// import './homescreen.dart';
//
// class SellerPage extends StatefulWidget {
//   final int selectedIndex;
//   final String customId;
//
//   const SellerPage({this.selectedIndex = 0, required this.customId, super.key});
//
//   @override
//   State<SellerPage> createState() => _SellerPageState();
// }
//
// class _SellerPageState extends State<SellerPage> {
//   int _selectedIndex = 0;
//   bool notificationsEnabled = true;
//
//   final Color primaryColor = const Color(0xFF1A0A5B);
//
//   Map<String, String> sellerData = {
//     'customId': '',
//     'name': '',
//     'address': '',
//     'role': 'Seller', // Default role
//   };
//
//   bool loading = true;
//   late GraphQLClient client;
//   final String backendUrl = "http://192.168.1.110:5001/graphql";
//
//   @override
//   void initState() {
//     super.initState();
//     _selectedIndex = widget.selectedIndex;
//
//     final HttpLink httpLink = HttpLink(backendUrl);
//     client = GraphQLClient(
//       link: httpLink,
//       cache: GraphQLCache(store: HiveStore()),
//     );
//
//     _fetchSellerDetails();
//   }
//
//   void _onItemTapped(int index) {
//     setState(() => _selectedIndex = index);
//   }
//
//   Future<void> _fetchSellerDetails() async {
//     const String query = r'''
//       query GetSeller($customId: ID!) {
//         getSeller(customId: $customId) {
//           customId
//           name
//           address
//         }
//       }
//     ''';
//
//     final result = await client.query(
//       QueryOptions(
//         document: gql(query),
//         variables: {"customId": widget.customId},
//         fetchPolicy: FetchPolicy.networkOnly,
//       ),
//     );
//
//     if (result.hasException) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("❌ ${result.exception.toString()}")),
//       );
//       setState(() => loading = false);
//       return;
//     }
//
//     final data = result.data?['getSeller'];
//
//     setState(() {
//       sellerData['customId'] = data?['customId'] ?? '';
//       sellerData['name'] = data?['name'] ?? '';
//       sellerData['address'] = data?['address'] ?? '';
//       loading = false;
//     });
//   }
//
//   Widget buildProfilePage() {
//     if (loading) return const Center(child: CircularProgressIndicator());
//
//     return SingleChildScrollView(
//       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//       child: Column(
//         children: [
//           AppBar(
//             title: const Text('Seller Profile'),
//             backgroundColor: primaryColor,
//             foregroundColor: Colors.white,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back),
//               onPressed: () => Navigator.pop(context),
//             ),
//             actions: [
//               InkWell(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const BuyerProfilePage(),
//                     ),
//                   );
//                 },
//                 child: Container(
//                   margin: const EdgeInsets.only(right: 10),
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                     vertical: 8,
//                   ),
//                   decoration: BoxDecoration(
//                     color: primaryColor,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Row(
//                     children: const [
//                       Icon(Icons.switch_account, color: Colors.white, size: 18),
//                       SizedBox(width: 6),
//                       Text(
//                         'Switch to Buyer',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 12,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 20),
//
//           CircleAvatar(
//             radius: 45,
//             backgroundColor: primaryColor,
//             child: Text(
//               (sellerData['name']?.isNotEmpty ?? false)
//                   ? sellerData['name']![0].toUpperCase()
//                   : 'S',
//               style: const TextStyle(color: Colors.white, fontSize: 22),
//             ),
//           ),
//
//           const SizedBox(height: 12),
//
//           Text(
//             sellerData['name'] ?? 'Seller Name',
//             style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//
//           const SizedBox(height: 6),
//
//           Text(
//             "Seller ID: ${sellerData['customId'] ?? 'FLYHUBS001'}",
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//           ),
//
//           const SizedBox(height: 6),
//
//           Text(
//             '${sellerData['role']} · ${sellerData['address'] ?? 'Chennai, TN'}',
//             style: TextStyle(fontSize: 14, color: Colors.grey[700]),
//           ),
//
//           const SizedBox(height: 30),
//
//           _buildSectionTitle("Product Status"),
//           const Divider(),
//           buildListTile(
//             Icons.shopping_cart_outlined,
//             "Sold Products",
//             const SoldProductsPage(),
//           ),
//           buildListTile(
//             Icons.cancel_outlined,
//             "Rejected Products",
//             const RejectedProductsPage(),
//           ),
//           buildListTile(
//             Icons.pending_actions_outlined,
//             "Pending Products",
//             const PendingProductsPage(),
//           ),
//           buildListTile(
//             Icons.verified_outlined,
//             "Approval Products",
//             const ApprovalProductsPage(),
//           ),
//           buildListTile(
//             Icons.keyboard_return_outlined,
//             "Return Products",
//             const ReturnedProductsPage(),
//           ),
//
//           const SizedBox(height: 30),
//
//           _buildSectionTitle("Seller Dashboard"),
//           const Divider(),
//           buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
//           buildAddRow("Add Drone (Rental)", openAddDroneRentalForm: true),
//           buildAddRow("Add Jobs", openAddJobsForm: true),
//           buildAddRow("Add Hire Pilots", openAddHirePilotsForm: true),
//           buildAddRow("Add Service", openAddServiceForm: true),
//           buildAddRow("Add Spare Parts", openAddSpareForm: true),
//           buildAddRow("Add Accessories", openAddAccessoryForm: true),
//
//           const SizedBox(height: 30),
//
//           _buildSectionTitle("Account Settings"),
//           const Divider(),
//           buildSettingsRow(
//             Icons.notifications_none_outlined,
//             "Notifications",
//             trailing: Transform.scale(
//               scale: 0.8,
//               child: Switch(
//                 value: notificationsEnabled,
//                 activeColor: primaryColor,
//                 onChanged: (value) {
//                   setState(() => notificationsEnabled = value);
//                 },
//               ),
//             ),
//           ),
//           buildSettingsRow(
//             Icons.admin_panel_settings_outlined,
//             "Admin Login",
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => AdminLoginPage()),
//               );
//             },
//           ),
//
//           const SizedBox(height: 30),
//
//           _buildSectionTitle("Help & Support"),
//           const Divider(),
//           buildSettingsRow(
//             Icons.help_outline,
//             "Help & Support",
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => HelpAndSupportPage()),
//               );
//             },
//           ),
//           buildSettingsRow(
//             Icons.description_outlined,
//             "Terms & Conditions",
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const TermsAndConditionsPage(),
//                 ),
//               );
//             },
//           ),
//           buildSettingsRow(
//             Icons.privacy_tip_outlined,
//             "Privacy Policy",
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const PrivacyPolicyPage(),
//                 ),
//               );
//             },
//           ),
//           buildSettingsRow(
//             Icons.feedback_outlined,
//             "Send Feedback",
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const FeedbackFormPage(),
//                 ),
//               );
//             },
//           ),
//
//           const SizedBox(height: 30),
//
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: ElevatedButton.icon(
//               onPressed: () => Navigator.pop(context),
//               icon: const Icon(Icons.logout, color: Colors.white),
//               label: const Text("Logout"),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//                 minimumSize: const Size.fromHeight(50),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 30),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildSectionTitle(String title) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 0),
//         child: Text(
//           title,
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//         ),
//       ),
//     );
//   }
//
//   Widget buildListTile(IconData icon, String title, Widget nextPage) {
//     return ListTile(
//       leading: Icon(icon, color: primaryColor),
//       title: Text(title),
//       trailing: const Icon(Icons.arrow_forward_ios),
//       onTap: () => Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => nextPage),
//       ),
//     );
//   }
//
//   Widget buildAddRow(
//     String label, {
//     bool openAddDroneForm = false,
//     bool openAddDroneRentalForm = false,
//     bool openAddHirePilotsForm = false,
//     bool openAddJobsForm = false,
//     bool openAddServiceForm = false,
//     bool openAddSpareForm = false,
//     bool openAddAccessoryForm = false,
//   }) {
//     return ListTile(
//       leading: Icon(Icons.add_box_outlined, color: primaryColor),
//       title: Text(label),
//       trailing: const Icon(Icons.arrow_forward_ios),
//       onTap: () {
//         if (openAddDroneForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddDroneForm()),
//           );
//         } else if (openAddDroneRentalForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
//           );
//         } else if (openAddHirePilotsForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddHirePilotForm()),
//           );
//         } else if (openAddJobsForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddJobForm()),
//           );
//         } else if (openAddServiceForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddServiceForm()),
//           );
//         } else if (openAddSpareForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddSparePartForm()),
//           );
//         } else if (openAddAccessoryForm) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => AddAccessoryForm()),
//           );
//         }
//       },
//     );
//   }
//
//   Widget buildSettingsRow(
//     IconData icon,
//     String label, {
//     Widget? page,
//     VoidCallback? onTap,
//     Widget? trailing,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: primaryColor),
//       title: Text(label),
//       trailing: trailing ?? const Icon(Icons.arrow_forward_ios),
//       onTap:
//           onTap ??
//           () =>
//               Navigator.push(context, MaterialPageRoute(builder: (_) => page!)),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final List<Widget> pages = [
//       HomeScreen(),
//       MarketPage(),
//       PilotPage(),
//       RentalsPage(),
//       buildProfilePage(),
//     ];
//
//     return Scaffold(
//       body: pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_bag),
//             label: "Market",
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: "Pilots"),
//           BottomNavigationBarItem(icon: Icon(Icons.event), label: "Rentals"),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.account_circle),
//             label: "Profile",
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         selectedItemColor: primaryColor,
//         onTap: _onItemTapped,
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

// Core pages
import './BuyerProfilePage.dart';

// Product Status Pages
import '../../Sold_Product_Page.dart';
import '../../Rejected_Product_Page.dart';
import '../../Pending_Product_Page.dart';
import '../../Approval_Product_Page.dart';
import '../../Return_Product_Page.dart';

// Add Product Pages
import '../../add_drone_form.dart';
import '../../add_spare_parts.dart';
import '../../add_accessories_form.dart';
import '../../add_service_form.dart';
import '../../add_hire_pilots_form.dart';
import '../../drone_rental_form.dart';
import '../../add_job_form.dart';

// Settings Pages
import 'package:flyhub/Help_Support_Page.dart';
import 'package:flyhub/PrivacyPolicy.dart';
import 'package:flyhub/Terms_Conditions.dart';
import '../../feedback_form.dart';
import './admin_login.dart';

// Bottom Pages
import './MarketPage.dart';
import './PilotPage.dart';
import './RentalsPage.dart';
import './homescreen.dart';

class SellerPage extends StatefulWidget {
  final int selectedIndex;
  final String customId;

  const SellerPage({this.selectedIndex = 0, required this.customId, super.key});

  @override
  State<SellerPage> createState() => _SellerPageState();
}

class _SellerPageState extends State<SellerPage> {
  int _selectedIndex = 0;
  bool notificationsEnabled = true;

  final Color primaryColor = const Color(0xFF1A0A5B);

  Map<String, String> sellerData = {
    'customId': '',
    'name': '',
    'address': '',
    'role': 'Seller', // Default role
    'profileImage': '', // Optional: for profile picture
  };

  bool loading = true;
  late GraphQLClient client;
  final String backendUrl = "http://192.168.1.110:5001/graphql";

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;

    final HttpLink httpLink = HttpLink(backendUrl);
    client = GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(store: HiveStore()),
    );

    _fetchSellerDetails();
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  Future<void> _fetchSellerDetails() async {
    const String query = r'''
      query GetSeller($customId: ID!) {
        getSeller(customId: $customId) {
          customId
          name
          address
        }
      }
    ''';

    final result = await client.query(
      QueryOptions(
        document: gql(query),
        variables: {"customId": widget.customId},
        fetchPolicy: FetchPolicy.networkOnly,
      ),
    );

    if (result.hasException) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ ${result.exception.toString()}")),
      );
      setState(() => loading = false);
      return;
    }

    final data = result.data?['getSeller'];

    setState(() {
      sellerData['customId'] = data?['customId'] ?? '';
      sellerData['name'] = data?['name'] ?? '';
      sellerData['address'] = data?['address'] ?? '';
      loading = false;
    });
  }

  Widget buildProfilePage() {
    if (loading) return const Center(child: CircularProgressIndicator());

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        children: [
          AppBar(
            title: const Text('Seller Profile'),
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BuyerProfilePage(),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.switch_account, color: Colors.white, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'Switch to Buyer',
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

          const SizedBox(height: 20),

          // Avatar with edit button (even if edit does nothing for now)
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: primaryColor,
                backgroundImage: sellerData['profileImage']!.isNotEmpty
                    ? FileImage(File(sellerData['profileImage']!))
                    : null,
                child: sellerData['profileImage']!.isEmpty
                    ? Text(
                        (sellerData['name']?.isNotEmpty ?? false)
                            ? sellerData['name']![0].toUpperCase()
                            : 'S',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                        ),
                      )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 4,
                child: GestureDetector(
                  onTap: () {
                    // Currently does nothing (no SellerPersonalDetailPage)
                  },
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 3),
                      ],
                    ),
                    child: Icon(Icons.edit, color: primaryColor, size: 18),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            sellerData['name'] ?? 'Seller Name',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            "Seller ID: ${sellerData['customId'] ?? 'FLYHUBS001'}",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            '${sellerData['role']} · ${sellerData['address'] ?? 'Chennai, TN'}',
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),

          const SizedBox(height: 30),

          _buildSectionTitle("Product Status"),
          const Divider(),
          buildListTile(
            Icons.shopping_cart_outlined,
            "Sold Products",
            const SoldProductsPage(),
          ),
          buildListTile(
            Icons.cancel_outlined,
            "Rejected Products",
            const RejectedProductsPage(),
          ),
          buildListTile(
            Icons.pending_actions_outlined,
            "Pending Products",
            const PendingProductsPage(),
          ),
          buildListTile(
            Icons.verified_outlined,
            "Approval Products",
            const ApprovalProductsPage(),
          ),
          buildListTile(
            Icons.keyboard_return_outlined,
            "Return Products",
            const ReturnedProductsPage(),
          ),

          const SizedBox(height: 30),

          _buildSectionTitle("Seller Dashboard"),
          const Divider(),
          buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
          buildAddRow("Add Drone (Rental)", openAddDroneRentalForm: true),
          buildAddRow("Add Jobs", openAddJobsForm: true),
          buildAddRow("Add Hire Pilots", openAddHirePilotsForm: true),
          buildAddRow("Add Service", openAddServiceForm: true),
          buildAddRow("Add Spare Parts", openAddSpareForm: true),
          buildAddRow("Add Accessories", openAddAccessoryForm: true),

          const SizedBox(height: 30),

          _buildSectionTitle("Account Settings"),
          const Divider(),
          buildSettingsRow(
            Icons.notifications_none_outlined,
            "Notifications",
            trailing: Transform.scale(
              scale: 0.8,
              child: Switch(
                value: notificationsEnabled,
                activeColor: primaryColor,
                onChanged: (value) {
                  setState(() => notificationsEnabled = value);
                },
              ),
            ),
          ),
          buildSettingsRow(
            Icons.admin_panel_settings_outlined,
            "Admin Login",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AdminLoginPage()),
              );
            },
          ),

          const SizedBox(height: 30),

          _buildSectionTitle("Help & Support"),
          const Divider(),
          buildSettingsRow(
            Icons.help_outline,
            "Help & Support",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HelpAndSupportPage()),
              );
            },
          ),
          buildSettingsRow(
            Icons.privacy_tip_outlined,
            "Privacy Policy",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PrivacyPolicyPage()),
              );
            },
          ),
          buildSettingsRow(
            Icons.rule_outlined,
            "Terms & Conditions",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TermsAndConditionsPage()),
              );
            },
          ),
          buildSettingsRow(
            Icons.feedback_outlined,
            "Send Feedback",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FeedbackFormPage()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildListTile(IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildAddRow(
    String title, {
    bool openAddDroneForm = false,
    bool openAddDroneRentalForm = false,
    bool openAddJobsForm = false,
    bool openAddHirePilotsForm = false,
    bool openAddServiceForm = false,
    bool openAddSpareForm = false,
    bool openAddAccessoryForm = false,
  }) {
    return ListTile(
      leading: Icon(Icons.add, color: primaryColor),
      title: Text(title),
      onTap: () {
        if (openAddDroneForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDroneForm()),
          );
        } else if (openAddDroneRentalForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
          );
        } else if (openAddJobsForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddJobForm()),
          );
        } else if (openAddHirePilotsForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddHirePilotForm()),
          );
        } else if (openAddServiceForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddServiceForm()),
          );
        } else if (openAddSpareForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddSparePartForm()),
          );
        } else if (openAddAccessoryForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddAccessoryForm()),
          );
        }
      },
    );
  }

  Widget buildSettingsRow(
    IconData icon,
    String title, {
    Widget? trailing,
    Function()? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      trailing: trailing,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: buildProfilePage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          _onItemTapped(index);
          switch (index) {
            case 0:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen()),
              );
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MarketPage()),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PilotPage()),
              );
              break;
            case 3:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => RentalsPage()),
              );
              break;
            case 4:
              // Do nothing - already in SellerPage
              break;
          }
        },
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Market'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Pilot'),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Rentals',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.sell), label: 'Seller'),
        ],
      ),
    );
  }
}
