// import 'package:flutter/material.dart';
// import './admin_login.dart';
// import 'BuyerProfilePage.dart';
// import 'SellerPage.dart';
//
// class BuyerProfilePage extends StatefulWidget {
//   const BuyerProfilePage({super.key});
//
//   @override
//   State<BuyerProfilePage> createState() => _BuyerProfilePageState();
// }
//
// class _BuyerProfilePageState extends State<BuyerProfilePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Buyer Profile'),
//         leading: const Icon(Icons.arrow_back),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 1,
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: Row(
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     // TODO: Add buyer profile edit navigation
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.purple,
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                   child: const Text('Edit Profile', style: TextStyle(fontSize: 12)),
//                 ),
//                 const SizedBox(width: 8),
//                 OutlinedButton(
//                   onPressed: () {
//                     // Navigate to Seller Profile Page
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => ProfilePage()),
//                     );
//                   },
//                   style: OutlinedButton.styleFrom(
//                     side: const BorderSide(color: Colors.purple),
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                   ),
//                   child: const Text(
//                     'Switch to Seller',
//                     style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.purple,
//                         fontWeight: FontWeight.w500),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//
//             // Profile Info
//             const CircleAvatar(
//               radius: 35,
//               backgroundColor: Colors.black,
//               child: Text('RK',
//                   style: TextStyle(color: Colors.white, fontSize: 22)),
//             ),
//             const SizedBox(height: 10),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: const [
//                 Text('Raj Kumar',
//                     style:
//                     TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                 SizedBox(width: 4),
//                 Icon(Icons.verified, color: Colors.blue, size: 18),
//               ],
//             ),
//             const SizedBox(height: 4),
//             Text('Drone Buyer · Chennai, Tamil Nadu',
//                 style: TextStyle(fontSize: 12, color: Colors.grey[700])),
//
//             const SizedBox(height: 20),
//
//             // Language Option
//             ListTile(
//               leading: const Icon(Icons.language),
//               title: const Text("Language"),
//               trailing: Container(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.purple,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text("English",
//                     style: TextStyle(color: Colors.white, fontSize: 12)),
//               ),
//             ),
//
//             // Buyer Dashboard Options
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Container(
//                 decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Column(
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.all(10.0),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text("Buyer Dashboard",
//                             style: TextStyle(fontWeight: FontWeight.bold)),
//                       ),
//                     ),
//                     const Divider(height: 1),
//                     buildDashboardRow("My Orders", Icons.shopping_bag_outlined),
//                     buildDashboardRow("Wishlist", Icons.favorite_border),
//                     buildDashboardRow("Cart", Icons.shopping_cart_outlined),
//                     buildDashboardRow("Drone Rentals", Icons.flight_takeoff_outlined),
//                     buildDashboardRow("Purchase History", Icons.history),
//                     buildDashboardRow("Feedback", Icons.feedback_outlined),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             // Account Settings Section
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Container(
//                 decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Column(
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.all(10.0),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text("Account Settings",
//                             style: TextStyle(fontWeight: FontWeight.bold)),
//                       ),
//                     ),
//                     const Divider(height: 1),
//                     buildSettingsRow("Personal Information", icon: Icons.person_outline),
//                     buildSettingsRow("Payment Methods", icon: Icons.credit_card),
//                     buildSettingsRow("Notifications", badge: "1", icon: Icons.notifications_outlined),
//                     buildSettingsRow("Help & Support", icon: Icons.help_outline),
//                     buildSettingsRow("Admin Login", icon: Icons.admin_panel_settings, onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => AdminLoginPage()),
//                       );
//                     }),
//                     const SizedBox(height: 10),
//                     ElevatedButton(
//                       onPressed: () {},
//                       style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.purple,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10))),
//                       child: const Text("Logout"),
//                     ),
//                     const SizedBox(height: 10),
//                   ],
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             // Footer Links
//             buildFooterLink(Icons.help_outline, "Help & support"),
//             buildFooterLink(Icons.question_answer, "FAQs"),
//             buildFooterLink(Icons.description, "Terms and Conditions"),
//             buildFooterLink(Icons.lock_outline, "Privacy Policy"),
//             buildFooterLink(Icons.feedback_outlined, "Send Feedback"),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Helper Methods
//
//   Widget buildDashboardRow(String label, IconData icon) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.purple),
//       title: Text(label),
//       trailing: const Icon(Icons.chevron_right),
//       onTap: () {},
//     );
//   }
//
//   Widget buildSettingsRow(String label,
//       {String? badge, IconData? icon, VoidCallback? onTap}) {
//     return ListTile(
//       leading: icon != null ? Icon(icon, color: Colors.purple) : null,
//       title: Text(label),
//       trailing: badge != null
//           ? Stack(
//         alignment: Alignment.center,
//         children: [
//           const Icon(Icons.chevron_right),
//           Positioned(
//             top: 4,
//             right: 16,
//             child: Container(
//               padding:
//               const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Text(badge,
//                   style: const TextStyle(color: Colors.white, fontSize: 10)),
//             ),
//           )
//         ],
//       )
//           : const Icon(Icons.chevron_right),
//       onTap: onTap,
//     );
//   }
//
//   Widget buildFooterLink(IconData icon, String title) {
//     return ListTile(
//       leading: Icon(icon),
//       title: Text(title),
//       trailing: const Icon(Icons.chevron_right),
//       onTap: () {},
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import './admin_login.dart';
import './SellerPage.dart';
 // Seller Profile Page

class BuyerProfilePage extends StatefulWidget {
  const BuyerProfilePage({super.key});

  @override
  State<BuyerProfilePage> createState() => _BuyerProfilePageState();
}

class _BuyerProfilePageState extends State<BuyerProfilePage> {
  XFile? selectedPhoto; // For photo upload

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buyer Profile'),
        leading: const Icon(Icons.arrow_back),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    // TODO: Add buyer profile edit navigation
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text('Edit Profile',
                      style: TextStyle(fontSize: 12)),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () {
                    _showSellerForm();
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.purple),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Switch to Seller',
                    style: TextStyle(
                        fontSize: 12,
                        color: Colors.purple,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Profile Info
            const CircleAvatar(
              radius: 35,
              backgroundColor: Colors.black,
              child: Text('RK',
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text('Raj Kumar',
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.verified, color: Colors.blue, size: 18),
              ],
            ),
            const SizedBox(height: 4),
            Text('Drone Buyer · Chennai, Tamil Nadu',
                style: TextStyle(fontSize: 12, color: Colors.grey)),

            const SizedBox(height: 20),

            // Language Option
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Language"),
              trailing: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text("English",
                    style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ),

            // Buyer Dashboard Options
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Buyer Dashboard",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const Divider(height: 1),
                    buildDashboardRow("My Orders", Icons.shopping_bag_outlined),
                    buildDashboardRow("Wishlist", Icons.favorite_border),
                    buildDashboardRow("Cart", Icons.shopping_cart_outlined),
                    buildDashboardRow("Drone Rentals", Icons.flight_takeoff_outlined),
                    buildDashboardRow("Purchase History", Icons.history),
                    buildDashboardRow("Feedback", Icons.feedback_outlined),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Account Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Account Settings",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const Divider(height: 1),
                    buildSettingsRow("Personal Information",
                        icon: Icons.person_outline),
                    buildSettingsRow("Payment Methods", icon: Icons.credit_card),
                    buildSettingsRow("Notifications",
                        badge: "1", icon: Icons.notifications_outlined),
                    buildSettingsRow("Help & Support", icon: Icons.help_outline),
                    buildSettingsRow("Admin Login",
                        icon: Icons.admin_panel_settings, onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AdminLoginPage()),
                          );
                        }),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      child: const Text("Logout"),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Footer Links
            buildFooterLink(Icons.help_outline, "Help & support"),
            buildFooterLink(Icons.question_answer, "FAQs"),
            buildFooterLink(Icons.description, "Terms and Conditions"),
            buildFooterLink(Icons.lock_outline, "Privacy Policy"),
            buildFooterLink(Icons.feedback_outlined, "Send Feedback"),
          ],
        ),
      ),
    );
  }

  // ---------------- Helper Methods ----------------

  Widget buildDashboardRow(String label, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }

  Widget buildSettingsRow(String label,
      {String? badge, IconData? icon, VoidCallback? onTap}) {
    return ListTile(
      leading: icon != null ? Icon(icon, color: Colors.purple) : null,
      title: Text(label),
      trailing: badge != null
          ? Stack(
        alignment: Alignment.center,
        children: [
          const Icon(Icons.chevron_right),
          Positioned(
            top: 4,
            right: 16,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(badge,
                  style:
                  const TextStyle(color: Colors.white, fontSize: 10)),
            ),
          )
        ],
      )
          : const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget buildFooterLink(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }

  // ------------------ Seller Form ------------------

  void _showSellerForm() {
    final _formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final companyController = TextEditingController();
    final PhoneController = TextEditingController();
    final AddressController = TextEditingController();
    final gstController = TextEditingController();
    final panController = TextEditingController();
    XFile? photo;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Seller Registration'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter your name' : null,
                  ),
                  TextFormField(
                    controller: companyController,
                    decoration:
                    const InputDecoration(labelText: 'Company Name'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter company name' : null,
                  ),

                  TextFormField(
                    controller: PhoneController,
                    decoration:
                    const InputDecoration(labelText: 'Phone Number'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter phone number' : null,
                  ),
                  TextFormField(
                    controller: AddressController,
                    decoration:
                    const InputDecoration(labelText: 'Address'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter Address' : null,
                  ),
                  TextFormField(
                    controller: gstController,
                    decoration: const InputDecoration(labelText: 'GST Number'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter GST number' : null,
                  ),
                  TextFormField(
                    controller: panController,
                    decoration:
                    const InputDecoration(labelText: 'PAN Card Number'),
                    validator: (value) =>
                    value!.isEmpty ? 'Enter PAN number' : null,
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () async {
                      final picker = ImagePicker();
                      photo = await picker.pickImage(
                          source: ImageSource.gallery);
                      if (photo != null) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Photo selected successfully')));
                      }
                    },
                    child: const Text('Upload Photo'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  if (photo == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please upload a photo')),
                    );
                    return;
                  }
                  // ✅ Save data if needed

                  Navigator.pop(context); // close dialog
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProfilePage()),
                  );
                }
              },
              child: const Text('Submit'),
            ),
          ],
        );
      },
    );
  }
}
