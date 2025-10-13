import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flyhub/HomeScreen/Dynamichome.dart';
import 'package:flyhub/HomeScreen/Bottoms/SellerFormDialog.dart';
import 'package:flyhub/Login/BuyerloginPage.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
                  "Become a Seller",
                  primaryColor,
                  Colors.white,
                      () => SellerFormDialog.show(context),
                ),
                const SizedBox(height: 18),

                // Buyer button
                _buildButton(
                  context,
                  "Become a Buyer",
                  Colors.white,
                  primaryColor,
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
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Dynamichome(selectedIndex: 0),
                      ),
                    );
                  },
                  child: Text(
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
      VoidCallback onPressed,
      ) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          shadowColor: bgColor.withOpacity(0.2),
        ),
        onPressed: onPressed,
        child: Text(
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