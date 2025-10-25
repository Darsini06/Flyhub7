//
//
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flyhub/HomeScreen/Dynamichome.dart';
// import 'package:flyhub/HomeScreen/Bottoms/SellerFormDialog.dart'; // ✅ Correct import
// import 'package:flyhub/Login/LoginPage.dart'; // ✅ Import login page
//
// class FlyHubSelectionPage extends StatelessWidget {
//   const FlyHubSelectionPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "FLYHUB",
//                 style: GoogleFonts.lexend(
//                   fontSize: 32,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//               const SizedBox(height: 40),
//
//               // 🔹 Seller button → Show Seller Registration Dialog
//               _buildButton(
//                 context,
//                 "Want to become a Seller",
//                 Colors.purple,
//                 () {
//                   SellerFormDialog.show(context); // ✅ FIXED
//                 },
//               ),
//               const SizedBox(height: 16),
//
//               // 🔹 Buyer button → Navigate to LoginPage
//               _buildButton(
//                 context,
//                 "Want to become a Buyer",
//                 Colors.purple.shade400,
//                 () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const LoginPage(
//                         logoPath: 'assets/logo.png', // ✅ your image path
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               const SizedBox(height: 30),
//
//               // 🔹 Guest button
//               TextButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>
//                           Dynamichome(selectedIndex: 0), // Guest access
//                     ),
//                   );
//                 },
//                 child: Text(
//                   "Continue as a Guest",
//                   style: GoogleFonts.lexend(
//                     color: Colors.grey.shade700,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildButton(
//     BuildContext context,
//     String text,
//     Color color,
//     VoidCallback onPressed,
//   ) {
//     return SizedBox(
//       width: 250,
//       height: 50,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: color,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(25),
//           ),
//         ),
//         onPressed: onPressed,
//         child: Text(
//           text,
//           style: GoogleFonts.lexend(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: Colors.white,
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flyhub/HomeScreen/Bottoms/SellerFormDialog.dart';
import 'package:flyhub/HomeScreen/Dynamichome.dart';
import 'package:flyhub/Login/BuyerloginPage.dart';
import 'package:google_fonts/google_fonts.dart';

class FlyHubSelectionPage extends StatelessWidget {
  const FlyHubSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF1A0A5B); // Deep violet
    const secondaryColor = Color(0xFFEEEAFB); // Soft lilac background

    return Scaffold(
      backgroundColor: secondaryColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const FlyHubHeader(),
                const SizedBox(height: 60),

                // Seller button
                _buildButton(
                  context,
                  "Become a Sellerrrrr",
                  primaryColor,
                  Colors.white,
                  Icons.storefront_rounded,
                  () => SellerFormDialog.show(context),
                ),
                const SizedBox(height: 18),

                // Buyer button
                _buildButton(
                  context,
                  "Become a Buyer",
                  Colors.white,
                  primaryColor,
                  Icons.shopping_bag_rounded,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(
                          logoPath: 'assets/images/flyHub_logo.svg',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 25),

                // Guest Access
                TextButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Dynamichome(selectedIndex: 0),
                      ),
                    );
                  },
                  icon: const Icon(Icons.person_outline_rounded,
                      size: 20, color: Colors.grey),
                  label: Text(
                    "Continue as Guest",
                    style: GoogleFonts.lexend(
                      color: Colors.grey.shade700,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String text,
    Color bgColor,
    Color textColor,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          shadowColor: bgColor.withOpacity(0.2),
        ),
        onPressed: onPressed,
        icon: Icon(icon, color: textColor, size: 22),
        label: Text(
          text,
          style: GoogleFonts.lexend(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
      ),
    );
  }
}

// 🌙 Elegant header — logo only, no animation
class FlyHubHeader extends StatelessWidget {
  const FlyHubHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔹 Just the logo — static
        SvgPicture.asset(
          'assets/images/flyHub_logo.svg',
          height: 90,
          width: 90,
        ),
        const SizedBox(height: 14),
        Text(
          "Your Drone Marketplace",
          style: GoogleFonts.lexend(
            color: Colors.grey.shade700,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
