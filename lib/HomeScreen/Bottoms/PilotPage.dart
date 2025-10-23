import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flyhub/PilotRegistration.dart';
import '../../pilotBookNow.dart' hide PilotBookNowPage;
import '../../PilotBookNow.dart'; // Import the booking page
import '../../BuyerDetails/MyCartPage.dart';
import '../Dynamichome.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../BuyerDetails/MyCartPage.dart';

class PilotFavoritesPage extends StatelessWidget {
  const PilotFavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Pilots")),
      body: const Center(child: Text("Your favorite pilots will appear here")),
    );
  }
}

class PilotBookingsPage extends StatelessWidget {
  const PilotBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilot Bookings")),
      body: const Center(child: Text("Your booked pilots will appear here")),
    );
  }
}

class PilotPage extends StatefulWidget {
  const PilotPage({super.key});

  @override
  State<PilotPage> createState() => _PilotPageState();
}

class _PilotPageState extends State<PilotPage> with TickerProviderStateMixin {
  late TabController _mainTabController;
  static const Color themeColor = Color(0xFF1A0A5B);

  String selectedFilter = '';
  int cartCount = 0;
  var cartItems = [];

  final List<Map<String, String>> pilots = [
    {
      "name": "Arjun Singh",
      "role": "Certified DGCA Pilot\nSpecializes in Wedding Photography",
      "specialty": "Photography",
      "image": "assets/images/pilot1.png"
    },
    {
      "name": "Maya Krishnan",
      "role": "Agricultural Survey Expert\nAvailable for Crop Monitoring",
      "specialty": "Agriculture",
      "image": "assets/images/pilot2.png"
    },
    {
      "name": "Ravi Kumar",
      "role": "Drone Survey Specialist\nAvailable for Mapping",
      "specialty": "Survey",
      "image": "assets/images/pilot3.png"
    },
    {
      "name": "Ananya Sen",
      "role": "Freelance Drone Photographer\nAvailable Today",
      "specialty": "Available Today",
      "image": "assets/images/pilot4.png"
    },
  ];

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 3, vsync: this);
    _loadCartCount();
  }

  Future<void> _loadCartCount() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('pilotCart') ?? '[]';
    cartItems = jsonDecode(saved);
    setState(() => cartCount = cartItems.length);
  }

  Future<void> _addToCart(Map<String, String> pilot) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cartItems.add(pilot);
    await prefs.setString('pilotCart', jsonEncode(cartItems));
    setState(() {
      cartCount = cartItems.length;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${pilot['name']} added to cart")),
    );
  }

  @override
  void dispose() {
    _mainTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredPilots = selectedFilter.isEmpty
        ? pilots
        : pilots.where((p) => p["specialty"] == selectedFilter).toList();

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
                title: const Text(
                  "Certified Pilots",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) =>
                          const Dynamichome(selectedIndex: 0)),
                          (Route<dynamic> route) => false,
                    );
                  },
                  child: const Icon(Icons.arrow_back),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.favorite_border,
                        color: Color(0xFF1A0A5B)),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Wishlist clicked")),
                      );
                    },
                  ),
                  Stack(children: [
                    IconButton(
                      icon: const Icon(Icons.shopping_cart_outlined,
                          color: Color(0xFF1A0A5B)),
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
                          constraints: const BoxConstraints(
                              minWidth: 16, minHeight: 16),
                          child: Text('$cartCount',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center),
                        ),
                      )
                  ]),
                  IconButton(
                    icon: Icon(Icons.filter_list_rounded, color: themeColor),
                    onPressed: _showFilterSheet,
                  ),
                ],
                bottom: TabBar(
                  controller: _mainTabController,
                  labelColor: themeColor,
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: themeColor,
                  tabs: const [
                    Tab(text: 'Near Me'),
                    Tab(text: 'Top Rated'),
                    Tab(text: 'Specialists'),
                  ],
                ),
              ),
            ],
            body: TabBarView(
              controller: _mainTabController,
              children: [
                _buildPilotList(filteredPilots),
                _buildPilotList(filteredPilots),
                _buildPilotList(filteredPilots),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: themeColor,
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const Pilotregistration()));
        },
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  Widget _buildPilotList(List<Map<String, String>> pilots) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      itemCount: pilots.length,
      itemBuilder: (context, index) {
        final pilot = pilots[index];
        return _buildPilotCard(
          pilot,
          name: pilot["name"]!,
          role: pilot["role"]!,
          image: pilot["image"]!,
        );
      },
    );
  }

  Widget _buildPilotCard(Map<String, String> pilot,
      {required String name, required String role, required String image}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 26, backgroundImage: AssetImage(image)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(role,
                    style: const TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => PilotBookNowPage(pilot: pilot)),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: themeColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child:
            const Text("Book Now", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black26, blurRadius: 10, offset: Offset(0, -3))
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(12)),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.filter_alt_rounded, color: themeColor),
                  const SizedBox(width: 8),
                  const Text(
                    "Filter Pilots",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: themeColor),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  'Photography',
                  'Survey',
                  'Agriculture',
                  'Available Today'
                ]
                    .map((filter) => ChoiceChip(
                  elevation: selectedFilter == filter ? 4 : 0,
                  label: Text(filter),
                  selected: selectedFilter == filter,
                  selectedColor: themeColor,
                  backgroundColor: Colors.grey.shade200,
                  labelStyle: TextStyle(
                    color: selectedFilter == filter
                        ? Colors.white
                        : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 10),
                  onSelected: (val) {
                    setState(() {
                      selectedFilter = val ? filter : '';
                    });
                    Navigator.pop(context);
                  },
                ))
                    .toList(),
              ),
              const SizedBox(height: 25),
              ElevatedButton.icon(
                icon: const Icon(Icons.clear_all_rounded, color: Colors.white),
                label: const Text("Clear Filters",
                    style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  setState(() => selectedFilter = '');
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}