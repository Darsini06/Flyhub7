import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../CommonClass/ApiClass.dart';
import '../../CommonClass/Utils.dart';
import '../../BuyerDetails/MyCartPage.dart';

class RentalsPage extends StatefulWidget {
  const RentalsPage({Key? key}) : super(key: key);

  @override
  State<RentalsPage> createState() => _RentalsPageState();
}

class _RentalsPageState extends State<RentalsPage> {
  final ApiClass _apiClass = ApiClass();

  List<dynamic> droneList = [];
  List<dynamic> filteredDrones = [];
  final Set<int> favoriteItems = {};
  final Map<int, dynamic> favoriteData = {};
  int cartCount = 0;

  final List<String> filters = ['All', 'Today', 'Professional', 'With Pilot', 'Insured'];
  String selectedFilter = 'All';
  String searchQuery = '';

  final Color primaryColor = const Color(0xFF1A0A5B);

  @override
  void initState() {
    super.initState();
    _loadFavorites();
    _loadCartCount();
    getDroneList();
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
        favoriteItems.add(item['id']);
        favoriteData[item['id']] = item;
      }
      setState(() {});
    }
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('wishlist', jsonEncode(favoriteData.values.toList()));
  }

  Future<void> getDroneList() async {
    if (await Utils.checkInternetConnection()) {
      var response = await _apiClass.getDroneList("2");
      if (response != null && response['status'] == 'success') {
        setState(() {
          droneList = response['items'] ?? [];
          filteredDrones = droneList;
        });
      }
    }
  }

  void applyFilter(String filter) {
    setState(() {
      selectedFilter = filter;
      if (filter == 'All') {
        filteredDrones = droneList;
      } else if (filter == 'Insured') {
        filteredDrones =
            droneList.where((d) => (d['insurance'] ?? false) == true).toList();
      } else if (filter == 'With Pilot') {
        filteredDrones = droneList
            .where((d) =>
        (d['with_pilot'] ?? false) == true ||
            (d['pilot']?.toString().toLowerCase() == 'yes'))
            .toList();
      } else if (filter == 'Professional') {
        filteredDrones = droneList
            .where((d) => d['type']?.toString().toLowerCase() == 'professional')
            .toList();
      } else if (filter == 'Today') {
        filteredDrones = droneList
            .where((d) => d['available_today']?.toString() == 'true')
            .toList();
      }
    });
  }

  void _searchDrones(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredDrones = droneList
          .where((d) =>
      (d['model'] ?? '').toString().toLowerCase().contains(searchQuery) ||
          (d['specs'] ?? '').toString().toLowerCase().contains(searchQuery))
          .toList();
    });
  }

  void openFilterDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            runSpacing: 10,
            children: [
              Text("Filter Drones",
                  style: GoogleFonts.lexend(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Wrap(
                spacing: 10,
                children: filters.map((filter) {
                  bool isSelected = selectedFilter == filter;
                  return ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (_) {
                      Navigator.pop(context);
                      applyFilter(filter);
                    },
                    labelStyle: GoogleFonts.lexend(
                        color: isSelected ? Colors.white : Colors.black),
                    selectedColor: primaryColor,
                    backgroundColor: const Color(0xffF1F1F1),
                  );
                }).toList(),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    applyFilter('All');
                  },
                  child: Text("Clear Filter",
                      style: GoogleFonts.lexend(color: Colors.red)),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget buildRentalCard(Map<String, dynamic> drone) {
    final id = drone['id'] ?? drone.hashCode;
    final isFav = favoriteItems.contains(id);

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      margin: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: CachedNetworkImage(
                imageUrl: drone['image1'] ?? '',
                fit: BoxFit.cover,
                width: double.infinity,
                height: 180,
                placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) =>
                const Icon(Icons.error, size: 50),
              ),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: GestureDetector(
                onTap: () async {
                  if (isFav) {
                    favoriteItems.remove(id);
                    favoriteData.remove(id);
                  } else {
                    favoriteItems.add(id);
                    favoriteData[id] = drone;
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
                     Icons.favorite ,

                    size: 22,
                  ),
                ),
              ),
            )
          ]),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(drone['model'] ?? 'Unnamed Drone',
                    style: GoogleFonts.lexend(fontWeight: FontWeight.bold)),
                Text(drone['specs'] ?? 'Specifications',
                    style: GoogleFonts.lexend(color: Colors.grey[600])),
                const SizedBox(height: 8),
                Text("₹${drone['price_per_hour'] ?? 0}/hr",
                    style: GoogleFonts.lexend(
                        fontWeight: FontWeight.bold, color: primaryColor)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8))),
                    onPressed: () {},
                    child: Text("Book Now",
                        style: GoogleFonts.lexend(color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: RefreshIndicator(
          color: primaryColor,
          onRefresh: getDroneList,
          child: Column(
            children: [
              // AppBar replacement with back arrow
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text("Drone Rentals",
                          style: GoogleFonts.lexend(
                              fontWeight: FontWeight.w600, fontSize: 20)),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.favorite_border, color: Color(0xFF1A0A5B)),
                          onPressed: () async {
                            // Navigate to Wishlist if needed
                          },
                        ),
                        Stack(
                          children: [
                            IconButton(
                              icon: Icon(Icons.shopping_cart_outlined, color: primaryColor),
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
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  constraints:
                                  const BoxConstraints(minWidth: 16, minHeight: 16),
                                  child: Text('$cartCount',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center),
                                ),
                              )
                          ],
                        ),
                        IconButton(
                          icon: Icon(Icons.filter_list_rounded, color: primaryColor),
                          onPressed: openFilterDialog,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: TextField(
                  onChanged: _searchDrones,
                  decoration: InputDecoration(
                    hintText: "Search drones...",
                    prefixIcon: Icon(Icons.search, color: primaryColor),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey[200],
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 0, horizontal: 16),
                  ),
                ),
              ),
              // Drone List/Grid
              Expanded(
                child: filteredDrones.isEmpty
                    ? ListView(
                  children: [
                    SizedBox(
                      height: MediaQuery.of(context).size.height - 150,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.airplanemode_inactive,
                                size: 80, color: Colors.grey),
                            const SizedBox(height: 10),
                            Text("No drones available 😶",
                                style: GoogleFonts.lexend(
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500)),
                            if (selectedFilter != 'All')
                              TextButton(
                                onPressed: () => applyFilter('All'),
                                child: Text("Clear Filter",
                                    style: GoogleFonts.lexend(
                                        color: primaryColor)),
                              )
                          ],
                        ),
                      ),
                    ),
                  ],
                )
                    : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.75,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12),
                  itemCount: filteredDrones.length,
                  itemBuilder: (context, i) =>
                      buildRentalCard(filteredDrones[i]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}