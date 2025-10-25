// import 'package:flutter/material.dart';
//
// // import 'Bottoms/MarketPage.dart';
// import 'Bottoms/MarketPage.dart';
// import 'Bottoms/PilotPage.dart';
// import 'Bottoms/SellerPage.dart';
// import 'Bottoms/RentalsPage.dart';
// import 'Bottoms/homescreen.dart';
// import 'Bottoms/BuyerProfilePage.dart';
//
// class Dynamichome extends StatefulWidget {
//   final int selectedIndex;
//
//   const Dynamichome({required this.selectedIndex});
//
//   @override
//   _DynamichomeState createState() => _DynamichomeState();
// }
//
// class _DynamichomeState extends State<Dynamichome> {
//   int _selectedIndex = 0;
//
//   final List<Widget> _screens = [
//     HomeScreen(), // Your existing home content
//     MarketPage(), // This will be your market page (from the screenshot)
//     PilotPage(),
//     RentalsPage(),
//     BuyerProfilePage(),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() => _selectedIndex = index);
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     indexSelection();
//   }
//
//   void indexSelection() {
//     setState(() {
//       _selectedIndex = widget.selectedIndex;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return PopScope(
//       canPop: _selectedIndex == 0, // Only allow pop if already at index 0
//       onPopInvoked: (bool didPop) {
//         if (!didPop && _selectedIndex != 0) {
//           // If not at index 0 and pop was attempted, navigate to index 0 instead
//           setState(() {
//             _selectedIndex = 0;
//           });
//         }
//       },
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: IndexedStack(index: _selectedIndex, children: _screens),
//         bottomNavigationBar: BottomNavigationBar(
//           elevation: 20,
//           backgroundColor: Colors.white,
//           currentIndex: _selectedIndex,
//           onTap: _onItemTapped,
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: Colors.black, // selected icon = black
//           unselectedItemColor: Colors.deepPurple, // all others = purple
//           items: [
//             BottomNavigationBarItem(
//               icon: Icon(Icons.home,
//                   color:
//                       _selectedIndex == 0 ? Colors.black : Colors.deepPurple),
//               label: 'Home',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.shopping_bag,
//                   color:
//                       _selectedIndex == 1 ? Colors.black : Colors.deepPurple),
//               label: 'Market',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.person_pin,
//                   color:
//                       _selectedIndex == 2 ? Colors.black : Colors.deepPurple),
//               label: 'Pilot',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.car_rental,
//                   color:
//                       _selectedIndex == 3 ? Colors.black : Colors.deepPurple),
//               label: 'Rentals',
//             ),
//             BottomNavigationBarItem(
//               icon: Icon(Icons.person,
//                   color:
//                       _selectedIndex == 4 ? Colors.black : Colors.deepPurple),
//               label: 'Profile',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

// Import Bottom Pages
import 'Bottoms/MarketPage.dart';
import 'Bottoms/PilotPage.dart';
import 'Bottoms/SellerPage.dart';
import 'Bottoms/RentalsPage.dart';
import 'Bottoms/homescreen.dart';
import 'Bottoms/BuyerProfilePage.dart';

class Dynamichome extends StatefulWidget {
  final int selectedIndex;

  const Dynamichome({required this.selectedIndex, Key? key}) : super(key: key);

  @override
  _DynamichomeState createState() => _DynamichomeState();
}

class _DynamichomeState extends State<Dynamichome> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    MarketPage(),
    PilotPage(),
    RentalsPage(),
    BuyerProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        elevation: 20,
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black, // Selected = black
        unselectedItemColor: Colors.deepPurple, // Unselected = purple
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), // ⚠️ Remove color here
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Market',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_pin),
            label: 'Pilot',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.car_rental),
            label: 'Rentals',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
