import 'dart:io';
import 'package:flutter/material.dart';

// 🔸 Core pages
import './BuyerProfilePage.dart';

// 🔸 Product Status Pages
import '../../Sold_Product_Page.dart';
import '../../Rejected_Product_Page.dart';
import '../../Pending_Product_Page.dart';
import '../../Approval_Product_Page.dart';
import '../../Return_Product_Page.dart';

// 🔸 Add Product Pages
import '../../add_drone_form.dart';
import '../../add_spare_parts.dart';
import '../../add_accessories_form.dart';
import '../../add_service_form.dart';
import '../../add_hire_pilots_form.dart';
import '../../drone_rental_form.dart';
import '../../add_job_form.dart';

// 🔸 Settings Pages
import 'package:flyhub/Help_Support_Page.dart';
import 'package:flyhub/PrivacyPolicy.dart';
import 'package:flyhub/Terms_Conditions.dart';
import '../../feedback_form.dart';
import './admin_login.dart';

// 🔸 Bottom Pages
import './MarketPage.dart';
import './PilotPage.dart';
import './RentalsPage.dart';
import './homescreen.dart';

class SellerPage extends StatefulWidget {
  final int selectedIndex;
  const SellerPage({this.selectedIndex = 0, super.key});

  @override
  State<SellerPage> createState() => _SellerPageState();
}

class _SellerPageState extends State<SellerPage> {
  int _selectedIndex = 0;
  bool notificationsEnabled = true;

  final Color primaryColor = const Color(0xFF1A0A5B);

  late final List<Widget> _screens;

  // Seller data
  Map<String, String> sellerData = {
    'name': 'Raj Kumar',
    'company': 'FlyHubs',
    'location': 'Chennai, Tamil Nadu',
    'role': 'Drone Seller',
    'profileImage': '',
    'sellerId': 'FLYHUBS001',
  };

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
    _screens = [
      HomeScreen(),
      MarketPage(),
      PilotPage(),
      RentalsPage(),
      buildProfilePage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  // =================== PROFILE PAGE ===================
  Widget buildProfilePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          // ================== APP BAR ==================
          AppBar(
            title: const Text('Seller Profile'),
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            leading: const Icon(Icons.arrow_back),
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

          // ================== PROFILE ==================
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

          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                sellerData['name'] ?? 'Raj Kumar',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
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

          const SizedBox(height: 25),
          _buildSectionTitle("Seller Dashboard"),
          const Divider(),
          buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
          buildAddRow("Add Drone (Rental)", openAddDroneRentalForm: true),
          buildAddRow("Add Jobs", openAddJobsForm: true),
          buildAddRow("Add Hire Pilots", openAddHirePilotsForm: true),
          buildAddRow("Add Service", openAddServiceForm: true),
          buildAddRow("Add Spare Parts", openAddSpareForm: true),
          buildAddRow("Add Accessories", openAddAccessoryForm: true),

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

          const SizedBox(height: 25),
          _buildSectionTitle("Help & Support"),
          const Divider(),
          buildSettingsRow(
            Icons.help_outline,
            "Help & Support",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HelpAndSupportPage()),
              );
            },
          ),
          buildSettingsRow(
            Icons.description_outlined,
            "Terms & Conditions",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TermsAndConditionsPage(),
                ),
              );
            },
          ),
          buildSettingsRow(
            Icons.privacy_tip_outlined,
            "Privacy Policy",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PrivacyPolicyPage(),
                ),
              );
            },
          ),
          buildSettingsRow(
            Icons.feedback_outlined,
            "Send Feedback",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FeedbackFormPage(),
                ),
              );
            },
          ),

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
                  fontSize: 14,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                minimumSize: const Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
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

  Widget buildListTile(IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
    );
  }

  Widget buildAddRow(
    String title, {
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
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDroneForm()),
          );
        } else if (openAddSpareForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddSparePartForm()),
          );
        } else if (openAddDroneRentalForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
          );
        } else if (openAddAccessoryForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddAccessoryForm()),
          );
        } else if (openAddHirePilotsForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddHirePilotForm()),
          );
        } else if (openAddJobsForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddJobForm()),
          );
        } else if (openAddServiceForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddServiceForm()),
          );
        }
      },
    );
  }

  Widget buildSettingsRow(
    IconData icon,
    String label, {
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(label),
      trailing: trailing,
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 20,
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Market',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_pin), label: 'Pilot'),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Rentals',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
