import 'package:flutter/material.dart';
import './admin_login.dart';
import './SellerPage.dart';
import 'BuyerProfilePage.dart';
import '../../add_drone_form.dart'; // Make sure this path is correct

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                // ✏️ Edit profile icon
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.edit, color: Colors.purple, size: 22),
                  tooltip: 'Edit Profile',
                ),
                const SizedBox(width: 8),

                // 🔄 Switch to Buyer button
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

      // ======================= BODY =======================
      body: SingleChildScrollView(
        child: Column(
          children: [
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

            // 🌐 Language
            const ListTile(
              leading: Icon(Icons.language),
              title: Text("Language"),
              trailing: Chip(
                label: Text("English"),
                backgroundColor: Colors.purple,
                labelStyle: TextStyle(color: Colors.white),
              ),
            ),

            // 🛒 Sold Products
            const ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text("Sold Products"),
              trailing: Icon(Icons.chevron_right),
            ),

            // ❌ Rejected Products
            const ListTile(
              leading: Icon(Icons.cancel),
              title: Text("Rejected Products"),
              trailing: Icon(Icons.chevron_right),
            ),

            const SizedBox(height: 20),

            // =================== SELLER DASHBOARD ===================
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
                          "Seller Dashboard",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const Divider(height: 1),

                    // ✅ Add rows
                    buildAddRow(
                      "Add Drone (Sell)",
                      context,
                      openAddDroneForm: true,
                    ),
                    buildAddRow("Add Drone (Rental)", context),
                    buildAddRow("Add Jobs", context),
                    buildAddRow("Add Service", context),
                    buildAddRow("Add Spare Parts", context),
                    buildAddRow("Add Certifications", context),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // =================== ACCOUNT SETTINGS ===================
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

                    buildSettingsRow("Personal Information"),
                    buildSettingsRow("Payment Methods"),
                    buildSettingsRow("Notifications", badge: "2"),
                    buildSettingsRow("Help & Support"),

                    // 🧑‍💻 Admin Login
                    buildSettingsRow(
                      "Admin Login",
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

                    // 🚪 Logout Button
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
            ),

            const SizedBox(height: 20),

            // =================== FOOTER LINKS ===================
            buildFooterLink(Icons.help_outline, "Help & Support"),
            buildFooterLink(Icons.question_answer, "FAQs"),
            buildFooterLink(Icons.description, "Terms and Conditions"),
            buildFooterLink(Icons.lock_outline, "Privacy Policy"),
            buildFooterLink(Icons.feedback_outlined, "Send Feedback"),
          ],
        ),
      ),
    );
  }

  // =============== 🔧 HELPER FUNCTIONS ===============

  /// 🟣 Seller Dashboard Rows
  Widget buildAddRow(
    String title,
    BuildContext context, {
    bool openAddDroneForm = false,
  }) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        if (openAddDroneForm) {
          // ✅ Navigate to AddDroneForm
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddDroneForm()),
          );
        } else {
          // ⚙️ Placeholder for other pages
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('$title page coming soon...')));
        }
      },
    );
  }

  /// ⚙️ Settings Rows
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

  /// 📋 Footer Links
  Widget buildFooterLink(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
