// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:audioplayers/audioplayers.dart';
//
// import '../HomeScreen/Dynamichome.dart';
// import 'OrderCenterPage.dart';
// import 'package:flyhub/Login/SelectLanguage.dart';
//
// class OrderSuccessPage extends StatefulWidget {
//   const OrderSuccessPage({super.key});
//
//   @override
//   State<OrderSuccessPage> createState() => _OrderSuccessPageState();
// }
//
// class _OrderSuccessPageState extends State<OrderSuccessPage> {
//   Timer? _timer;
//   late SharedPreferences pref;
//   final AudioPlayer _audioPlayer = AudioPlayer();
//
//   @override
//   void initState() {
//     super.initState();
//     _playSuccessSound();
//
//     // ⏳ Increased timer to 4.5 seconds to let sound + animation finish
//     _timer = Timer(const Duration(milliseconds: 4500), () async {
//       if (!mounted) return;
//       navigateToNextPage();
//     });
//   }
//
//   Future<void> _playSuccessSound() async {
//     try {
//       // ✅ Adjusted audio volume and ensured asset path correctness
//       await _audioPlayer.play(
//         AssetSource('sounds/success.mp3'),
//         volume: 1.0,
//       );
//     } catch (e) {
//       debugPrint("Error playing sound: $e");
//     }
//   }
//
//   Future<void> navigateToNextPage() async {
//     // You can change this to pushReplacement if you want auto-navigation
//     Navigator.pop(context);
//   }
//
//   @override
//   void dispose() {
//     _timer?.cancel();
//     _audioPlayer.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // ✅ Smooth GIF tick animation (3s typical duration)
//               Image.asset(
//                 'assets/images/ticks.gif',
//                 width: screenWidth * 0.9,
//                 height: screenWidth * 0.3,
//                 fit: BoxFit.contain,
//               ),
//
//               SizedBox(height: screenHeight * 0.04),
//
//               Text(
//                 'Your Order Has Been Placed Successfully',
//                 style: GoogleFonts.lexend(
//                   fontSize: screenWidth * 0.035,
//                   fontWeight: FontWeight.bold,
//                   color: const Color(0xff131313),
//                 ),
//               ),
//               Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: screenWidth * 0.1,
//                   vertical: screenHeight * 0.01,
//                 ),
//                 child: Text(
//                   'Your items have been placed and are on their way to being processed',
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.lexend(
//                     fontSize: screenWidth * 0.020,
//                     color: const Color(0xff9F9F9F),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:confetti/confetti.dart';

class OrderSuccessPage extends StatefulWidget {
  const OrderSuccessPage({super.key});

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  final AudioPlayer _audioPlayer = AudioPlayer();
  late ConfettiController _confettiController;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _playSuccessSound();

    // 🎉 Confetti controller
    _confettiController = ConfettiController(duration: const Duration(seconds: 1));
    _confettiController.play();

    // 💫 Tick GIF animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
      lowerBound: 0.5,
      upperBound: 1.6,
    )..repeat(reverse: true);

    // Auto navigate back after 4 seconds
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pop(context);
    });
  }

  Future<void> _playSuccessSound() async {
    try {
      await _audioPlayer.play(
        AssetSource('sounds/success.mp3'),
        volume: 1.0,
      );
    } catch (e) {
      debugPrint("Error playing sound: $e");
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer.dispose();
    _confettiController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 🌌 Background Gradient
          Container(
            width: screenWidth,
            height: screenHeight,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF1A0A5B), // Deep Royal Purple
                  Color(0xFF4B0082), // Indigo
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🎊 Reduced Confetti
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            emissionFrequency: 0.03, // reduced
            numberOfParticles: 15, // reduced count
            gravity: 0.3,
            colors: const [
              Color(0xFFFFC107),
              Color(0xFF00E5FF),
              Color(0xFF4CAF50),
              Colors.white,
            ],
          ),

          // ✅ Enlarged Tick GIF with Pulse
          ScaleTransition(
            scale: _animationController,
            child: Image.asset(
              'assets/images/ticks.gif',
              width: screenWidth * 0.65,
              height: screenWidth * 0.65,
              fit: BoxFit.contain,
            ),
          ),

          // 📝 Success Text (slightly smaller)
          Positioned(
            bottom: screenHeight * 0.12,
            child: Column(
              children: [
                Text(
                  '✅ Order Placed Successfully!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lexend(
                    fontSize: screenWidth * 0.058, // smaller
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 6,
                        color: Colors.black38,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Your order has been confirmed.\nThank you for shopping with us!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.lexend(
                    fontSize: screenWidth * 0.047, // slightly smaller
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
