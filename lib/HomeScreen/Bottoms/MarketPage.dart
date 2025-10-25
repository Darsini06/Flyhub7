// // // // // // import 'dart:convert';
// // // // // // import 'package:cached_network_image/cached_network_image.dart';
// // // // // // import 'package:flutter/material.dart';
// // // // // // import 'package:google_fonts/google_fonts.dart';
// // // // // // import 'package:graphql_flutter/graphql_flutter.dart';
// // // // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // // // import '../../DroneDetailPage.dart';
// // // // // // import '../../BuyerDetails/MyCartPage.dart';
// // // // // //
// // // // // // class MarketPage extends StatefulWidget {
// // // // // //   @override
// // // // // //   State<MarketPage> createState() => _MarketPageState();
// // // // // // }
// // // // // //
// // // // // // class _MarketPageState extends State<MarketPage>
// // // // // //     with SingleTickerProviderStateMixin {
// // // // // //   late TabController _mainTabController;
// // // // // //
// // // // // //   List<dynamic> drones = [];
// // // // // //   List<dynamic> parts = [];
// // // // // //   List<dynamic> accessories = [];
// // // // // //
// // // // // //   bool isLoading = true;
// // // // // //   String selectedPriceFilter = 'None';
// // // // // //   // final String backendUrl = 'http://192.168.0.103:5001/graphql';
// // // // // //   final String backendUrl = 'http://192.168.1.110:5001/graphql';
// // // // // //   final Set<int> favoriteItems = {};
// // // // // //   final Map<int, dynamic> favoriteData = {};
// // // // // //
// // // // // //   int cartCount = 0;
// // // // // //
// // // // // //   String searchQuery = '';
// // // // // //   List<dynamic> filteredDrones = [];
// // // // // //   List<dynamic> filteredParts = [];
// // // // // //   List<dynamic> filteredAccessories = [];
// // // // // //
// // // // // //   final Color primaryColor = const Color(0xFF1A0A5B); // 🎨 Theme color
// // // // // //
// // // // // //   @override
// // // // // //   void initState() {
// // // // // //     super.initState();
// // // // // //     _mainTabController = TabController(length: 3, vsync: this);
// // // // // //     _loadFavorites();
// // // // // //     _loadCartCount();
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   void didChangeDependencies() {
// // // // // //     super.didChangeDependencies();
// // // // // //     fetchAllData();
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   void dispose() {
// // // // // //     _mainTabController.dispose();
// // // // // //     super.dispose();
// // // // // //   }
// // // // // //
// // // // // //   Future<void> _loadCartCount() async {
// // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // //     final saved = prefs.getString('cart') ?? '[]';
// // // // // //     final cartItems = jsonDecode(saved);
// // // // // //     setState(() => cartCount = cartItems.length);
// // // // // //   }
// // // // // //
// // // // // //   Future<void> _loadFavorites() async {
// // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // //     final saved = prefs.getString('wishlist');
// // // // // //     if (saved != null) {
// // // // // //       final decoded = jsonDecode(saved) as List;
// // // // // //       for (var item in decoded) {
// // // // // //         favoriteItems.add(item['id']);
// // // // // //         favoriteData[item['id']] = item;
// // // // // //       }
// // // // // //       setState(() {});
// // // // // //     }
// // // // // //   }
// // // // // //
// // // // // //   Future<void> _saveFavorites() async {
// // // // // //     final prefs = await SharedPreferences.getInstance();
// // // // // //     await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
// // // // // //   }
// // // // // //
// // // // // //   final String getDronesQuery =
// // // // // //       '''query { drones { name brand price description image quantity status } }''';
// // // // // //   final String getPartsQuery =
// // // // // //       '''query { parts { name brand price description image quantity status } }''';
// // // // // //   final String getAccessoriesQuery =
// // // // // //       '''query { accessories { name brand price description image quantity status } }''';
// // // // // //
// // // // // //   Future<void> fetchAllData() async {
// // // // // //     setState(() => isLoading = true);
// // // // // //     try {
// // // // // //       final HttpLink httpLink = HttpLink(backendUrl);
// // // // // //       final GraphQLClient client = GraphQLClient(
// // // // // //         cache: GraphQLCache(store: InMemoryStore()),
// // // // // //         link: httpLink,
// // // // // //       );
// // // // // //
// // // // // //       final dronesRes = await client.query(
// // // // // //         QueryOptions(
// // // // // //           document: gql(getDronesQuery),
// // // // // //           fetchPolicy: FetchPolicy.noCache,
// // // // // //         ),
// // // // // //       );
// // // // // //       final partsRes = await client.query(
// // // // // //         QueryOptions(
// // // // // //           document: gql(getPartsQuery),
// // // // // //           fetchPolicy: FetchPolicy.noCache,
// // // // // //         ),
// // // // // //       );
// // // // // //       final accRes = await client.query(
// // // // // //         QueryOptions(
// // // // // //           document: gql(getAccessoriesQuery),
// // // // // //           fetchPolicy: FetchPolicy.noCache,
// // // // // //         ),
// // // // // //       );
// // // // // //
// // // // // //       setState(() {
// // // // // //         drones = dronesRes.data?['drones'] ?? [];
// // // // // //         parts = partsRes.data?['parts'] ?? [];
// // // // // //         accessories = accRes.data?['accessories'] ?? [];
// // // // // //
// // // // // //         filteredDrones = drones;
// // // // // //         filteredParts = parts;
// // // // // //         filteredAccessories = accessories;
// // // // // //
// // // // // //         isLoading = false;
// // // // // //       });
// // // // // //     } catch (e) {
// // // // // //       print("❌ Error fetching data: $e");
// // // // // //       ScaffoldMessenger.of(
// // // // // //         context,
// // // // // //       ).showSnackBar(SnackBar(content: Text("Error: $e")));
// // // // // //       setState(() => isLoading = false);
// // // // // //     }
// // // // // //   }
// // // // // //
// // // // // //   void _searchProducts(String query) {
// // // // // //     setState(() {
// // // // // //       searchQuery = query.toLowerCase();
// // // // // //       filteredDrones = drones
// // // // // //           .where(
// // // // // //             (item) =>
// // // // // //                 item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // // // //                 item['brand'].toString().toLowerCase().contains(searchQuery),
// // // // // //           )
// // // // // //           .toList();
// // // // // //       filteredParts = parts
// // // // // //           .where(
// // // // // //             (item) =>
// // // // // //                 item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // // // //                 item['brand'].toString().toLowerCase().contains(searchQuery),
// // // // // //           )
// // // // // //           .toList();
// // // // // //       filteredAccessories = accessories
// // // // // //           .where(
// // // // // //             (item) =>
// // // // // //                 item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // // // //                 item['brand'].toString().toLowerCase().contains(searchQuery),
// // // // // //           )
// // // // // //           .toList();
// // // // // //     });
// // // // // //   }
// // // // // //
// // // // // //   void _showFilterBottomSheet(
// // // // // //     Function(List<dynamic>) onUpdate,
// // // // // //     List<dynamic> items,
// // // // // //   ) {
// // // // // //     final brands = items
// // // // // //         .map((item) => item['brand'])
// // // // // //         .where((brand) => brand != null && brand.toString().trim().isNotEmpty)
// // // // // //         .toSet()
// // // // // //         .toList();
// // // // // //
// // // // // //     String selectedFilterType = 'Price';
// // // // // //     List<String> selectedBrands = [];
// // // // // //
// // // // // //     showModalBottomSheet(
// // // // // //       context: context,
// // // // // //       isScrollControlled: true,
// // // // // //       shape: const RoundedRectangleBorder(
// // // // // //         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
// // // // // //       ),
// // // // // //       builder: (_) {
// // // // // //         return StatefulBuilder(
// // // // // //           builder: (context, setModalState) {
// // // // // //             return Padding(
// // // // // //               padding: const EdgeInsets.all(20),
// // // // // //               child: Column(
// // // // // //                 mainAxisSize: MainAxisSize.min,
// // // // // //                 children: [
// // // // // //                   Container(
// // // // // //                     width: 50,
// // // // // //                     height: 4,
// // // // // //                     decoration: BoxDecoration(
// // // // // //                       color: Colors.grey[400],
// // // // // //                       borderRadius: BorderRadius.circular(2),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                   const SizedBox(height: 16),
// // // // // //                   Row(
// // // // // //                     mainAxisAlignment: MainAxisAlignment.center,
// // // // // //                     children: [
// // // // // //                       ChoiceChip(
// // // // // //                         label: const Text('Price'),
// // // // // //                         selected: selectedFilterType == 'Price',
// // // // // //                         selectedColor: primaryColor,
// // // // // //                         labelStyle: TextStyle(
// // // // // //                           color: selectedFilterType == 'Price'
// // // // // //                               ? Colors.white
// // // // // //                               : Colors.black,
// // // // // //                         ),
// // // // // //                         onSelected: (_) =>
// // // // // //                             setModalState(() => selectedFilterType = 'Price'),
// // // // // //                       ),
// // // // // //                       const SizedBox(width: 12),
// // // // // //                       ChoiceChip(
// // // // // //                         label: const Text('Brand'),
// // // // // //                         selected: selectedFilterType == 'Brand',
// // // // // //                         selectedColor: primaryColor,
// // // // // //                         labelStyle: TextStyle(
// // // // // //                           color: selectedFilterType == 'Brand'
// // // // // //                               ? Colors.white
// // // // // //                               : Colors.black,
// // // // // //                         ),
// // // // // //                         onSelected: (_) =>
// // // // // //                             setModalState(() => selectedFilterType = 'Brand'),
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                   const SizedBox(height: 20),
// // // // // //                   if (selectedFilterType == 'Price')
// // // // // //                     Column(
// // // // // //                       children: [
// // // // // //                         for (var option in [
// // // // // //                           'None',
// // // // // //                           'Low to High',
// // // // // //                           'High to Low',
// // // // // //                         ])
// // // // // //                           ListTile(
// // // // // //                             leading: Icon(
// // // // // //                               option == 'Low to High'
// // // // // //                                   ? Icons.arrow_upward
// // // // // //                                   : option == 'High to Low'
// // // // // //                                       ? Icons.arrow_downward
// // // // // //                                       : Icons.filter_alt_outlined,
// // // // // //                               color: Colors.black87,
// // // // // //                             ),
// // // // // //                             title: Text(
// // // // // //                               option,
// // // // // //                               style: GoogleFonts.lexend(fontSize: 15),
// // // // // //                             ),
// // // // // //                             onTap: () {
// // // // // //                               Navigator.pop(context);
// // // // // //                               _applyFilter(option, items, onUpdate);
// // // // // //                             },
// // // // // //                             selected: selectedPriceFilter == option,
// // // // // //                           ),
// // // // // //                       ],
// // // // // //                     ),
// // // // // //                   if (selectedFilterType == 'Brand')
// // // // // //                     Column(
// // // // // //                       crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                       children: [
// // // // // //                         if (brands.isEmpty)
// // // // // //                           Text(
// // // // // //                             "No brands found 😶",
// // // // // //                             style: GoogleFonts.lexend(color: Colors.grey),
// // // // // //                           ),
// // // // // //                         if (brands.isNotEmpty)
// // // // // //                           ...brands.map((brand) {
// // // // // //                             final isSelected = selectedBrands.contains(brand);
// // // // // //                             return CheckboxListTile(
// // // // // //                               activeColor: primaryColor,
// // // // // //                               value: isSelected,
// // // // // //                               title: Text(
// // // // // //                                 brand,
// // // // // //                                 style: GoogleFonts.lexend(fontSize: 15),
// // // // // //                               ),
// // // // // //                               onChanged: (checked) {
// // // // // //                                 setModalState(() {
// // // // // //                                   if (checked == true) {
// // // // // //                                     selectedBrands.add(brand);
// // // // // //                                   } else {
// // // // // //                                     selectedBrands.remove(brand);
// // // // // //                                   }
// // // // // //                                 });
// // // // // //                               },
// // // // // //                             );
// // // // // //                           }).toList(),
// // // // // //                         const Divider(),
// // // // // //                         Row(
// // // // // //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// // // // // //                           children: [
// // // // // //                             TextButton.icon(
// // // // // //                               onPressed: () async {
// // // // // //                                 setModalState(() => selectedBrands.clear());
// // // // // //                                 Navigator.pop(context);
// // // // // //                                 await fetchAllData();
// // // // // //                               },
// // // // // //                               icon: const Icon(
// // // // // //                                 Icons.clear_all,
// // // // // //                                 color: Colors.redAccent,
// // // // // //                               ),
// // // // // //                               label: Text(
// // // // // //                                 "Clear",
// // // // // //                                 style: GoogleFonts.lexend(
// // // // // //                                   color: Colors.redAccent,
// // // // // //                                   fontWeight: FontWeight.w500,
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                             ElevatedButton.icon(
// // // // // //                               style: ElevatedButton.styleFrom(
// // // // // //                                 backgroundColor: primaryColor,
// // // // // //                                 shape: RoundedRectangleBorder(
// // // // // //                                   borderRadius: BorderRadius.circular(10),
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                               onPressed: () {
// // // // // //                                 if (selectedBrands.isEmpty) {
// // // // // //                                   onUpdate(items);
// // // // // //                                 } else {
// // // // // //                                   final filtered = items
// // // // // //                                       .where(
// // // // // //                                         (item) => selectedBrands.contains(
// // // // // //                                           item['brand'],
// // // // // //                                         ),
// // // // // //                                       )
// // // // // //                                       .toList();
// // // // // //                                   onUpdate(filtered);
// // // // // //                                 }
// // // // // //                                 Navigator.pop(context);
// // // // // //                               },
// // // // // //                               icon: const Icon(
// // // // // //                                 Icons.check,
// // // // // //                                 color: Colors.white,
// // // // // //                               ),
// // // // // //                               label: Text(
// // // // // //                                 "Apply",
// // // // // //                                 style: GoogleFonts.lexend(
// // // // // //                                   color: Colors.white,
// // // // // //                                   fontWeight: FontWeight.w500,
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ],
// // // // // //                     ),
// // // // // //                 ],
// // // // // //               ),
// // // // // //             );
// // // // // //           },
// // // // // //         );
// // // // // //       },
// // // // // //     );
// // // // // //   }
// // // // // //
// // // // // //   void _applyFilter(
// // // // // //     String label,
// // // // // //     List<dynamic> items,
// // // // // //     Function(List<dynamic>) onUpdate,
// // // // // //   ) {
// // // // // //     setState(() {
// // // // // //       selectedPriceFilter = label;
// // // // // //       var sorted = List.from(items);
// // // // // //       if (label == 'Low to High') {
// // // // // //         sorted.sort((a, b) => (a['price'] ?? 0).compareTo(b['price'] ?? 0));
// // // // // //       } else if (label == 'High to Low') {
// // // // // //         sorted.sort((a, b) => (b['price'] ?? 0).compareTo(a['price'] ?? 0));
// // // // // //       }
// // // // // //       onUpdate(sorted);
// // // // // //     });
// // // // // //   }
// // // // // //
// // // // // //   Widget buildTabView(List<dynamic> items) {
// // // // // //     if (items.isEmpty) {
// // // // // //       return const Center(child: Text("No products found 😶"));
// // // // // //     }
// // // // // //
// // // // // //     return RefreshIndicator(
// // // // // //       onRefresh: fetchAllData, // ✅ Pull-to-refresh
// // // // // //       child: GridView.builder(
// // // // // //         padding: const EdgeInsets.all(12),
// // // // // //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // // // // //           crossAxisCount: 2,
// // // // // //           childAspectRatio: 0.65,
// // // // // //           crossAxisSpacing: 12,
// // // // // //           mainAxisSpacing: 12,
// // // // // //         ),
// // // // // //         itemCount: items.length,
// // // // // //         itemBuilder: (context, index) {
// // // // // //           final item = items[index];
// // // // // //           final id = item['id'];
// // // // // //           final isFav = favoriteItems.contains(id);
// // // // // //
// // // // // //           return GestureDetector(
// // // // // //             onTap: () {
// // // // // //               Navigator.push(
// // // // // //                 context,
// // // // // //                 MaterialPageRoute(
// // // // // //                   builder: (_) => DroneDetailPage(drone: item, Drone: null),
// // // // // //                 ),
// // // // // //               );
// // // // // //             },
// // // // // //             child: Card(
// // // // // //               shape: RoundedRectangleBorder(
// // // // // //                 borderRadius: BorderRadius.circular(12),
// // // // // //               ),
// // // // // //               elevation: 3,
// // // // // //               child: Stack(
// // // // // //                 children: [
// // // // // //                   Column(
// // // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                     children: [
// // // // // //                       Expanded(
// // // // // //                         child: ClipRRect(
// // // // // //                           borderRadius: const BorderRadius.vertical(
// // // // // //                             top: Radius.circular(12),
// // // // // //                           ),
// // // // // //                           child: CachedNetworkImage(
// // // // // //                             imageUrl: item['image'] ?? '',
// // // // // //                             fit: BoxFit.cover,
// // // // // //                             width: double.infinity,
// // // // // //                             placeholder: (context, url) => const Center(
// // // // // //                               child: CircularProgressIndicator(),
// // // // // //                             ),
// // // // // //                             errorWidget: (context, url, error) =>
// // // // // //                                 const Icon(Icons.error),
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                       Padding(
// // // // // //                         padding: const EdgeInsets.all(8),
// // // // // //                         child: Column(
// // // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // // //                           children: [
// // // // // //                             Text(
// // // // // //                               item['name'] ?? '',
// // // // // //                               style: GoogleFonts.lexend(
// // // // // //                                 fontWeight: FontWeight.bold,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                             Text(
// // // // // //                               item['brand'] ?? '',
// // // // // //                               style: GoogleFonts.lexend(
// // // // // //                                 color: Colors.grey[600],
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                             const SizedBox(height: 5),
// // // // // //                             Row(
// // // // // //                               children: List.generate(
// // // // // //                                 5,
// // // // // //                                 (index) => const Icon(
// // // // // //                                   Icons.star,
// // // // // //                                   size: 15,
// // // // // //                                   color: Colors.orangeAccent,
// // // // // //                                 ),
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                             const SizedBox(height: 6),
// // // // // //                             Text(
// // // // // //                               "₹${item['price'] ?? 0}",
// // // // // //                               style: GoogleFonts.lexend(
// // // // // //                                 fontWeight: FontWeight.bold,
// // // // // //                                 fontSize: 16,
// // // // // //                               ),
// // // // // //                             ),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                   Positioned(
// // // // // //                     top: 10,
// // // // // //                     right: 10,
// // // // // //                     child: GestureDetector(
// // // // // //                       onTap: () async {
// // // // // //                         if (isFav) {
// // // // // //                           favoriteItems.remove(id);
// // // // // //                           favoriteData.remove(id);
// // // // // //                         } else {
// // // // // //                           favoriteItems.add(id);
// // // // // //                           favoriteData[id] = item;
// // // // // //                         }
// // // // // //                         await _saveFavorites();
// // // // // //                         setState(() {});
// // // // // //                       },
// // // // // //                       child: AnimatedContainer(
// // // // // //                         duration: const Duration(milliseconds: 250),
// // // // // //                         decoration: BoxDecoration(
// // // // // //                           shape: BoxShape.circle,
// // // // // //                           color: Colors.white.withOpacity(0.9),
// // // // // //                           boxShadow: [
// // // // // //                             BoxShadow(color: Colors.black26, blurRadius: 4),
// // // // // //                           ],
// // // // // //                         ),
// // // // // //                         padding: const EdgeInsets.all(6),
// // // // // //                         child: Icon(
// // // // // //                           Icons.favorite_border,
// // // // // //                           color: Color(0xFF1A0A5B),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                     ),
// // // // // //                   ),
// // // // // //                 ],
// // // // // //               ),
// // // // // //             ),
// // // // // //           );
// // // // // //         },
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // //
// // // // // //   @override
// // // // // //   Widget build(BuildContext context) {
// // // // // //     return Scaffold(
// // // // // //       body: SafeArea(
// // // // // //         child: DefaultTabController(
// // // // // //           length: 3,
// // // // // //           child: NestedScrollView(
// // // // // //             headerSliverBuilder: (_, __) => [
// // // // // //               SliverAppBar(
// // // // // //                 pinned: true,
// // // // // //                 backgroundColor: Colors.white,
// // // // // //                 foregroundColor: Colors.black,
// // // // // //                 title: Text(
// // // // // //                   "Products",
// // // // // //                   style: GoogleFonts.lexend(fontWeight: FontWeight.w600),
// // // // // //                 ),
// // // // // //                 actions: [
// // // // // //                   IconButton(
// // // // // //                     icon: const Icon(
// // // // // //                       Icons.favorite_border,
// // // // // //                       color: Color(0xFF1A0A5B),
// // // // // //                     ),
// // // // // //                     onPressed: () async {
// // // // // //                       await Navigator.push(
// // // // // //                         context,
// // // // // //                         MaterialPageRoute(builder: (_) => MyCartPage()),
// // // // // //                       );
// // // // // //                     },
// // // // // //                   ),
// // // // // //                   Stack(
// // // // // //                     children: [
// // // // // //                       IconButton(
// // // // // //                         icon: Icon(
// // // // // //                           Icons.shopping_cart_outlined,
// // // // // //                           color: primaryColor,
// // // // // //                         ),
// // // // // //                         onPressed: () async {
// // // // // //                           await Navigator.push(
// // // // // //                             context,
// // // // // //                             MaterialPageRoute(
// // // // // //                               builder: (_) => const MyCartPage(),
// // // // // //                             ),
// // // // // //                           );
// // // // // //                           _loadCartCount();
// // // // // //                         },
// // // // // //                       ),
// // // // // //                       if (cartCount > 0)
// // // // // //                         Positioned(
// // // // // //                           right: 6,
// // // // // //                           top: 6,
// // // // // //                           child: Container(
// // // // // //                             padding: const EdgeInsets.all(3),
// // // // // //                             decoration: BoxDecoration(
// // // // // //                               color: Colors.redAccent,
// // // // // //                               borderRadius: BorderRadius.circular(10),
// // // // // //                             ),
// // // // // //                             constraints: const BoxConstraints(
// // // // // //                               minWidth: 16,
// // // // // //                               minHeight: 16,
// // // // // //                             ),
// // // // // //                             child: Text(
// // // // // //                               '$cartCount',
// // // // // //                               style: const TextStyle(
// // // // // //                                 color: Colors.white,
// // // // // //                                 fontSize: 10,
// // // // // //                                 fontWeight: FontWeight.bold,
// // // // // //                               ),
// // // // // //                               textAlign: TextAlign.center,
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                   IconButton(
// // // // // //                     icon: Icon(Icons.filter_list_rounded, color: primaryColor),
// // // // // //                     onPressed: () {
// // // // // //                       int tab = _mainTabController.index;
// // // // // //                       List<dynamic> current = tab == 0
// // // // // //                           ? drones
// // // // // //                           : tab == 1
// // // // // //                               ? parts
// // // // // //                               : accessories;
// // // // // //                       _showFilterBottomSheet((sorted) {
// // // // // //                         setState(() {
// // // // // //                           if (tab == 0) filteredDrones = sorted;
// // // // // //                           if (tab == 1) filteredParts = sorted;
// // // // // //                           if (tab == 2) filteredAccessories = sorted;
// // // // // //                         });
// // // // // //                       }, current);
// // // // // //                     },
// // // // // //                   ),
// // // // // //                 ],
// // // // // //                 bottom: PreferredSize(
// // // // // //                   preferredSize: const Size.fromHeight(100),
// // // // // //                   child: Column(
// // // // // //                     children: [
// // // // // //                       Padding(
// // // // // //                         padding: const EdgeInsets.symmetric(
// // // // // //                           horizontal: 16,
// // // // // //                           vertical: 8,
// // // // // //                         ),
// // // // // //                         child: TextField(
// // // // // //                           onChanged: _searchProducts,
// // // // // //                           decoration: InputDecoration(
// // // // // //                             hintText: "Search by name or brand...",
// // // // // //                             prefixIcon: Icon(Icons.search, color: primaryColor),
// // // // // //                             border: OutlineInputBorder(
// // // // // //                               borderRadius: BorderRadius.circular(12),
// // // // // //                               borderSide: BorderSide.none,
// // // // // //                             ),
// // // // // //                             filled: true,
// // // // // //                             fillColor: Colors.grey[200],
// // // // // //                             contentPadding: const EdgeInsets.symmetric(
// // // // // //                               vertical: 0,
// // // // // //                               horizontal: 16,
// // // // // //                             ),
// // // // // //                           ),
// // // // // //                         ),
// // // // // //                       ),
// // // // // //                       TabBar(
// // // // // //                         controller: _mainTabController,
// // // // // //                         labelColor: primaryColor,
// // // // // //                         unselectedLabelColor: Color(0xFF1A0A5B),
// // // // // //                         indicatorColor: primaryColor,
// // // // // //                         tabs: const [
// // // // // //                           Tab(text: 'All Drones'),
// // // // // //                           Tab(text: 'Parts'),
// // // // // //                           Tab(text: 'Accessories'),
// // // // // //                         ],
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //                 ),
// // // // // //               ),
// // // // // //             ],
// // // // // //             body: isLoading
// // // // // //                 ? const Center(child: CircularProgressIndicator())
// // // // // //                 : TabBarView(
// // // // // //                     controller: _mainTabController,
// // // // // //                     children: [
// // // // // //                       buildTabView(
// // // // // //                         filteredDrones.isEmpty && searchQuery.isEmpty
// // // // // //                             ? drones
// // // // // //                             : filteredDrones,
// // // // // //                       ),
// // // // // //                       buildTabView(
// // // // // //                         filteredParts.isEmpty && searchQuery.isEmpty
// // // // // //                             ? parts
// // // // // //                             : filteredParts,
// // // // // //                       ),
// // // // // //                       buildTabView(
// // // // // //                         filteredAccessories.isEmpty && searchQuery.isEmpty
// // // // // //                             ? accessories
// // // // // //                             : filteredAccessories,
// // // // // //                       ),
// // // // // //                     ],
// // // // // //                   ),
// // // // // //           ),
// // // // // //         ),
// // // // // //       ),
// // // // // //     );
// // // // // //   }
// // // // // // }
// // // // // import 'dart:convert';
// // // // // import 'package:cached_network_image/cached_network_image.dart';
// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:google_fonts/google_fonts.dart';
// // // // // import 'package:graphql_flutter/graphql_flutter.dart';
// // // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // // import '../../DroneDetailPage.dart';
// // // // // import '../../BuyerDetails/MyCartPage.dart';
// // // // //
// // // // // class MarketPage extends StatefulWidget {
// // // // //   @override
// // // // //   State<MarketPage> createState() => _MarketPageState();
// // // // // }
// // // // //
// // // // // class _MarketPageState extends State<MarketPage>
// // // // //     with SingleTickerProviderStateMixin {
// // // // //   late TabController _mainTabController;
// // // // //
// // // // //   List<dynamic> drones = [];
// // // // //   List<dynamic> parts = [];
// // // // //   List<dynamic> accessories = [];
// // // // //
// // // // //   bool isLoading = true;
// // // // //   String selectedPriceFilter = 'None';
// // // // //   final String backendUrl = 'http://192.168.1.110:5001/graphql';
// // // // //
// // // // //   // Using name+brand as a unique key for favorites
// // // // //   final Set<String> favoriteItems = {};
// // // // //   final Map<String, dynamic> favoriteData = {};
// // // // //   int cartCount = 0;
// // // // //
// // // // //   String searchQuery = '';
// // // // //   List<dynamic> filteredDrones = [];
// // // // //   List<dynamic> filteredParts = [];
// // // // //   List<dynamic> filteredAccessories = [];
// // // // //
// // // // //   final Color primaryColor = const Color(0xFF1A0A5B);
// // // // //
// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     _mainTabController = TabController(length: 3, vsync: this);
// // // // //     _loadFavorites();
// // // // //     _loadCartCount();
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   void didChangeDependencies() {
// // // // //     super.didChangeDependencies();
// // // // //     fetchAllData();
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   void dispose() {
// // // // //     _mainTabController.dispose();
// // // // //     super.dispose();
// // // // //   }
// // // // //
// // // // //   Future<void> _loadCartCount() async {
// // // // //     final prefs = await SharedPreferences.getInstance();
// // // // //     final saved = prefs.getString('cart') ?? '[]';
// // // // //     final cartItems = jsonDecode(saved);
// // // // //     setState(() => cartCount = cartItems.length);
// // // // //   }
// // // // //
// // // // //   Future<void> _loadFavorites() async {
// // // // //     final prefs = await SharedPreferences.getInstance();
// // // // //     final saved = prefs.getString('wishlist');
// // // // //     if (saved != null) {
// // // // //       final decoded = jsonDecode(saved) as List;
// // // // //       for (var item in decoded) {
// // // // //         final key = "${item['name']}_${item['brand']}";
// // // // //         favoriteItems.add(key);
// // // // //         favoriteData[key] = item;
// // // // //       }
// // // // //       setState(() {});
// // // // //     }
// // // // //   }
// // // // //
// // // // //   Future<void> _saveFavorites() async {
// // // // //     final prefs = await SharedPreferences.getInstance();
// // // // //     await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
// // // // //   }
// // // // //
// // // // //   final String getDronesQuery =
// // // // //       '''query { drones { name brand price description image quantity status } }''';
// // // // //   final String getPartsQuery =
// // // // //       '''query { parts { name brand price description image quantity status } }''';
// // // // //   final String getAccessoriesQuery =
// // // // //       '''query { accessories { name brand price description image quantity status } }''';
// // // // //
// // // // //   Future<void> fetchAllData() async {
// // // // //     setState(() => isLoading = true);
// // // // //     try {
// // // // //       final HttpLink httpLink = HttpLink(backendUrl);
// // // // //       final GraphQLClient client = GraphQLClient(
// // // // //         cache: GraphQLCache(store: InMemoryStore()),
// // // // //         link: httpLink,
// // // // //       );
// // // // //
// // // // //       final dronesRes = await client.query(
// // // // //         QueryOptions(
// // // // //             document: gql(getDronesQuery), fetchPolicy: FetchPolicy.noCache),
// // // // //       );
// // // // //       final partsRes = await client.query(
// // // // //         QueryOptions(
// // // // //             document: gql(getPartsQuery), fetchPolicy: FetchPolicy.noCache),
// // // // //       );
// // // // //       final accRes = await client.query(
// // // // //         QueryOptions(
// // // // //             document: gql(getAccessoriesQuery),
// // // // //             fetchPolicy: FetchPolicy.noCache),
// // // // //       );
// // // // //
// // // // //       setState(() {
// // // // //         drones = (dronesRes.data?['drones'] ?? [])
// // // // //             .where((item) =>
// // // // //                 item['status'] != null &&
// // // // //                 item['status'].toString().toLowerCase() == 'approved')
// // // // //             .toList();
// // // // //         parts = (partsRes.data?['parts'] ?? [])
// // // // //             .where((item) =>
// // // // //                 item['status'] != null &&
// // // // //                 item['status'].toString().toLowerCase() == 'approved')
// // // // //             .toList();
// // // // //         accessories = (accRes.data?['accessories'] ?? [])
// // // // //             .where((item) =>
// // // // //                 item['status'] != null &&
// // // // //                 item['status'].toString().toLowerCase() == 'approved')
// // // // //             .toList();
// // // // //
// // // // //         filteredDrones = drones;
// // // // //         filteredParts = parts;
// // // // //         filteredAccessories = accessories;
// // // // //         isLoading = false;
// // // // //       });
// // // // //     } catch (e) {
// // // // //       print("❌ Error fetching data: $e");
// // // // //       ScaffoldMessenger.of(context)
// // // // //           .showSnackBar(SnackBar(content: Text("Error: $e")));
// // // // //       setState(() => isLoading = false);
// // // // //     }
// // // // //   }
// // // // //
// // // // //   void _searchProducts(String query) {
// // // // //     setState(() {
// // // // //       searchQuery = query.toLowerCase();
// // // // //       filteredDrones = drones
// // // // //           .where((item) =>
// // // // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // // // //           .toList();
// // // // //       filteredParts = parts
// // // // //           .where((item) =>
// // // // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // // // //           .toList();
// // // // //       filteredAccessories = accessories
// // // // //           .where((item) =>
// // // // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // // // //           .toList();
// // // // //     });
// // // // //   }
// // // // //
// // // // //   void _applyFilter(
// // // // //       String label, List<dynamic> items, Function(List<dynamic>) onUpdate) {
// // // // //     setState(() {
// // // // //       selectedPriceFilter = label;
// // // // //       var sorted = List.from(items);
// // // // //       if (label == 'Low to High') {
// // // // //         sorted.sort((a, b) => (a['price'] ?? 0).compareTo(b['price'] ?? 0));
// // // // //       } else if (label == 'High to Low') {
// // // // //         sorted.sort((a, b) => (b['price'] ?? 0).compareTo(a['price'] ?? 0));
// // // // //       }
// // // // //       onUpdate(sorted);
// // // // //     });
// // // // //   }
// // // // //
// // // // //   Widget buildTabView(List<dynamic> items) {
// // // // //     if (items.isEmpty) {
// // // // //       return const Center(child: Text("No approved products found 😶"));
// // // // //     }
// // // // //
// // // // //     return RefreshIndicator(
// // // // //       onRefresh: fetchAllData,
// // // // //       child: GridView.builder(
// // // // //         padding: const EdgeInsets.all(12),
// // // // //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // // // //           crossAxisCount: 2,
// // // // //           childAspectRatio: 0.65,
// // // // //           crossAxisSpacing: 12,
// // // // //           mainAxisSpacing: 12,
// // // // //         ),
// // // // //         itemCount: items.length,
// // // // //         itemBuilder: (context, index) {
// // // // //           final item = items[index];
// // // // //           final key = "${item['name']}_${item['brand']}";
// // // // //           final isFav = favoriteItems.contains(key);
// // // // //
// // // // //           return GestureDetector(
// // // // //             onTap: () {
// // // // //               Navigator.push(
// // // // //                 context,
// // // // //                 MaterialPageRoute(
// // // // //                   builder: (_) => DroneDetailPage(drone: item, Drone: null),
// // // // //                 ),
// // // // //               );
// // // // //             },
// // // // //             child: Card(
// // // // //               shape: RoundedRectangleBorder(
// // // // //                 borderRadius: BorderRadius.circular(12),
// // // // //               ),
// // // // //               elevation: 3,
// // // // //               child: Stack(
// // // // //                 children: [
// // // // //                   Column(
// // // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                     children: [
// // // // //                       Expanded(
// // // // //                         child: ClipRRect(
// // // // //                           borderRadius: const BorderRadius.vertical(
// // // // //                               top: Radius.circular(12)),
// // // // //                           child: CachedNetworkImage(
// // // // //                             imageUrl: item['image'] ?? '',
// // // // //                             fit: BoxFit.cover,
// // // // //                             width: double.infinity,
// // // // //                             placeholder: (context, url) => const Center(
// // // // //                                 child: CircularProgressIndicator()),
// // // // //                             errorWidget: (context, url, error) =>
// // // // //                                 const Icon(Icons.error),
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                       Padding(
// // // // //                         padding: const EdgeInsets.all(8),
// // // // //                         child: Column(
// // // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // // //                           children: [
// // // // //                             Text(item['name'] ?? '',
// // // // //                                 style: GoogleFonts.lexend(
// // // // //                                     fontWeight: FontWeight.bold)),
// // // // //                             Text(item['brand'] ?? '',
// // // // //                                 style: GoogleFonts.lexend(
// // // // //                                     color: Colors.grey[600])),
// // // // //                             const SizedBox(height: 5),
// // // // //                             Text("₹${item['price'] ?? 0}",
// // // // //                                 style: GoogleFonts.lexend(
// // // // //                                     fontWeight: FontWeight.bold, fontSize: 16)),
// // // // //                           ],
// // // // //                         ),
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                   Positioned(
// // // // //                     top: 10,
// // // // //                     right: 10,
// // // // //                     child: GestureDetector(
// // // // //                       onTap: () async {
// // // // //                         if (isFav) {
// // // // //                           favoriteItems.remove(key);
// // // // //                           favoriteData.remove(key);
// // // // //                         } else {
// // // // //                           favoriteItems.add(key);
// // // // //                           favoriteData[key] = item;
// // // // //                         }
// // // // //                         await _saveFavorites();
// // // // //                         setState(() {});
// // // // //                       },
// // // // //                       child: AnimatedContainer(
// // // // //                         duration: const Duration(milliseconds: 250),
// // // // //                         decoration: BoxDecoration(
// // // // //                           shape: BoxShape.circle,
// // // // //                           color: Colors.white.withOpacity(0.9),
// // // // //                           boxShadow: [
// // // // //                             BoxShadow(color: Colors.black26, blurRadius: 4)
// // // // //                           ],
// // // // //                         ),
// // // // //                         padding: const EdgeInsets.all(6),
// // // // //                         child: Icon(
// // // // //                             isFav ? Icons.favorite : Icons.favorite_border,
// // // // //                             color: primaryColor),
// // // // //                       ),
// // // // //                     ),
// // // // //                   ),
// // // // //                 ],
// // // // //               ),
// // // // //             ),
// // // // //           );
// // // // //         },
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // //
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       body: SafeArea(
// // // // //         child: DefaultTabController(
// // // // //           length: 3,
// // // // //           child: NestedScrollView(
// // // // //             headerSliverBuilder: (_, __) => [
// // // // //               SliverAppBar(
// // // // //                 pinned: true,
// // // // //                 backgroundColor: Colors.white,
// // // // //                 foregroundColor: Colors.black,
// // // // //                 title: Text("Products",
// // // // //                     style: GoogleFonts.lexend(fontWeight: FontWeight.w600)),
// // // // //                 actions: [
// // // // //                   IconButton(
// // // // //                     icon: const Icon(Icons.favorite_border,
// // // // //                         color: Color(0xFF1A0A5B)),
// // // // //                     onPressed: () async {
// // // // //                       await Navigator.push(context,
// // // // //                           MaterialPageRoute(builder: (_) => MyCartPage()));
// // // // //                     },
// // // // //                   ),
// // // // //                   Stack(
// // // // //                     children: [
// // // // //                       IconButton(
// // // // //                         icon: Icon(Icons.shopping_cart_outlined,
// // // // //                             color: primaryColor),
// // // // //                         onPressed: () async {
// // // // //                           await Navigator.push(
// // // // //                             context,
// // // // //                             MaterialPageRoute(
// // // // //                                 builder: (_) => const MyCartPage()),
// // // // //                           );
// // // // //                           _loadCartCount();
// // // // //                         },
// // // // //                       ),
// // // // //                       if (cartCount > 0)
// // // // //                         Positioned(
// // // // //                           right: 6,
// // // // //                           top: 6,
// // // // //                           child: Container(
// // // // //                             padding: const EdgeInsets.all(3),
// // // // //                             decoration: BoxDecoration(
// // // // //                               color: Colors.redAccent,
// // // // //                               borderRadius: BorderRadius.circular(10),
// // // // //                             ),
// // // // //                             constraints: const BoxConstraints(
// // // // //                                 minWidth: 16, minHeight: 16),
// // // // //                             child: Text('$cartCount',
// // // // //                                 style: const TextStyle(
// // // // //                                     color: Colors.white,
// // // // //                                     fontSize: 10,
// // // // //                                     fontWeight: FontWeight.bold),
// // // // //                                 textAlign: TextAlign.center),
// // // // //                           ),
// // // // //                         ),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ],
// // // // //                 bottom: PreferredSize(
// // // // //                   preferredSize: const Size.fromHeight(100),
// // // // //                   child: Column(
// // // // //                     children: [
// // // // //                       Padding(
// // // // //                         padding: const EdgeInsets.symmetric(
// // // // //                             horizontal: 16, vertical: 8),
// // // // //                         child: TextField(
// // // // //                           onChanged: _searchProducts,
// // // // //                           decoration: InputDecoration(
// // // // //                             hintText: "Search by name or brand...",
// // // // //                             prefixIcon: Icon(Icons.search, color: primaryColor),
// // // // //                             border: OutlineInputBorder(
// // // // //                                 borderRadius: BorderRadius.circular(12),
// // // // //                                 borderSide: BorderSide.none),
// // // // //                             filled: true,
// // // // //                             fillColor: Colors.grey[200],
// // // // //                             contentPadding: const EdgeInsets.symmetric(
// // // // //                                 vertical: 0, horizontal: 16),
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                       TabBar(
// // // // //                         controller: _mainTabController,
// // // // //                         labelColor: primaryColor,
// // // // //                         unselectedLabelColor: Color(0xFF1A0A5B),
// // // // //                         indicatorColor: primaryColor,
// // // // //                         tabs: const [
// // // // //                           Tab(text: 'All Drones'),
// // // // //                           Tab(text: 'Parts'),
// // // // //                           Tab(text: 'Accessories'),
// // // // //                         ],
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //             body: isLoading
// // // // //                 ? const Center(child: CircularProgressIndicator())
// // // // //                 : TabBarView(
// // // // //                     controller: _mainTabController,
// // // // //                     children: [
// // // // //                       buildTabView(filteredDrones),
// // // // //                       buildTabView(filteredParts),
// // // // //                       buildTabView(filteredAccessories),
// // // // //                     ],
// // // // //                   ),
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }
// // // //
// // // // import 'dart:convert';
// // // // import 'package:cached_network_image/cached_network_image.dart';
// // // // import 'package:flutter/material.dart';
// // // // import 'package:google_fonts/google_fonts.dart';
// // // // import 'package:graphql_flutter/graphql_flutter.dart';
// // // // import 'package:shared_preferences/shared_preferences.dart';
// // // // import '../../DroneDetailPage.dart';
// // // // import '../../BuyerDetails/MyCartPage.dart';
// // // //
// // // // class MarketPage extends StatefulWidget {
// // // //   const MarketPage({super.key});
// // // //
// // // //   @override
// // // //   State<MarketPage> createState() => _MarketPageState();
// // // // }
// // // //
// // // // class _MarketPageState extends State<MarketPage>
// // // //     with SingleTickerProviderStateMixin {
// // // //   late TabController _mainTabController;
// // // //
// // // //   List<dynamic> drones = [];
// // // //   List<dynamic> parts = [];
// // // //   List<dynamic> accessories = [];
// // // //
// // // //   List<dynamic> filteredDrones = [];
// // // //   List<dynamic> filteredParts = [];
// // // //   List<dynamic> filteredAccessories = [];
// // // //
// // // //   bool isLoading = true;
// // // //   String searchQuery = '';
// // // //   String selectedPriceFilter = 'None';
// // // //
// // // //   final String backendUrl = 'http://192.168.1.110:5001/graphql';
// // // //   final Color primaryColor = const Color(0xFF1A0A5B);
// // // //
// // // //   final Set<String> favoriteItems = {};
// // // //   final Map<String, dynamic> favoriteData = {};
// // // //   int cartCount = 0;
// // // //
// // // //   @override
// // // //   void initState() {
// // // //     super.initState();
// // // //     _mainTabController = TabController(length: 3, vsync: this);
// // // //     _loadFavorites();
// // // //     _loadCartCount();
// // // //   }
// // // //
// // // //   @override
// // // //   void didChangeDependencies() {
// // // //     super.didChangeDependencies();
// // // //     fetchAllData();
// // // //   }
// // // //
// // // //   @override
// // // //   void dispose() {
// // // //     _mainTabController.dispose();
// // // //     super.dispose();
// // // //   }
// // // //
// // // //   Future<void> _loadCartCount() async {
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //     final saved = prefs.getString('cart') ?? '[]';
// // // //     final cartItems = jsonDecode(saved);
// // // //     setState(() => cartCount = cartItems.length);
// // // //   }
// // // //
// // // //   Future<void> _loadFavorites() async {
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //     final saved = prefs.getString('wishlist');
// // // //     if (saved != null) {
// // // //       final decoded = jsonDecode(saved) as List;
// // // //       for (var item in decoded) {
// // // //         final key = "${item['name']}_${item['brand']}";
// // // //         favoriteItems.add(key);
// // // //         favoriteData[key] = item;
// // // //       }
// // // //       setState(() {});
// // // //     }
// // // //   }
// // // //
// // // //   Future<void> _saveFavorites() async {
// // // //     final prefs = await SharedPreferences.getInstance();
// // // //     await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
// // // //   }
// // // //
// // // //   final String getDronesQuery =
// // // //       '''query { drones { name brand price description image quantity status } }''';
// // // //   final String getPartsQuery =
// // // //       '''query { parts { name brand price description image quantity status } }''';
// // // //   final String getAccessoriesQuery =
// // // //       '''query { accessories { name brand price description image quantity status } }''';
// // // //
// // // //   Future<void> fetchAllData() async {
// // // //     setState(() => isLoading = true);
// // // //
// // // //     try {
// // // //       final HttpLink httpLink = HttpLink(backendUrl);
// // // //       final GraphQLClient client = GraphQLClient(
// // // //         cache: GraphQLCache(store: InMemoryStore()),
// // // //         link: httpLink,
// // // //       );
// // // //
// // // //       final dronesRes = await client.query(
// // // //         QueryOptions(
// // // //             document: gql(getDronesQuery), fetchPolicy: FetchPolicy.noCache),
// // // //       );
// // // //       final partsRes = await client.query(
// // // //         QueryOptions(
// // // //             document: gql(getPartsQuery), fetchPolicy: FetchPolicy.noCache),
// // // //       );
// // // //       final accRes = await client.query(
// // // //         QueryOptions(
// // // //             document: gql(getAccessoriesQuery),
// // // //             fetchPolicy: FetchPolicy.noCache),
// // // //       );
// // // //
// // // //       setState(() {
// // // //         drones = (dronesRes.data?['drones'] ?? [])
// // // //             .where((item) =>
// // // //                 item['status'] != null &&
// // // //                 item['status'].toString().toLowerCase() == 'approved')
// // // //             .toList();
// // // //         parts = (partsRes.data?['parts'] ?? [])
// // // //             .where((item) =>
// // // //                 item['status'] != null &&
// // // //                 item['status'].toString().toLowerCase() == 'approved')
// // // //             .toList();
// // // //         accessories = (accRes.data?['accessories'] ?? [])
// // // //             .where((item) =>
// // // //                 item['status'] != null &&
// // // //                 item['status'].toString().toLowerCase() == 'approved')
// // // //             .toList();
// // // //
// // // //         filteredDrones = drones;
// // // //         filteredParts = parts;
// // // //         filteredAccessories = accessories;
// // // //         isLoading = false;
// // // //       });
// // // //     } catch (e) {
// // // //       print("❌ Error fetching data: $e");
// // // //       ScaffoldMessenger.of(context)
// // // //           .showSnackBar(SnackBar(content: Text("Error fetching data: $e")));
// // // //       setState(() => isLoading = false);
// // // //     }
// // // //   }
// // // //
// // // //   void _searchProducts(String query) {
// // // //     setState(() {
// // // //       searchQuery = query.toLowerCase();
// // // //       filteredDrones = drones
// // // //           .where((item) =>
// // // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // // //           .toList();
// // // //       filteredParts = parts
// // // //           .where((item) =>
// // // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // // //           .toList();
// // // //       filteredAccessories = accessories
// // // //           .where((item) =>
// // // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // // //           .toList();
// // // //     });
// // // //   }
// // // //
// // // //   void _applyFilter(
// // // //       String label, List<dynamic> items, Function(List<dynamic>) onUpdate) {
// // // //     setState(() {
// // // //       selectedPriceFilter = label;
// // // //       var sorted = List.from(items);
// // // //       if (label == 'Low to High') {
// // // //         sorted.sort((a, b) => (a['price'] ?? 0).compareTo(b['price'] ?? 0));
// // // //       } else if (label == 'High to Low') {
// // // //         sorted.sort((a, b) => (b['price'] ?? 0).compareTo(a['price'] ?? 0));
// // // //       }
// // // //       onUpdate(sorted);
// // // //     });
// // // //   }
// // // //
// // // //   Widget buildTabView(List<dynamic> items) {
// // // //     if (items.isEmpty) {
// // // //       return const Center(child: Text("No approved products found 😶"));
// // // //     }
// // // //
// // // //     return RefreshIndicator(
// // // //       onRefresh: fetchAllData,
// // // //       child: GridView.builder(
// // // //         padding: const EdgeInsets.all(12),
// // // //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // // //           crossAxisCount: 2,
// // // //           childAspectRatio: 0.65,
// // // //           crossAxisSpacing: 12,
// // // //           mainAxisSpacing: 12,
// // // //         ),
// // // //         itemCount: items.length,
// // // //         itemBuilder: (context, index) {
// // // //           final item = items[index];
// // // //           final key = "${item['name']}_${item['brand']}";
// // // //           final isFav = favoriteItems.contains(key);
// // // //
// // // //           return GestureDetector(
// // // //             onTap: () {
// // // //               Navigator.push(
// // // //                 context,
// // // //                 MaterialPageRoute(
// // // //                   builder: (_) => DroneDetailPage(drone: item, Drone: null),
// // // //                 ),
// // // //               );
// // // //             },
// // // //             child: Card(
// // // //               shape: RoundedRectangleBorder(
// // // //                 borderRadius: BorderRadius.circular(12),
// // // //               ),
// // // //               elevation: 3,
// // // //               child: Stack(
// // // //                 children: [
// // // //                   Column(
// // // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // // //                     children: [
// // // //                       Expanded(
// // // //                         child: ClipRRect(
// // // //                           borderRadius: const BorderRadius.vertical(
// // // //                               top: Radius.circular(12)),
// // // //                           child: CachedNetworkImage(
// // // //                             imageUrl: item['image'] ?? '',
// // // //                             fit: BoxFit.cover,
// // // //                             width: double.infinity,
// // // //                             placeholder: (context, url) => const Center(
// // // //                                 child: CircularProgressIndicator()),
// // // //                             errorWidget: (context, url, error) =>
// // // //                                 const Icon(Icons.error),
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                       Padding(
// // // //                         padding: const EdgeInsets.all(8),
// // // //                         child: Column(
// // // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // // //                           children: [
// // // //                             Text(item['name'] ?? '',
// // // //                                 style: GoogleFonts.lexend(
// // // //                                     fontWeight: FontWeight.bold)),
// // // //                             Text(item['brand'] ?? '',
// // // //                                 style: GoogleFonts.lexend(
// // // //                                     color: Colors.grey[600])),
// // // //                             const SizedBox(height: 5),
// // // //                             Text("₹${item['price'] ?? 0}",
// // // //                                 style: GoogleFonts.lexend(
// // // //                                     fontWeight: FontWeight.bold, fontSize: 16)),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                   Positioned(
// // // //                     top: 10,
// // // //                     right: 10,
// // // //                     child: GestureDetector(
// // // //                       onTap: () async {
// // // //                         if (isFav) {
// // // //                           favoriteItems.remove(key);
// // // //                           favoriteData.remove(key);
// // // //                         } else {
// // // //                           favoriteItems.add(key);
// // // //                           favoriteData[key] = item;
// // // //                         }
// // // //                         await _saveFavorites();
// // // //                         setState(() {});
// // // //                       },
// // // //                       child: AnimatedContainer(
// // // //                         duration: const Duration(milliseconds: 250),
// // // //                         decoration: BoxDecoration(
// // // //                           shape: BoxShape.circle,
// // // //                           color: Colors.white.withOpacity(0.9),
// // // //                           boxShadow: [
// // // //                             BoxShadow(color: Colors.black26, blurRadius: 4)
// // // //                           ],
// // // //                         ),
// // // //                         padding: const EdgeInsets.all(6),
// // // //                         child: Icon(
// // // //                             isFav ? Icons.favorite : Icons.favorite_border,
// // // //                             color: primaryColor),
// // // //                       ),
// // // //                     ),
// // // //                   ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           );
// // // //         },
// // // //       ),
// // // //     );
// // // //   }
// // // //
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       body: SafeArea(
// // // //         child: DefaultTabController(
// // // //           length: 3,
// // // //           child: NestedScrollView(
// // // //             headerSliverBuilder: (_, __) => [
// // // //               SliverAppBar(
// // // //                 pinned: true,
// // // //                 backgroundColor: Colors.white,
// // // //                 foregroundColor: Colors.black,
// // // //                 title: Text("Products",
// // // //                     style: GoogleFonts.lexend(fontWeight: FontWeight.w600)),
// // // //                 actions: [
// // // //                   IconButton(
// // // //                     icon: const Icon(Icons.favorite_border,
// // // //                         color: Color(0xFF1A0A5B)),
// // // //                     onPressed: () async {
// // // //                       await Navigator.push(context,
// // // //                           MaterialPageRoute(builder: (_) => MyCartPage()));
// // // //                     },
// // // //                   ),
// // // //                   Stack(
// // // //                     children: [
// // // //                       IconButton(
// // // //                         icon: Icon(Icons.shopping_cart_outlined,
// // // //                             color: primaryColor),
// // // //                         onPressed: () async {
// // // //                           await Navigator.push(
// // // //                             context,
// // // //                             MaterialPageRoute(
// // // //                                 builder: (_) => const MyCartPage()),
// // // //                           );
// // // //                           _loadCartCount();
// // // //                         },
// // // //                       ),
// // // //                       if (cartCount > 0)
// // // //                         Positioned(
// // // //                           right: 6,
// // // //                           top: 6,
// // // //                           child: Container(
// // // //                             padding: const EdgeInsets.all(3),
// // // //                             decoration: BoxDecoration(
// // // //                               color: Colors.redAccent,
// // // //                               borderRadius: BorderRadius.circular(10),
// // // //                             ),
// // // //                             constraints: const BoxConstraints(
// // // //                                 minWidth: 16, minHeight: 16),
// // // //                             child: Text('$cartCount',
// // // //                                 style: const TextStyle(
// // // //                                     color: Colors.white,
// // // //                                     fontSize: 10,
// // // //                                     fontWeight: FontWeight.bold),
// // // //                                 textAlign: TextAlign.center),
// // // //                           ),
// // // //                         ),
// // // //                     ],
// // // //                   ),
// // // //                 ],
// // // //                 bottom: PreferredSize(
// // // //                   preferredSize: const Size.fromHeight(100),
// // // //                   child: Column(
// // // //                     children: [
// // // //                       Padding(
// // // //                         padding: const EdgeInsets.symmetric(
// // // //                             horizontal: 16, vertical: 8),
// // // //                         child: TextField(
// // // //                           onChanged: _searchProducts,
// // // //                           decoration: InputDecoration(
// // // //                             hintText: "Search by name or brand...",
// // // //                             prefixIcon: Icon(Icons.search, color: primaryColor),
// // // //                             border: OutlineInputBorder(
// // // //                                 borderRadius: BorderRadius.circular(12),
// // // //                                 borderSide: BorderSide.none),
// // // //                             filled: true,
// // // //                             fillColor: Colors.grey[200],
// // // //                             contentPadding: const EdgeInsets.symmetric(
// // // //                                 vertical: 0, horizontal: 16),
// // // //                           ),
// // // //                         ),
// // // //                       ),
// // // //                       TabBar(
// // // //                         controller: _mainTabController,
// // // //                         labelColor: primaryColor,
// // // //                         unselectedLabelColor: Color(0xFF1A0A5B),
// // // //                         indicatorColor: primaryColor,
// // // //                         tabs: const [
// // // //                           Tab(text: 'All Drones'),
// // // //                           Tab(text: 'Parts'),
// // // //                           Tab(text: 'Accessories'),
// // // //                         ],
// // // //                       ),
// // // //                     ],
// // // //                   ),
// // // //                 ),
// // // //               ),
// // // //             ],
// // // //             body: isLoading
// // // //                 ? const Center(child: CircularProgressIndicator())
// // // //                 : TabBarView(
// // // //                     controller: _mainTabController,
// // // //                     children: [
// // // //                       buildTabView(filteredDrones),
// // // //                       buildTabView(filteredParts),
// // // //                       buildTabView(filteredAccessories),
// // // //                     ],
// // // //                   ),
// // // //           ),
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }
// // // // }
// // //
// // // import 'dart:convert';
// // // import 'package:cached_network_image/cached_network_image.dart';
// // // import 'package:flutter/material.dart';
// // // import 'package:google_fonts/google_fonts.dart';
// // // import 'package:graphql_flutter/graphql_flutter.dart';
// // // import 'package:shared_preferences/shared_preferences.dart';
// // // import '../../DroneDetailPage.dart';
// // // import '../../BuyerDetails/MyCartPage.dart';
// // //
// // // class MarketPage extends StatefulWidget {
// // //   const MarketPage({super.key});
// // //
// // //   @override
// // //   State<MarketPage> createState() => _MarketPageState();
// // // }
// // //
// // // class _MarketPageState extends State<MarketPage>
// // //     with SingleTickerProviderStateMixin {
// // //   late TabController _mainTabController;
// // //
// // //   List<dynamic> drones = [];
// // //   List<dynamic> parts = [];
// // //   List<dynamic> accessories = [];
// // //
// // //   List<dynamic> filteredDrones = [];
// // //   List<dynamic> filteredParts = [];
// // //   List<dynamic> filteredAccessories = [];
// // //
// // //   bool isLoading = true;
// // //   String searchQuery = '';
// // //   final String backendUrl = 'http://192.168.1.110:5001/graphql';
// // //   final Color primaryColor = const Color(0xFF1A0A5B);
// // //
// // //   final Set<String> favoriteItems = {};
// // //   final Map<String, dynamic> favoriteData = {};
// // //   int cartCount = 0;
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     _mainTabController = TabController(length: 3, vsync: this);
// // //     _loadFavorites();
// // //     _loadCartCount();
// // //   }
// // //
// // //   @override
// // //   void didChangeDependencies() {
// // //     super.didChangeDependencies();
// // //     fetchAllData();
// // //   }
// // //
// // //   @override
// // //   void dispose() {
// // //     _mainTabController.dispose();
// // //     super.dispose();
// // //   }
// // //
// // //   Future<void> _loadCartCount() async {
// // //     final prefs = await SharedPreferences.getInstance();
// // //     final saved = prefs.getString('cart') ?? '[]';
// // //     final cartItems = jsonDecode(saved);
// // //     setState(() => cartCount = cartItems.length);
// // //   }
// // //
// // //   Future<void> _loadFavorites() async {
// // //     final prefs = await SharedPreferences.getInstance();
// // //     final saved = prefs.getString('wishlist');
// // //     if (saved != null) {
// // //       final decoded = jsonDecode(saved) as List;
// // //       for (var item in decoded) {
// // //         final key = item['uniqueKey'];
// // //         favoriteItems.add(key);
// // //         favoriteData[key] = item;
// // //       }
// // //       setState(() {});
// // //     }
// // //   }
// // //
// // //   Future<void> _saveFavorites() async {
// // //     final prefs = await SharedPreferences.getInstance();
// // //     await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
// // //   }
// // //
// // //   final String getDronesQuery =
// // //       '''query { drones { uin name brand price description image quantity status sellerInfo { email phoneNumber } } }''';
// // //   final String getPartsQuery =
// // //       '''query { parts { partId name brand price description image quantity status } }''';
// // //   final String getAccessoriesQuery =
// // //       '''query { accessories { accessoryId name brand category price description image quantity status } }''';
// // //
// // //   Future<void> fetchAllData() async {
// // //     setState(() => isLoading = true);
// // //
// // //     try {
// // //       final HttpLink httpLink = HttpLink(backendUrl);
// // //       final GraphQLClient client = GraphQLClient(
// // //         cache: GraphQLCache(store: InMemoryStore()),
// // //         link: httpLink,
// // //       );
// // //
// // //       final dronesRes = await client.query(
// // //         QueryOptions(
// // //             document: gql(getDronesQuery), fetchPolicy: FetchPolicy.noCache),
// // //       );
// // //       final partsRes = await client.query(
// // //         QueryOptions(
// // //             document: gql(getPartsQuery), fetchPolicy: FetchPolicy.noCache),
// // //       );
// // //       final accRes = await client.query(
// // //         QueryOptions(
// // //             document: gql(getAccessoriesQuery),
// // //             fetchPolicy: FetchPolicy.noCache),
// // //       );
// // //
// // //       setState(() {
// // //         drones = (dronesRes.data?['drones'] ?? [])
// // //             .where((item) =>
// // //                 item['status'] != null &&
// // //                 item['status'].toString().toLowerCase() == 'approved')
// // //             .toList();
// // //         parts = (partsRes.data?['parts'] ?? [])
// // //             .where((item) =>
// // //                 item['status'] != null &&
// // //                 item['status'].toString().toLowerCase() == 'approved')
// // //             .toList();
// // //         accessories = (accRes.data?['accessories'] ?? [])
// // //             .where((item) =>
// // //                 item['status'] != null &&
// // //                 item['status'].toString().toLowerCase() == 'approved')
// // //             .toList();
// // //
// // //         filteredDrones = drones;
// // //         filteredParts = parts;
// // //         filteredAccessories = accessories;
// // //         isLoading = false;
// // //       });
// // //     } catch (e) {
// // //       print("❌ Error fetching data: $e");
// // //       ScaffoldMessenger.of(context)
// // //           .showSnackBar(SnackBar(content: Text("Error fetching data: $e")));
// // //       setState(() => isLoading = false);
// // //     }
// // //   }
// // //
// // //   void _searchProducts(String query) {
// // //     setState(() {
// // //       searchQuery = query.toLowerCase();
// // //       filteredDrones = drones
// // //           .where((item) =>
// // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // //           .toList();
// // //       filteredParts = parts
// // //           .where((item) =>
// // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // //           .toList();
// // //       filteredAccessories = accessories
// // //           .where((item) =>
// // //               item['name'].toString().toLowerCase().contains(searchQuery) ||
// // //               item['brand'].toString().toLowerCase().contains(searchQuery))
// // //           .toList();
// // //     });
// // //   }
// // //
// // //   Widget buildTabView(List<dynamic> items, String type) {
// // //     if (items.isEmpty) {
// // //       return const Center(child: Text("No approved products found 😶"));
// // //     }
// // //
// // //     return RefreshIndicator(
// // //       onRefresh: fetchAllData,
// // //       child: GridView.builder(
// // //         padding: const EdgeInsets.all(12),
// // //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// // //           crossAxisCount: 2,
// // //           childAspectRatio: 0.65,
// // //           crossAxisSpacing: 12,
// // //           mainAxisSpacing: 12,
// // //         ),
// // //         itemCount: items.length,
// // //         itemBuilder: (context, index) {
// // //           final item = items[index];
// // //           // Unique key based on type
// // //           final key = type == 'drone'
// // //               ? "${item['uin']}_${item['name']}_${item['brand']}"
// // //               : type == 'part'
// // //                   ? "${item['partId']}_${item['name']}_${item['brand']}"
// // //                   : "${item['accessoryId']}_${item['name']}_${item['brand']}";
// // //           final isFav = favoriteItems.contains(key);
// // //
// // //           return GestureDetector(
// // //             onTap: () {
// // //               Navigator.push(
// // //                 context,
// // //                 MaterialPageRoute(
// // //                   builder: (_) => DroneDetailPage(
// // //                       drone: type == 'drone' ? item : null, Drone: null),
// // //                 ),
// // //               );
// // //             },
// // //             child: Card(
// // //               shape: RoundedRectangleBorder(
// // //                 borderRadius: BorderRadius.circular(12),
// // //               ),
// // //               elevation: 3,
// // //               child: Stack(
// // //                 children: [
// // //                   Column(
// // //                     crossAxisAlignment: CrossAxisAlignment.start,
// // //                     children: [
// // //                       Expanded(
// // //                         child: ClipRRect(
// // //                           borderRadius: const BorderRadius.vertical(
// // //                               top: Radius.circular(12)),
// // //                           child: CachedNetworkImage(
// // //                             imageUrl: item['image'] ?? '',
// // //                             fit: BoxFit.cover,
// // //                             width: double.infinity,
// // //                             placeholder: (context, url) => const Center(
// // //                                 child: CircularProgressIndicator()),
// // //                             errorWidget: (context, url, error) =>
// // //                                 const Icon(Icons.error),
// // //                           ),
// // //                         ),
// // //                       ),
// // //                       Padding(
// // //                         padding: const EdgeInsets.all(8),
// // //                         child: Column(
// // //                           crossAxisAlignment: CrossAxisAlignment.start,
// // //                           children: [
// // //                             Text(item['name'] ?? '',
// // //                                 style: GoogleFonts.lexend(
// // //                                     fontWeight: FontWeight.bold)),
// // //                             Text(item['brand'] ?? '',
// // //                                 style: GoogleFonts.lexend(
// // //                                     color: Colors.grey[600])),
// // //                             const SizedBox(height: 5),
// // //                             Text("₹${item['price'] ?? 0}",
// // //                                 style: GoogleFonts.lexend(
// // //                                     fontWeight: FontWeight.bold, fontSize: 16)),
// // //                           ],
// // //                         ),
// // //                       ),
// // //                     ],
// // //                   ),
// // //                   Positioned(
// // //                     top: 10,
// // //                     right: 10,
// // //                     child: GestureDetector(
// // //                       onTap: () async {
// // //                         if (isFav) {
// // //                           favoriteItems.remove(key);
// // //                           favoriteData.remove(key);
// // //                         } else {
// // //                           favoriteItems.add(key);
// // //                           favoriteData[key] = {...item, 'uniqueKey': key};
// // //                         }
// // //                         await _saveFavorites();
// // //                         setState(() {});
// // //                       },
// // //                       child: AnimatedContainer(
// // //                         duration: const Duration(milliseconds: 250),
// // //                         decoration: BoxDecoration(
// // //                           shape: BoxShape.circle,
// // //                           color: Colors.white.withOpacity(0.9),
// // //                           boxShadow: [
// // //                             BoxShadow(color: Colors.black26, blurRadius: 4)
// // //                           ],
// // //                         ),
// // //                         padding: const EdgeInsets.all(6),
// // //                         child: Icon(
// // //                             isFav ? Icons.favorite : Icons.favorite_border,
// // //                             color: primaryColor),
// // //                       ),
// // //                     ),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           );
// // //         },
// // //       ),
// // //     );
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       body: SafeArea(
// // //         child: DefaultTabController(
// // //           length: 3,
// // //           child: NestedScrollView(
// // //             headerSliverBuilder: (_, __) => [
// // //               SliverAppBar(
// // //                 pinned: true,
// // //                 backgroundColor: Colors.white,
// // //                 foregroundColor: Colors.black,
// // //                 title: Text("Products",
// // //                     style: GoogleFonts.lexend(fontWeight: FontWeight.w600)),
// // //                 actions: [
// // //                   IconButton(
// // //                     icon: const Icon(Icons.favorite_border,
// // //                         color: Color(0xFF1A0A5B)),
// // //                     onPressed: () async {
// // //                       await Navigator.push(context,
// // //                           MaterialPageRoute(builder: (_) => MyCartPage()));
// // //                     },
// // //                   ),
// // //                   Stack(
// // //                     children: [
// // //                       IconButton(
// // //                         icon: Icon(Icons.shopping_cart_outlined,
// // //                             color: primaryColor),
// // //                         onPressed: () async {
// // //                           await Navigator.push(
// // //                             context,
// // //                             MaterialPageRoute(
// // //                                 builder: (_) => const MyCartPage()),
// // //                           );
// // //                           _loadCartCount();
// // //                         },
// // //                       ),
// // //                       if (cartCount > 0)
// // //                         Positioned(
// // //                           right: 6,
// // //                           top: 6,
// // //                           child: Container(
// // //                             padding: const EdgeInsets.all(3),
// // //                             decoration: BoxDecoration(
// // //                               color: Colors.redAccent,
// // //                               borderRadius: BorderRadius.circular(10),
// // //                             ),
// // //                             constraints: const BoxConstraints(
// // //                                 minWidth: 16, minHeight: 16),
// // //                             child: Text('$cartCount',
// // //                                 style: const TextStyle(
// // //                                     color: Colors.white,
// // //                                     fontSize: 10,
// // //                                     fontWeight: FontWeight.bold),
// // //                                 textAlign: TextAlign.center),
// // //                           ),
// // //                         ),
// // //                     ],
// // //                   ),
// // //                 ],
// // //                 bottom: PreferredSize(
// // //                   preferredSize: const Size.fromHeight(100),
// // //                   child: Column(
// // //                     children: [
// // //                       Padding(
// // //                         padding: const EdgeInsets.symmetric(
// // //                             horizontal: 16, vertical: 8),
// // //                         child: TextField(
// // //                           onChanged: _searchProducts,
// // //                           decoration: InputDecoration(
// // //                             hintText: "Search by name or brand...",
// // //                             prefixIcon: Icon(Icons.search, color: primaryColor),
// // //                             border: OutlineInputBorder(
// // //                                 borderRadius: BorderRadius.circular(12),
// // //                                 borderSide: BorderSide.none),
// // //                             filled: true,
// // //                             fillColor: Colors.grey[200],
// // //                             contentPadding: const EdgeInsets.symmetric(
// // //                                 vertical: 0, horizontal: 16),
// // //                           ),
// // //                         ),
// // //                       ),
// // //                       TabBar(
// // //                         controller: _mainTabController,
// // //                         labelColor: primaryColor,
// // //                         unselectedLabelColor: Color(0xFF1A0A5B),
// // //                         indicatorColor: primaryColor,
// // //                         tabs: const [
// // //                           Tab(text: 'All Drones'),
// // //                           Tab(text: 'Parts'),
// // //                           Tab(text: 'Accessories'),
// // //                         ],
// // //                       ),
// // //                     ],
// // //                   ),
// // //                 ),
// // //               ),
// // //             ],
// // //             body: isLoading
// // //                 ? const Center(child: CircularProgressIndicator())
// // //                 : TabBarView(
// // //                     controller: _mainTabController,
// // //                     children: [
// // //                       buildTabView(filteredDrones, 'drone'),
// // //                       buildTabView(filteredParts, 'part'),
// // //                       buildTabView(filteredAccessories, 'accessory'),
// // //                     ],
// // //                   ),
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'dart:convert';
// // import 'package:cached_network_image/cached_network_image.dart';
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:graphql_flutter/graphql_flutter.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import '../../DroneDetailPage.dart';
// // import '../../BuyerDetails/MyCartPage.dart';
// //
// // class MarketPage extends StatefulWidget {
// //   const MarketPage({super.key});
// //
// //   @override
// //   State<MarketPage> createState() => _MarketPageState();
// // }
// //
// // class _MarketPageState extends State<MarketPage>
// //     with SingleTickerProviderStateMixin {
// //   late TabController _mainTabController;
// //
// //   List<dynamic> drones = [];
// //   List<dynamic> parts = [];
// //   List<dynamic> accessories = [];
// //
// //   List<dynamic> filteredDrones = [];
// //   List<dynamic> filteredParts = [];
// //   List<dynamic> filteredAccessories = [];
// //
// //   bool isLoading = true;
// //   String searchQuery = '';
// //   String selectedPriceFilter = 'None';
// //
// //   final String backendUrl = 'http://192.168.1.110:5001/graphql';
// //   final Color primaryColor = const Color(0xFF1A0A5B);
// //
// //   final Set<String> favoriteItems = {};
// //   final Map<String, dynamic> favoriteData = {};
// //   int cartCount = 0;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     _mainTabController = TabController(length: 3, vsync: this);
// //     _loadFavorites();
// //     _loadCartCount();
// //   }
// //
// //   @override
// //   void didChangeDependencies() {
// //     super.didChangeDependencies();
// //     fetchAllData();
// //   }
// //
// //   @override
// //   void dispose() {
// //     _mainTabController.dispose();
// //     super.dispose();
// //   }
// //
// //   Future<void> _loadCartCount() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     final saved = prefs.getString('cart') ?? '[]';
// //     final cartItems = jsonDecode(saved);
// //     setState(() => cartCount = cartItems.length);
// //   }
// //
// //   Future<void> _loadFavorites() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     final saved = prefs.getString('wishlist');
// //     if (saved != null) {
// //       final decoded = jsonDecode(saved) as List;
// //       for (var item in decoded) {
// //         final key = "${item['name']}_${item['brand']}";
// //         favoriteItems.add(key);
// //         favoriteData[key] = item;
// //       }
// //       setState(() {});
// //     }
// //   }
// //
// //   Future<void> _saveFavorites() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
// //   }
// //
// //   final String getDronesQuery =
// //       '''query { drones { droneId name brand uin price description image status sellerId sellerInfo { email phoneNumber } } }''';
// //
// //   final String getPartsQuery =
// //       '''query { parts { partId name brand price description image quantity status sellerId sellerInfo { email phoneNumber } } }''';
// //
// //   final String getAccessoriesQuery =
// //       '''query { accessories { accessoryId name brand price description image quantity status sellerId sellerInfo { email phoneNumber } } }''';
// //
// //   Future<void> fetchAllData() async {
// //     setState(() => isLoading = true);
// //
// //     try {
// //       final HttpLink httpLink = HttpLink(backendUrl);
// //       final GraphQLClient client = GraphQLClient(
// //         cache: GraphQLCache(store: InMemoryStore()),
// //         link: httpLink,
// //       );
// //
// //       final dronesRes = await client.query(
// //         QueryOptions(
// //             document: gql(getDronesQuery), fetchPolicy: FetchPolicy.noCache),
// //       );
// //       final partsRes = await client.query(
// //         QueryOptions(
// //             document: gql(getPartsQuery), fetchPolicy: FetchPolicy.noCache),
// //       );
// //       final accRes = await client.query(
// //         QueryOptions(
// //             document: gql(getAccessoriesQuery),
// //             fetchPolicy: FetchPolicy.noCache),
// //       );
// //
// //       setState(() {
// //         drones = (dronesRes.data?['drones'] ?? []).where((item) {
// //           final status = item['status']?.toString().trim().toLowerCase();
// //           return status == 'approved';
// //         }).toList();
// //
// //         parts = (partsRes.data?['parts'] ?? []).where((item) {
// //           final status = item['status']?.toString().trim().toLowerCase();
// //           return status == 'approved';
// //         }).toList();
// //
// //         accessories = (accRes.data?['accessories'] ?? []).where((item) {
// //           final status = item['status']?.toString().trim().toLowerCase();
// //           return status == 'approved';
// //         }).toList();
// //
// //         filteredDrones = drones;
// //         filteredParts = parts;
// //         filteredAccessories = accessories;
// //         isLoading = false;
// //       });
// //     } catch (e) {
// //       print("❌ Error fetching data: $e");
// //       ScaffoldMessenger.of(context)
// //           .showSnackBar(SnackBar(content: Text("Error fetching data: $e")));
// //       setState(() => isLoading = false);
// //     }
// //   }
// //
// //   void _searchProducts(String query) {
// //     setState(() {
// //       searchQuery = query.toLowerCase();
// //       filteredDrones = drones.where((item) {
// //         return item['name'].toString().toLowerCase().contains(searchQuery) ||
// //             item['brand'].toString().toLowerCase().contains(searchQuery);
// //       }).toList();
// //
// //       filteredParts = parts.where((item) {
// //         return item['name'].toString().toLowerCase().contains(searchQuery) ||
// //             item['brand'].toString().toLowerCase().contains(searchQuery);
// //       }).toList();
// //
// //       filteredAccessories = accessories.where((item) {
// //         return item['name'].toString().toLowerCase().contains(searchQuery) ||
// //             item['brand'].toString().toLowerCase().contains(searchQuery);
// //       }).toList();
// //     });
// //   }
// //
// //   Widget buildTabView(List<dynamic> items) {
// //     if (items.isEmpty) {
// //       return const Center(child: Text("No approved products found 😶"));
// //     }
// //
// //     return RefreshIndicator(
// //       onRefresh: fetchAllData,
// //       child: GridView.builder(
// //         padding: const EdgeInsets.all(12),
// //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //           crossAxisCount: 2,
// //           childAspectRatio: 0.65,
// //           crossAxisSpacing: 12,
// //           mainAxisSpacing: 12,
// //         ),
// //         itemCount: items.length,
// //         itemBuilder: (context, index) {
// //           final item = items[index];
// //           final key = "${item['name']}_${item['brand']}";
// //           final isFav = favoriteItems.contains(key);
// //
// //           return GestureDetector(
// //             onTap: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (_) => DroneDetailPage(drone: item, Drone: null),
// //                 ),
// //               );
// //             },
// //             child: Card(
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //               elevation: 3,
// //               child: Stack(
// //                 children: [
// //                   Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Expanded(
// //                         child: ClipRRect(
// //                           borderRadius: const BorderRadius.vertical(
// //                               top: Radius.circular(12)),
// //                           child: CachedNetworkImage(
// //                             imageUrl: item['image'] ?? '',
// //                             fit: BoxFit.cover,
// //                             width: double.infinity,
// //                             placeholder: (context, url) => const Center(
// //                                 child: CircularProgressIndicator()),
// //                             errorWidget: (context, url, error) =>
// //                                 const Icon(Icons.error),
// //                           ),
// //                         ),
// //                       ),
// //                       Padding(
// //                         padding: const EdgeInsets.all(8),
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: [
// //                             Text(item['name'] ?? '',
// //                                 style: GoogleFonts.lexend(
// //                                     fontWeight: FontWeight.bold)),
// //                             Text(item['brand'] ?? '',
// //                                 style: GoogleFonts.lexend(
// //                                     color: Colors.grey[600])),
// //                             const SizedBox(height: 5),
// //                             Text("₹${item['price'] ?? 0}",
// //                                 style: GoogleFonts.lexend(
// //                                     fontWeight: FontWeight.bold, fontSize: 16)),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   Positioned(
// //                     top: 10,
// //                     right: 10,
// //                     child: GestureDetector(
// //                       onTap: () async {
// //                         if (isFav) {
// //                           favoriteItems.remove(key);
// //                           favoriteData.remove(key);
// //                         } else {
// //                           favoriteItems.add(key);
// //                           favoriteData[key] = item;
// //                         }
// //                         await _saveFavorites();
// //                         setState(() {});
// //                       },
// //                       child: AnimatedContainer(
// //                         duration: const Duration(milliseconds: 250),
// //                         decoration: BoxDecoration(
// //                           shape: BoxShape.circle,
// //                           color: Colors.white.withOpacity(0.9),
// //                           boxShadow: [
// //                             BoxShadow(color: Colors.black26, blurRadius: 4)
// //                           ],
// //                         ),
// //                         padding: const EdgeInsets.all(6),
// //                         child: Icon(
// //                             isFav ? Icons.favorite : Icons.favorite_border,
// //                             color: primaryColor),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: SafeArea(
// //         child: DefaultTabController(
// //           length: 3,
// //           child: NestedScrollView(
// //             headerSliverBuilder: (_, __) => [
// //               SliverAppBar(
// //                 pinned: true,
// //                 backgroundColor: Colors.white,
// //                 foregroundColor: Colors.black,
// //                 title: Text("Products",
// //                     style: GoogleFonts.lexend(fontWeight: FontWeight.w600)),
// //                 actions: [
// //                   IconButton(
// //                     icon: const Icon(Icons.favorite_border,
// //                         color: Color(0xFF1A0A5B)),
// //                     onPressed: () async {
// //                       await Navigator.push(context,
// //                           MaterialPageRoute(builder: (_) => MyCartPage()));
// //                     },
// //                   ),
// //                   Stack(
// //                     children: [
// //                       IconButton(
// //                         icon: Icon(Icons.shopping_cart_outlined,
// //                             color: primaryColor),
// //                         onPressed: () async {
// //                           await Navigator.push(
// //                               context,
// //                               MaterialPageRoute(
// //                                   builder: (_) => const MyCartPage()));
// //                           _loadCartCount();
// //                         },
// //                       ),
// //                       if (cartCount > 0)
// //                         Positioned(
// //                           right: 6,
// //                           top: 6,
// //                           child: Container(
// //                             padding: const EdgeInsets.all(3),
// //                             decoration: BoxDecoration(
// //                                 color: Colors.redAccent,
// //                                 borderRadius: BorderRadius.circular(10)),
// //                             constraints: const BoxConstraints(
// //                                 minWidth: 16, minHeight: 16),
// //                             child: Text('$cartCount',
// //                                 style: const TextStyle(
// //                                     color: Colors.white,
// //                                     fontSize: 10,
// //                                     fontWeight: FontWeight.bold),
// //                                 textAlign: TextAlign.center),
// //                           ),
// //                         ),
// //                     ],
// //                   ),
// //                 ],
// //                 bottom: PreferredSize(
// //                   preferredSize: const Size.fromHeight(100),
// //                   child: Column(
// //                     children: [
// //                       Padding(
// //                         padding: const EdgeInsets.symmetric(
// //                             horizontal: 16, vertical: 8),
// //                         child: TextField(
// //                           onChanged: _searchProducts,
// //                           decoration: InputDecoration(
// //                             hintText: "Search by name or brand...",
// //                             prefixIcon: Icon(Icons.search, color: primaryColor),
// //                             border: OutlineInputBorder(
// //                                 borderRadius: BorderRadius.circular(12),
// //                                 borderSide: BorderSide.none),
// //                             filled: true,
// //                             fillColor: Colors.grey[200],
// //                             contentPadding: const EdgeInsets.symmetric(
// //                                 vertical: 0, horizontal: 16),
// //                           ),
// //                         ),
// //                       ),
// //                       TabBar(
// //                         controller: _mainTabController,
// //                         labelColor: primaryColor,
// //                         unselectedLabelColor: Color(0xFF1A0A5B),
// //                         indicatorColor: primaryColor,
// //                         tabs: const [
// //                           Tab(text: 'All Drones'),
// //                           Tab(text: 'Parts'),
// //                           Tab(text: 'Accessories'),
// //                         ],
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ),
// //             ],
// //             body: isLoading
// //                 ? const Center(child: CircularProgressIndicator())
// //                 : TabBarView(
// //                     controller: _mainTabController,
// //                     children: [
// //                       buildTabView(filteredDrones),
// //                       buildTabView(filteredParts),
// //                       buildTabView(filteredAccessories),
// //                     ],
// //                   ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'dart:convert';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../DroneDetailPage.dart';
// import '../../BuyerDetails/MyCartPage.dart';
//
// class MarketPage extends StatefulWidget {
//   const MarketPage({super.key});
//
//   @override
//   State<MarketPage> createState() => _MarketPageState();
// }
//
// class _MarketPageState extends State<MarketPage>
//     with SingleTickerProviderStateMixin {
//   late TabController _mainTabController;
//
//   List<dynamic> drones = [];
//   List<dynamic> parts = [];
//   List<dynamic> accessories = [];
//
//   List<dynamic> filteredDrones = [];
//   List<dynamic> filteredParts = [];
//   List<dynamic> filteredAccessories = [];
//
//   bool isLoading = true;
//   String searchQuery = '';
//   final String backendUrl = 'http://192.168.1.110:5001/graphql';
//   final Color primaryColor = const Color(0xFF1A0A5B);
//
//   final Set<String> favoriteItems = {};
//   final Map<String, dynamic> favoriteData = {};
//   int cartCount = 0;
//
//   @override
//   void initState() {
//     super.initState();
//     _mainTabController = TabController(length: 3, vsync: this);
//     _loadFavorites();
//     _loadCartCount();
//   }
//
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     fetchAllData();
//   }
//
//   @override
//   void dispose() {
//     _mainTabController.dispose();
//     super.dispose();
//   }
//
//   Future<void> _loadCartCount() async {
//     final prefs = await SharedPreferences.getInstance();
//     final saved = prefs.getString('cart') ?? '[]';
//     final cartItems = jsonDecode(saved);
//     setState(() => cartCount = cartItems.length);
//   }
//
//   Future<void> _loadFavorites() async {
//     final prefs = await SharedPreferences.getInstance();
//     final saved = prefs.getString('wishlist');
//     if (saved != null) {
//       final decoded = jsonDecode(saved) as List;
//       for (var item in decoded) {
//         final key = "${item['name']}_${item['brand']}";
//         favoriteItems.add(key);
//         favoriteData[key] = item;
//       }
//       setState(() {});
//     }
//   }
//
//   Future<void> _saveFavorites() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
//   }
//
//   final String getDronesQuery = '''
//     query {
//       drones {
//         droneId name brand uin price description image status sellerId sellerInfo { email phoneNumber }
//       }
//     }
//   ''';
//
//   final String getPartsQuery = '''
//     query {
//       parts {
//         partId name brand price description image quantity status sellerId sellerInfo { email phoneNumber }
//       }
//     }
//   ''';
//
//   final String getAccessoriesQuery = '''
//     query {
//       accessories {
//         accessoryId name brand price description image quantity status sellerId sellerInfo { email phoneNumber }
//       }
//     }
//   ''';
//
//   Future<void> fetchAllData() async {
//     setState(() => isLoading = true);
//
//     try {
//       final HttpLink httpLink = HttpLink(backendUrl);
//       final GraphQLClient client = GraphQLClient(
//         cache: GraphQLCache(store: InMemoryStore()),
//         link: httpLink,
//       );
//
//       final dronesRes = await client.query(QueryOptions(
//         document: gql(getDronesQuery),
//         fetchPolicy: FetchPolicy.noCache,
//       ));
//
//       final partsRes = await client.query(QueryOptions(
//         document: gql(getPartsQuery),
//         fetchPolicy: FetchPolicy.noCache,
//       ));
//
//       final accRes = await client.query(QueryOptions(
//         document: gql(getAccessoriesQuery),
//         fetchPolicy: FetchPolicy.noCache,
//       ));
//
//       // Ensure non-null lists
//       final droneList = dronesRes.data?['drones'] ?? [];
//       final partList = partsRes.data?['parts'] ?? [];
//       final accessoryList = accRes.data?['accessories'] ?? [];
//
//       setState(() {
//         drones = droneList
//             .where((item) =>
//                 (item['status'] ?? '').toString().trim().toLowerCase() ==
//                 'approved')
//             .toList();
//
//         parts = partList
//             .where((item) =>
//                 (item['status'] ?? '').toString().trim().toLowerCase() ==
//                 'approved')
//             .toList();
//
//         accessories = accessoryList
//             .where((item) =>
//                 (item['status'] ?? '').toString().trim().toLowerCase() ==
//                 'approved')
//             .toList();
//
//         filteredDrones = drones;
//         filteredParts = parts;
//         filteredAccessories = accessories;
//         isLoading = false;
//       });
//     } catch (e) {
//       print("❌ Error fetching data: $e");
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text("Error fetching data: $e")));
//       setState(() => isLoading = false);
//     }
//   }
//
//   void _searchProducts(String query) {
//     setState(() {
//       searchQuery = query.toLowerCase();
//
//       filteredDrones = drones
//           .where((item) =>
//               (item['name'] ?? '')
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery) ||
//               (item['brand'] ?? '')
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery))
//           .toList();
//
//       filteredParts = parts
//           .where((item) =>
//               (item['name'] ?? '')
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery) ||
//               (item['brand'] ?? '')
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery))
//           .toList();
//
//       filteredAccessories = accessories
//           .where((item) =>
//               (item['name'] ?? '')
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery) ||
//               (item['brand'] ?? '')
//                   .toString()
//                   .toLowerCase()
//                   .contains(searchQuery))
//           .toList();
//     });
//   }
//
//   Widget buildTabView(List<dynamic> items) {
//     if (items.isEmpty) {
//       return const Center(child: Text("No approved products found 😶"));
//     }
//
//     return RefreshIndicator(
//       onRefresh: fetchAllData,
//       child: GridView.builder(
//         padding: const EdgeInsets.all(12),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           childAspectRatio: 0.65,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//         ),
//         itemCount: items.length,
//         itemBuilder: (context, index) {
//           final item = items[index];
//           final key = "${item['name']}_${item['brand']}";
//           final isFav = favoriteItems.contains(key);
//
//           return GestureDetector(
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => DroneDetailPage(drone: item, Drone: null),
//                 ),
//               );
//             },
//             child: Card(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//               elevation: 3,
//               child: Stack(
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Expanded(
//                         child: ClipRRect(
//                           borderRadius: const BorderRadius.vertical(
//                               top: Radius.circular(12)),
//                           child: CachedNetworkImage(
//                             imageUrl: item['image'] ?? '',
//                             fit: BoxFit.cover,
//                             width: double.infinity,
//                             placeholder: (context, url) => const Center(
//                                 child: CircularProgressIndicator()),
//                             errorWidget: (context, url, error) =>
//                                 const Icon(Icons.error),
//                           ),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.all(8),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(item['name'] ?? '',
//                                 style: GoogleFonts.lexend(
//                                     fontWeight: FontWeight.bold)),
//                             Text(item['brand'] ?? '',
//                                 style: GoogleFonts.lexend(
//                                     color: Colors.grey[600])),
//                             const SizedBox(height: 5),
//                             Text("₹${item['price'] ?? 0}",
//                                 style: GoogleFonts.lexend(
//                                     fontWeight: FontWeight.bold, fontSize: 16)),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   Positioned(
//                     top: 10,
//                     right: 10,
//                     child: GestureDetector(
//                       onTap: () async {
//                         if (isFav) {
//                           favoriteItems.remove(key);
//                           favoriteData.remove(key);
//                         } else {
//                           favoriteItems.add(key);
//                           favoriteData[key] = item;
//                         }
//                         await _saveFavorites();
//                         setState(() {});
//                       },
//                       child: AnimatedContainer(
//                         duration: const Duration(milliseconds: 250),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: Colors.white.withOpacity(0.9),
//                           boxShadow: [
//                             BoxShadow(color: Colors.black26, blurRadius: 4)
//                           ],
//                         ),
//                         padding: const EdgeInsets.all(6),
//                         child: Icon(
//                             isFav ? Icons.favorite : Icons.favorite_border,
//                             color: primaryColor),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: DefaultTabController(
//           length: 3,
//           child: NestedScrollView(
//             headerSliverBuilder: (_, __) => [
//               SliverAppBar(
//                 pinned: true,
//                 backgroundColor: Colors.white,
//                 foregroundColor: Colors.black,
//                 title: Text("Products",
//                     style: GoogleFonts.lexend(fontWeight: FontWeight.w600)),
//                 actions: [
//                   IconButton(
//                     icon: const Icon(Icons.favorite_border,
//                         color: Color(0xFF1A0A5B)),
//                     onPressed: () async {
//                       await Navigator.push(context,
//                           MaterialPageRoute(builder: (_) => MyCartPage()));
//                     },
//                   ),
//                   Stack(
//                     children: [
//                       IconButton(
//                         icon: Icon(Icons.shopping_cart_outlined,
//                             color: primaryColor),
//                         onPressed: () async {
//                           await Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (_) => const MyCartPage()));
//                           _loadCartCount();
//                         },
//                       ),
//                       if (cartCount > 0)
//                         Positioned(
//                           right: 6,
//                           top: 6,
//                           child: Container(
//                             padding: const EdgeInsets.all(3),
//                             decoration: BoxDecoration(
//                                 color: Colors.redAccent,
//                                 borderRadius: BorderRadius.circular(10)),
//                             constraints: const BoxConstraints(
//                                 minWidth: 16, minHeight: 16),
//                             child: Text('$cartCount',
//                                 style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 10,
//                                     fontWeight: FontWeight.bold),
//                                 textAlign: TextAlign.center),
//                           ),
//                         ),
//                     ],
//                   ),
//                 ],
//                 bottom: PreferredSize(
//                   preferredSize: const Size.fromHeight(100),
//                   child: Column(
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 16, vertical: 8),
//                         child: TextField(
//                           onChanged: _searchProducts,
//                           decoration: InputDecoration(
//                             hintText: "Search by name or brand...",
//                             prefixIcon: Icon(Icons.search, color: primaryColor),
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide.none),
//                             filled: true,
//                             fillColor: Colors.grey[200],
//                             contentPadding: const EdgeInsets.symmetric(
//                                 vertical: 0, horizontal: 16),
//                           ),
//                         ),
//                       ),
//                       TabBar(
//                         controller: _mainTabController,
//                         labelColor: primaryColor,
//                         unselectedLabelColor: Color(0xFF1A0A5B),
//                         indicatorColor: primaryColor,
//                         tabs: const [
//                           Tab(text: 'All Drones'),
//                           Tab(text: 'Parts'),
//                           Tab(text: 'Accessories'),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//             body: isLoading
//                 ? const Center(child: CircularProgressIndicator())
//                 : TabBarView(
//                     controller: _mainTabController,
//                     children: [
//                       buildTabView(filteredDrones),
//                       buildTabView(filteredParts),
//                       buildTabView(filteredAccessories),
//                     ],
//                   ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../DroneDetailPage.dart';
import '../../BuyerDetails/MyCartPage.dart';

class MarketPage extends StatefulWidget {
  const MarketPage({super.key});

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage>
    with SingleTickerProviderStateMixin {
  late TabController _mainTabController;

  List<dynamic> drones = [];
  List<dynamic> parts = [];
  List<dynamic> accessories = [];

  List<dynamic> filteredDrones = [];
  List<dynamic> filteredParts = [];
  List<dynamic> filteredAccessories = [];

  bool isLoading = true;
  String searchQuery = '';
  final String backendUrl = 'http://192.168.1.110:5001/graphql';
  final Color primaryColor = const Color(0xFF1A0A5B);

  final Set<String> favoriteItems = {};
  final Map<String, dynamic> favoriteData = {};
  int cartCount = 0;

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 3, vsync: this);
    _loadFavorites();
    _loadCartCount();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    fetchAllData();
  }

  @override
  void dispose() {
    _mainTabController.dispose();
    super.dispose();
  }

  Future<void> _loadCartCount() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('cart') ?? '[]';
    final cartItems = jsonDecode(saved);
    setState(() => cartCount = cartItems.length);
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('wishlist');
    if (saved != null) {
      final decoded = jsonDecode(saved) as List;
      for (var item in decoded) {
        final key = "${item['name']}_${item['brand']}";
        favoriteItems.add(key);
        favoriteData[key] = item;
      }
      setState(() {});
    }
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
  }

  final String getDronesQuery = '''
    query { drones { droneId name brand uin price description image status sellerId sellerInfo { email phoneNumber } } }
  ''';

  final String getPartsQuery = '''
    query { parts { partId name brand price description image quantity status sellerId sellerInfo { email phoneNumber } } }
  ''';

  final String getAccessoriesQuery = '''
    query { accessories { accessoryId name brand price description image quantity status sellerId sellerInfo { email phoneNumber } } }
  ''';

  Future<void> fetchAllData() async {
    setState(() => isLoading = true);

    try {
      final HttpLink httpLink = HttpLink(backendUrl);
      final GraphQLClient client = GraphQLClient(
        cache: GraphQLCache(store: InMemoryStore()),
        link: httpLink,
      );

      final dronesRes = await client.query(
        QueryOptions(
            document: gql(getDronesQuery), fetchPolicy: FetchPolicy.noCache),
      );
      final partsRes = await client.query(
        QueryOptions(
            document: gql(getPartsQuery), fetchPolicy: FetchPolicy.noCache),
      );
      final accRes = await client.query(
        QueryOptions(
            document: gql(getAccessoriesQuery),
            fetchPolicy: FetchPolicy.noCache),
      );

      setState(() {
        // Safe null checks & only approved items
        drones = (dronesRes.data?['drones'] as List<dynamic>? ?? [])
            .where((item) =>
                (item?['status']?.toString().toLowerCase() ?? '') == 'approved')
            .toList();

        parts = (partsRes.data?['parts'] as List<dynamic>? ?? [])
            .where((item) =>
                (item?['status']?.toString().toLowerCase() ?? '') == 'approved')
            .toList();

        accessories = (accRes.data?['accessories'] as List<dynamic>? ?? [])
            .where((item) =>
                (item?['status']?.toString().toLowerCase() ?? '') == 'approved')
            .toList();

        filteredDrones = drones;
        filteredParts = parts;
        filteredAccessories = accessories;
        isLoading = false;
      });
    } catch (e) {
      print("❌ Error fetching data: $e");
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error fetching data: $e")));
      setState(() => isLoading = false);
    }
  }

  void _searchProducts(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredDrones = drones.where((item) {
        return (item['name'] ?? '').toLowerCase().contains(searchQuery) ||
            (item['brand'] ?? '').toLowerCase().contains(searchQuery);
      }).toList();

      filteredParts = parts.where((item) {
        return (item['name'] ?? '').toLowerCase().contains(searchQuery) ||
            (item['brand'] ?? '').toLowerCase().contains(searchQuery);
      }).toList();

      filteredAccessories = accessories.where((item) {
        return (item['name'] ?? '').toLowerCase().contains(searchQuery) ||
            (item['brand'] ?? '').toLowerCase().contains(searchQuery);
      }).toList();
    });
  }

  Widget buildTabView(List<dynamic> items) {
    if (items.isEmpty)
      return const Center(child: Text("No approved products found 😶"));

    return RefreshIndicator(
      onRefresh: fetchAllData,
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          final key = "${item['name']}_${item['brand']}";
          final isFav = favoriteItems.contains(key);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DroneDetailPage(drone: item, Drone: null),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12)),
                          child: CachedNetworkImage(
                            imageUrl: item['image'] ?? '',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['name'] ?? '',
                                style: GoogleFonts.lexend(
                                    fontWeight: FontWeight.bold)),
                            Text(item['brand'] ?? '',
                                style: GoogleFonts.lexend(
                                    color: Colors.grey[600])),
                            const SizedBox(height: 5),
                            Text("₹${item['price'] ?? 0}",
                                style: GoogleFonts.lexend(
                                    fontWeight: FontWeight.bold, fontSize: 16)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () async {
                        if (isFav) {
                          favoriteItems.remove(key);
                          favoriteData.remove(key);
                        } else {
                          favoriteItems.add(key);
                          favoriteData[key] = item;
                        }
                        await _saveFavorites();
                        setState(() {});
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.9),
                          boxShadow: [
                            BoxShadow(color: Colors.black26, blurRadius: 4)
                          ],
                        ),
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            color: primaryColor),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: DefaultTabController(
          length: 3,
          child: NestedScrollView(
            headerSliverBuilder: (_, __) => [
              SliverAppBar(
                pinned: true,
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                title: Text("Products",
                    style: GoogleFonts.lexend(fontWeight: FontWeight.w600)),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.favorite_border,
                        color: Color(0xFF1A0A5B)),
                    onPressed: () async {
                      await Navigator.push(context,
                          MaterialPageRoute(builder: (_) => MyCartPage()));
                    },
                  ),
                  Stack(
                    children: [
                      IconButton(
                        icon: Icon(Icons.shopping_cart_outlined,
                            color: primaryColor),
                        onPressed: () async {
                          await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const MyCartPage()));
                          _loadCartCount();
                        },
                      ),
                      if (cartCount > 0)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(10)),
                            constraints: const BoxConstraints(
                                minWidth: 16, minHeight: 16),
                            child: Text('$cartCount',
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center),
                          ),
                        ),
                    ],
                  ),
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(100),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: TextField(
                          onChanged: _searchProducts,
                          decoration: InputDecoration(
                            hintText: "Search by name or brand...",
                            prefixIcon: Icon(Icons.search, color: primaryColor),
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none),
                            filled: true,
                            fillColor: Colors.grey[200],
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 0, horizontal: 16),
                          ),
                        ),
                      ),
                      TabBar(
                        controller: _mainTabController,
                        labelColor: primaryColor,
                        unselectedLabelColor: const Color(0xFF1A0A5B),
                        indicatorColor: primaryColor,
                        tabs: const [
                          Tab(text: 'All Drones'),
                          Tab(text: 'Parts'),
                          Tab(text: 'Accessories'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
            body: isLoading
                ? const Center(child: CircularProgressIndicator())
                : TabBarView(
                    controller: _mainTabController,
                    children: [
                      buildTabView(filteredDrones),
                      buildTabView(filteredParts),
                      buildTabView(filteredAccessories),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
