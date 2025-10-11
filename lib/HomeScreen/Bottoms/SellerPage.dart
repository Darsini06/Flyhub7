import 'package:flutter/material.dart';

import './admin_login.dart';
import './BuyerProfilePage.dart';
import '../../add_drone_form.dart';
import '../../add_spare_parts.dart';
import '../../add_accessories_form.dart';
import '../../add_service_form.dart';
import '../../drone_rental_form.dart';
import '../../add_hire_pilots_form.dart';
import './MarketPage.dart';
import './PilotPage.dart';
import './RentalsPage.dart';
import './homescreen.dart';

// ✅ Product pages
import '../../Rejected_Product_Page.dart';
import '../../Pending_Product_Page.dart';
import '../../Approval_Product_Page.dart';
import '../../Return_Product_Page.dart';
import '../../Sold_Product_Page.dart';

class SellerPage extends StatefulWidget {
  final int selectedIndex;

  const SellerPage({this.selectedIndex = 0, super.key});

  @override
  State<SellerPage> createState() => _SellerPageState();
}

class _SellerPageState extends State<SellerPage> {
  int _selectedIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;

    _screens = [
      HomeScreen(),
      MarketPage(),
      PilotPage(),
      RentalsPage(),
      buildProfilePage(), // ✅ Profile Tab
    ];
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  Widget buildProfilePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          AppBar(
            title: const Text('Seller Profile'),
            leading: const Icon(Icons.arrow_back),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 1,
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.edit,
                        color: Colors.purple,
                        size: 22,
                      ),
                      tooltip: 'Edit Profile',
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BuyerProfilePage(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.purple, Colors.deepPurpleAccent],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.withOpacity(0.4),
                              offset: const Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.switch_account,
                              color: Colors.white,
                              size: 18,
                            ),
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
              ),
            ],
          ),

          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 35,
            backgroundColor: Colors.black,
            child: Text(
              'RK',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Raj Kumar',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(width: 4),
              Icon(Icons.verified, color: Colors.blue, size: 18),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Drone Seller · Chennai, Tamil Nadu',
            style: TextStyle(fontSize: 12, color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),

          // =================== PRODUCT STATUS ===================
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text("Sold Products"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SoldProductsPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.cancel),
            title: const Text("Rejected Products"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RejectedProductsPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text("Pending Products"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PendingProductsPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.verified),
            title: const Text("Approval Products"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ApprovalProductsPage()),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.keyboard_return),
            title: const Text("Return Products"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ReturnedProductsPage()),
            ),
          ),

          const SizedBox(height: 20),

          // =================== DASHBOARD ===================
          buildSellerDashboard(),

          const SizedBox(height: 20),

          // =================== SETTINGS ===================
          buildAccountSettings(),

          const SizedBox(height: 20),

          // =================== FOOTER LINKS ===================
          buildFooterLinks(),
        ],
      ),
    );
  }

  Widget buildSellerDashboard() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(10.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Seller Dashboard",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const Divider(height: 1),
            buildAddRow("Add Drone (Sell)", openAddDroneForm: true),
            buildAddRow("Add Drone (Rental)", openDroneRentalForm: true),
            buildAddRow("Add Jobs"),
            buildAddRow("Add Service", openAddServiceForm: true),
            buildAddRow("Add Spare Parts", openAddSpareForm: true),
            buildAddRow("Add Accessories", openAddAccessoryForm: true),
            buildAddRow("Add Hire Pilots", openAddHirePilotForm: true),
          ],
        ),
      ),
    );
  }

  Widget buildAccountSettings() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(10.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Account Settings",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const Divider(height: 1),
            buildSettingsRow("Personal Information"),
            buildSettingsRow("Payment Methods"),
            buildSettingsRow("Notifications", badge: "2"),
            buildSettingsRow("Help & Support"),
            buildSettingsRow(
              "Admin Login",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AdminLoginPage()),
                );
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Logout"),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget buildFooterLinks() {
    return Column(
      children: [
        buildFooterLink(Icons.help_outline, "Help & Support"),
        buildFooterLink(Icons.question_answer, "FAQs"),
        buildFooterLink(Icons.description, "Terms and Conditions"),
        buildFooterLink(Icons.lock_outline, "Privacy Policy"),
        buildFooterLink(Icons.feedback_outlined, "Send Feedback"),
      ],
    );
  }

  // =============== 🔧 Helper Functions ===============

  Widget buildAddRow(
    String title, {
    bool openAddDroneForm = false,
    bool openAddSpareForm = false,
    bool openAddAccessoryForm = false,
    bool openAddServiceForm = false,
    bool openDroneRentalForm = false,
    bool openAddHirePilotForm = false,
  }) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        if (openAddDroneForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDroneForm()),
          );
        } else if (openDroneRentalForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddDroneRentalForm()),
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
        } else if (openAddServiceForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddServiceForm()),
          );
        } else if (openAddHirePilotForm) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddHirePilotForm()),
          );
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$title page coming soon...')));
        }
      },
    );
  }

  Widget buildSettingsRow(String label, {String? badge, VoidCallback? onTap}) {
    return ListTile(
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      badge,
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ),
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
        selectedItemColor: Colors.deepPurple,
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
