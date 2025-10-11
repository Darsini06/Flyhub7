import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flyhub/Help_Support_Page.dart';
import 'package:flyhub/HomeScreen/ProfilePage/BuyerProfilePage.dart';
import 'package:flyhub/PrivacyPolicy.dart';
import 'package:flyhub/Terms_Conditions.dart';
import 'SellerPersonalDetail.dart';
import '../../SellerDetails/Sold_Product_Page.dart';
import '../../SellerDetails/Rejected_Products_Page.dart';
import '../../SellerDetails/Pending_Products_Page.dart';
import '../../SellerDetails/Approval_Products_Page.dart';
import '../../SellerDetails/Return_Products_Page.dart';
import '../../SellerDetails/add_drone_form.dart';
import '../../SellerDetails/add_spare_parts.dart';
import '../../SellerDetails/add_accessories_form.dart';
import '../../SellerDetails/add_service_form.dart';
import '../../SellerDetails/add_hire_pilots_form.dart';
import '../../SellerDetails/drone_rental_form.dart';
import '../../SellerDetails/add_job_form.dart';
import '../../feedback_form.dart';


// Placeholder HomePage (replace with your actual Home Page)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        backgroundColor: const Color(0xFF1A0A5B),
      ),
      body: const Center(child: Text('Welcome to Home Page')),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool notificationsEnabled = true;
  final Color primaryColor = const Color(0xFF1A0A5B);

  // Seller details map
  Map<String, String> sellerData = {
    'name': 'Raj Kumar',
    'company': 'FlyHubs',
    'location': 'Chennai, Tamil Nadu',
    'role': 'Drone Seller',
    'profileImage': '',
    'sellerId': 'FLYHUBS001',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Seller Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Navigate to Home Page
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (_) => const HomePage()));
          },
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 1,
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  BuyerProfilePage()),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            // ================= PROFILE HEADER =================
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
                    sellerData['name']!.isNotEmpty
                        ? sellerData['name']![0].toUpperCase()
                        : 'RK',
                    style: const TextStyle(color: Colors.white, fontSize: 22),
                  )
                      : null,
                ),
                Positioned(
                  bottom: 0,
                  right: 4,
                  child: GestureDetector(
                    onTap: () async {
                      // Navigate to edit details page
                      final updatedData = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SellerPersonalDetailPage(
                            existingData: sellerData,
                          ),
                        ),
                      );
                      if (updatedData != null && updatedData is Map<String, String>) {
                        setState(() {
                          sellerData = updatedData; // Update profile details
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 3,
                          )
                        ],
                      ),
                      child: Icon(
                        Icons.edit,
                        color: primaryColor,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Name + Verified Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  sellerData['name'] ?? 'Raj Kumar',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 5),
                Icon(Icons.verified, color: primaryColor, size: 18),
              ],
            ),

            const SizedBox(height: 4),
            Text(
              'Seller ID: ${sellerData['sellerId'] ?? 'FLYHUBS001'}',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 4),
            Text(
              '${sellerData['role'] ?? 'Drone Seller'} · ${sellerData['location'] ?? 'Chennai, Tamil Nadu'}',
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),

            const SizedBox(height: 25),
            _buildSectionTitle("Product Status"),
            const Divider(),

            buildListTile(
              context,
              icon: Icons.shopping_cart_outlined,
              title: "Sold Products",
              page: const SoldProductsPage(),
            ),
            buildListTile(
              context,
              icon: Icons.cancel_outlined,
              title: "Rejected Products",
              page: const RejectedProductsPage(),
            ),
            buildListTile(
              context,
              icon: Icons.pending_actions_outlined,
              title: "Pending Products",
              page: const PendingProductsPage(),
            ),
            buildListTile(
              context,
              icon: Icons.verified_outlined,
              title: "Approval Products",
              page: const ApprovalProductsPage(),
            ),
            buildListTile(
              context,
              icon: Icons.keyboard_return_outlined,
              title: "Return Products",
              page: const ReturnedProductsPage(),
            ),

            const SizedBox(height: 25),
            _buildSectionTitle("Seller Dashboard"),
            const Divider(),

            buildAddRow("Add Drone (Sell)", context, openAddDroneForm: true),
            buildAddRow("Add Drone (Rental)", context, openAddDroneRentalForm: true),
            buildAddRow("Add Jobs", context, openAddJobsForm: true),
            buildAddRow("Add Hire Pilots", context, openAddHirePilotsForm: true),
            buildAddRow("Add Service", context, openAddServiceForm: true),
            buildAddRow("Add Spare Parts", context, openAddSpareForm: true),
            buildAddRow("Add Accessories", context, openAddAccessoryForm: true),

            const SizedBox(height: 25),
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
                    setState(() {
                      notificationsEnabled = value;
                    });
                  },
                ),
              ),
            ),
            buildSettingsRow(Icons.help_outline, "Help & Support", onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HelpAndSupportPage()),
              );
            }),
            buildSettingsRow(Icons.description_outlined, "Terms and Conditions", onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TermsAndConditionsPage()),
              );
            }),
            buildSettingsRow(Icons.privacy_tip_outlined, "Privacy Policy", onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  PrivacyPolicyPage()),
              );
            }),
            buildSettingsRow(Icons.feedback_outlined, "Send Feedback", onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  FeedbackFormPage()),
              );
            }),

            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.logout, color: Colors.white, size: 18),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: const Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Version 1.0.0",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // =================== REUSABLE WIDGETS ===================

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget buildListTile(BuildContext context,
      {required IconData icon, required String title, required Widget page}) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
    );
  }

  Widget buildAddRow(
      String title,
      BuildContext context, {
        bool openAddDroneForm = false,
        bool openAddSpareForm = false,
        bool openAddAccessoryForm = false,
        bool openAddServiceForm = false,
        bool openAddHirePilotsForm = false,
        bool openAddDroneRentalForm = false,
        bool openAddJobsForm = false,
      }) {
    return ListTile(
      leading: Icon(Icons.add_circle_outline, color: primaryColor),
      title: Text(title),
      onTap: () {
        if (openAddDroneForm) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddDroneForm()));
        } else if (openAddSpareForm) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddSparePartForm()));
        } else if (openAddDroneRentalForm) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddDroneRentalForm()));
        } else if (openAddAccessoryForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) =>  AddAccessoryForm()),
          );
        } else if (openAddHirePilotsForm) {
          Navigator.push(context, MaterialPageRoute(builder: (_) =>  AddHirePilotForm()));
        } else if (openAddJobsForm) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddJobForm()));
        } else if (openAddServiceForm) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddServiceForm()));
        }
      },
    );
  }

  Widget buildSettingsRow(IconData icon, String label,
      {Widget? trailing, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(label),
      trailing: trailing,
      onTap: onTap,
    );
  }
}