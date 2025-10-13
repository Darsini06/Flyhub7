// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:flyhub/FindJobs.dart';
// import 'package:flyhub/OrderDetails.dart';
// import 'package:flyhub/RegistrationDetails.dart';
// import 'package:flyhub/Template/Template1.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:shimmer/shimmer.dart';
//
// import '../../CommonClass/ApiClass.dart';
// import '../../CommonClass/Utils.dart';
// import '../../DroneDetailPage.dart';
// import '../../MyCartPage.dart';
// import '../../Template/Template2.dart';
// import '../../Template/Template3.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   final ApiClass _apiClass = ApiClass();
//   int _selectedIndex = 0;
//   late SharedPreferences pref;
//
//   var homeData = [];
//   bool isInternet = true;
//   var icon1 = "";
//   var icon2 = "";
//   var textdata = "";
//   var categories = [];
//
//   var featuredDrones = [];
//   var feature = "";
//
//   List<Widget> preloadedWidgets = [];
//
//   bool isLoading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     gethomedata();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: ListView(
//           children: [
//             Container(
//               color: Color(0xFF1A0A5B), // dark purple background
//               padding: EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       GestureDetector(
//                           onTap : (){
//                             Navigator.push(context, MaterialPageRoute(builder: (context)=> OrderDetails()));
//                           },
//                           child: Icon(Icons.menu, color: Colors.white)),
//                       Row(
//                         children: [
//                           GestureDetector(
//                               onTap:(){
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (context) =>  MyCartPage()),
//                                 );
//
//                               },
//                               child: Icon(Icons.shopping_cart, color: Colors.white)),
//                           SizedBox(width: 20),
//                           Icon(Icons.notifications, color: Colors.white),
//                         ],
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       SvgPicture.asset(
//                         'assets/images/flyhubicon.svg',
//                         width: 65,
//                         height: 65,
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: 20),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     child: TextField(
//                       style: GoogleFonts.lexend(fontSize: 14),
//                       decoration: InputDecoration(
//                         filled: true,
//                         fillColor: Colors.white,
//                         prefixIcon: Icon(Icons.search, size: 20),
//                         hintText: "Search drones,pilots,services...",
//                         hintStyle: GoogleFonts.lexend(fontSize: 14),
//                         suffixIcon: Icon(Icons.mic, size: 20),
//                         contentPadding: EdgeInsets.symmetric(
//                           vertical: 5,
//                           horizontal: 5,
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(10),
//                           borderSide: BorderSide.none,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             if (isLoading)
//               shimmerContent()
//             else
//               ...preloadedWidgets,
//           ],
//         ),
//       ),
//     );
//   }
//
//   void preloadWidgets() async {
//     pref = await SharedPreferences.getInstance();
//     List<Widget> widgets = [];
//
//     for (var currentItem in homeData) {
//       switch (currentItem['template']) {
//         case 'template_1':
//           widgets.add(Template1(items: currentItem['items']));
//           break;
//         case 'template_2':
//           widgets.add(
//             Template2(
//               title: currentItem['title'],
//               appBar_title: currentItem['form_top'],
//               form_title: currentItem['form_title'],
//               rightImg: currentItem['right_img'],
//               leftImg: currentItem['left_img'],
//               items: currentItem['items'],
//             ),
//           );
//           break;
//         case 'template_3':
//           widgets.add(
//             Template3(
//               featureTitle: currentItem['title'] ?? '',
//               featuredDrones: currentItem['items'],
//             ),
//           );
//           break;
//
//         default:
//           widgets.add(SizedBox.shrink());
//           break;
//       }
//     }
//
//     if (mounted) {
//       setState(() {
//         preloadedWidgets = widgets;
//       });
//     }
//   }
//
//   Future<dynamic> gethomedata() async {
//     if (await Utils.checkInternetConnection()) {
//       isInternet = true;
//       isLoading = true;
//       var response = await _apiClass.gethomedata();
//       if (response["status"] == "success" && response["items"] is List) {
//         homeData = response["items"];
//         isLoading = false;
//         setState(() {});
//       } else {
//         print("Unexpected data format: ${response['items']}");
//       }
//       preloadWidgets();
//     } else {
//       isInternet = false;
//       Utils.bottomToast(context, "Check your Internet Connection");
//     }
//   }
//
//
//   Widget shimmerContent() {
//     return Shimmer.fromColors(
//       baseColor: Colors.grey.shade300,
//       highlightColor: Colors.grey.shade100,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Grid Items (Icons with labels)
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
//             child: GridView.builder(
//               itemCount: 8,
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 4,
//                 mainAxisSpacing: 16,
//                 crossAxisSpacing: 16,
//                 childAspectRatio: 0.85,
//               ),
//               itemBuilder: (_, __) => Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Container(
//                     height: 48,
//                     width: 48,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Container(
//                     height: 10,
//                     width: 40,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // Register Card Button (Full-width shimmer)
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             child: Container(
//               height: 120,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//           ),
//
//           // Featured Drones shimmer cards
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: SizedBox(
//               height: 200,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 itemCount: 3,
//                 separatorBuilder: (_, __) => const SizedBox(width: 16),
//                 itemBuilder: (_, __) => Container(
//                   width: 160,
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 30),
//         ],
//       ),
//     );
//   }
//
//
// }


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flyhub/MenuPage.dart';
import 'package:flyhub/BuyerDetails/MyCartPage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../../CommonClass/ApiClass.dart';
import '../../CommonClass/Utils.dart';
import '../../Template/Template1.dart';
import '../../Template/Template2.dart';
import '../../Template/Template3.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ApiClass _apiClass = ApiClass();
  int _selectedIndex = 0;
  late SharedPreferences pref;

  var homeData = [];
  bool isInternet = true;
  List<Widget> preloadedWidgets = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getHomeData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,               // <-- Attach the scaffold key
      drawer: const MenuPage(),        // <-- Sidebar drawer
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          children: [
            // Header
            Container(
              color: const Color(0xFF1A0A5B),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () => _scaffoldKey.currentState?.openDrawer(),
                        child: const Icon(Icons.menu, color: Colors.white),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => MyCartPage()),
                              );
                            },
                            child: const Icon(Icons.shopping_cart, color: Colors.white),
                          ),
                          const SizedBox(width: 20),
                          const Icon(Icons.notifications, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/images/flyhubicon.svg',
                        width: 65,
                        height: 65,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: TextField(
                      style: GoogleFonts.lexend(fontSize: 14),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        prefixIcon: const Icon(Icons.search, size: 20),
                        hintText: "Search drones,pilots,services...",
                        hintStyle: GoogleFonts.lexend(fontSize: 14),
                        suffixIcon: const Icon(Icons.mic, size: 20),
                        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Body content
            if (isLoading)
              shimmerContent()
            else
              ...preloadedWidgets,
          ],
        ),
      ),
    );
  }

  void preloadWidgets() async {
    pref = await SharedPreferences.getInstance();
    List<Widget> widgets = [];

    for (var currentItem in homeData) {
      switch (currentItem['template']) {
        case 'template_1':
          widgets.add(Template1(items: currentItem['items']));
          break;
        case 'template_2':
          widgets.add(Template2(
            title: currentItem['title'],
            appBar_title: currentItem['form_top'],
            form_title: currentItem['form_title'],
            rightImg: currentItem['right_img'],
            leftImg: currentItem['left_img'],
            items: currentItem['items'],
          ));
          break;
        case 'template_3':
          widgets.add(Template3(
            featureTitle: currentItem['title'] ?? '',
            featuredDrones: currentItem['items'],
          ));
          break;
        default:
          widgets.add(const SizedBox.shrink());
      }
    }

    if (mounted) {
      setState(() {
        preloadedWidgets = widgets;
      });
    }
  }

  Future<void> getHomeData() async {
    if (await Utils.checkInternetConnection()) {
      isInternet = true;
      isLoading = true;
      var response = await _apiClass.gethomedata();
      if (response["status"] == "success" && response["items"] is List) {
        homeData = response["items"];
        isLoading = false;
        setState(() {});
      }
      preloadWidgets();
    } else {
      isInternet = false;
      Utils.bottomToast(context, "Check your Internet Connection");
    }
  }

  Widget shimmerContent() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Example placeholder for grid items
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: GridView.builder(
              itemCount: 8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (_, __) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(height: 48, width: 48, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12))),
                  const SizedBox(height: 6),
                  Container(height: 10, width: 40, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}