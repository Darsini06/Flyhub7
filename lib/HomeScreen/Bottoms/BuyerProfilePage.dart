import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../MyCartPage.dart';
import '../../wishlistPage.dart';
import './admin_login.dart';
import 'SellerFormDialog.dart';
import './SellerPage.dart';
import '../../MyCartPage.dart';

class BuyerProfilePage extends StatefulWidget {
  const BuyerProfilePage({super.key});

  @override
  State<BuyerProfilePage> createState() => _BuyerProfilePageState();
}

class _BuyerProfilePageState extends State<BuyerProfilePage> {
  XFile? selectedPhoto; // Profile photo (optional)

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
                // Edit profile icon
                IconButton(
                  onPressed: () {
                    // TODO: Add edit profile functionality
                  },
                  icon: const Icon(Icons.edit, color: Colors.purple, size: 20),
                  tooltip: 'Edit Profile',
                ),
                const SizedBox(width: 8),

                // Switch to Seller button
                GestureDetector(
                  onTap: () {
                    SellerFormDialog.show(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.purple, Colors.deepPurpleAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.4),
                          offset: const Offset(0, 4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.switch_account,
                          color: Colors.white,
                          size: 18,
                        ),
                        SizedBox(width: 6),
                        Text(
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
            const Text(
              'Drone Buyer · Chennai, Tamil Nadu',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // Language Option
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Language"),
              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "English",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ),

            // Buyer Dashboard
            Padding(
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
                          "Buyer Dashboard",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    buildDashboardRow("My Orders", Icons.shopping_bag_outlined),
                    buildDashboardRow(
                      "Wishlist",
                      Icons.favorite_border,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const WishlistPage(),
                          ),
                        );
                      },
                    ),
                    buildDashboardRow(
                      "Cart",
                      Icons.shopping_cart_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyCartPage(),
                          ),
                        );
                      },
                    ),
                    buildDashboardRow(
                      "Drone Rentals",
                      Icons.flight_takeoff_outlined,
                    ),
                    buildDashboardRow("Purchase History", Icons.history),
                    buildDashboardRow("Feedback", Icons.feedback_outlined),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Account Settings
            Padding(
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
                    buildSettingsRow(
                      "Personal Information",
                      icon: Icons.person_outline,
                    ),
                    buildSettingsRow(
                      "Payment Methods",
                      icon: Icons.credit_card,
                    ),
                    buildSettingsRow(
                      "Notifications",
                      badge: "1",
                      icon: Icons.notifications_outlined,
                    ),
                    buildSettingsRow(
                      "Help & Support",
                      icon: Icons.help_outline,
                    ),
                    buildSettingsRow(
                      "Admin Login",
                      icon: Icons.admin_panel_settings,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AdminLoginPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white12,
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

  Widget buildDashboardRow(String label, IconData icon, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget buildSettingsRow(
    String label, {
    String? badge,
    IconData? icon,
    VoidCallback? onTap,
  }) {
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
      onTap: () {},
    );
  }
}
