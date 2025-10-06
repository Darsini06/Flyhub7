import 'package:flutter/material.dart';
import './admin_login.dart';
import './SellerPage.dart';
import 'BuyerProfilePage.dart'; // ✅ Import Buyer Profile Page

class ProfilePage extends StatefulWidget {
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Seller Profile'),
        leading: Icon(Icons.arrow_back),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Row(
              children: [
                // Pencil icon for edit profile
                IconButton(
                  onPressed: () {
                    // TODO: Add edit profile functionality
                  },
                  icon: Icon(Icons.edit, color: Colors.purple, size: 22),
                  tooltip: 'Edit Profile',
                ),
                SizedBox(width: 8),

                // Switch to Buyer button with icon
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => BuyerProfilePage()),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.deepPurpleAccent],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.4),
                          offset: Offset(2, 2),
                          blurRadius: 4,
                        )
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.switch_account, color: Colors.white, size: 18),
                        SizedBox(width: 6),
                        Text(
                          'Switch to Buyer',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600),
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
            SizedBox(height: 20),
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.black,
              child: Text('RK',
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Raj Kumar',
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(width: 4),
                Icon(Icons.verified, color: Colors.blue, size: 18),
              ],
            ),
            SizedBox(height: 4),
            Text('Drone Seller · Chennai, Tamil Nadu',
                style: TextStyle(fontSize: 12, color: Colors.grey[700])),
            SizedBox(height: 20),

            // Language Row
            ListTile(
              leading: Icon(Icons.language),
              title: Text("Language"),
              trailing: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text("English",
                    style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ),

            // Sold Products
            ListTile(
              leading: Icon(Icons.shopping_cart),
              title: Text("Sold Products"),
              trailing: Icon(Icons.chevron_right),
            ),

            // Rejected Products
            ListTile(
              leading: Icon(Icons.cancel),
              title: Text("Rejected Products"),
              trailing: Icon(Icons.chevron_right),
            ),

            SizedBox(height: 20),

            // Seller Dashboard Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Seller Dashboard",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    Divider(height: 1),
                    buildAddRow("Add Drone (Sell)"),
                    buildAddRow("Add Drone (Rental)"),
                    buildAddRow("Add Jobs"),
                    buildAddRow("Add Service"),
                    buildAddRow("Add Spare Parts"),
                    buildAddRow("Add Certifications"),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // Account Settings Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text("Account Settings",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    Divider(height: 1),
                    buildSettingsRow("Personal Information"),
                    buildSettingsRow("Payment Methods"),
                    buildSettingsRow("Notifications", badge: "2"),
                    buildSettingsRow("Help & Support"),
                    buildSettingsRow("Admin Login", onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => AdminLoginPage()),
                      );
                    }),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      child: Text("Logout"),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),
            buildFooterLink(Icons.help_outline, "Help & support"),
            buildFooterLink(Icons.question_answer, "FAQS"),
            buildFooterLink(Icons.description, "Terms and Condition"),
            buildFooterLink(Icons.lock_outline, "Privacy Policy"),
            buildFooterLink(Icons.feedback_outlined, "Send Feedback"),
          ],
        ),
      ),
    );
  }

  Widget buildSettingsRow(String label, {String? badge, VoidCallback? onTap}) {
    return ListTile(
      title: Text(label),
      trailing: badge != null
          ? Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.chevron_right),
          Positioned(
            top: 4,
            right: 16,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(badge,
                  style: TextStyle(color: Colors.white, fontSize: 10)),
            ),
          )
        ],
      )
          : Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  Widget buildFooterLink(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Icon(Icons.chevron_right),
    );
  }

  Widget buildAddRow(String label) {
    return ListTile(
      title: Text(label),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Add", style: TextStyle(color: Colors.purple)),
          SizedBox(width: 5),
          Icon(Icons.qr_code_scanner, color: Colors.grey),
        ],
      ),
    );
  }
}
