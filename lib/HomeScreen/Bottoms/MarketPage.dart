import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import '../../DroneDetailPage.dart';

class MarketPage extends StatefulWidget {
  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage>
    with SingleTickerProviderStateMixin {
  late TabController _mainTabController;

  List<dynamic> drones = [];
  List<dynamic> parts = [];
  List<dynamic> accessories = [];

  bool isLoading = true;

  // Backend URL
  final String backendUrl = "http://192.168.1.110:5001/graphql";

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 3, vsync: this);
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

  // GraphQL queries
  final String getDronesQuery = '''
    query {
      drones {
        id
        name
        brand
        price
        description
        image
        status
      }
    }
  ''';

  final String getPartsQuery = '''
    query {
      parts {
        id
        name
        brand
        price
        description
        image
        status
      }
    }
  ''';

  final String getAccessoriesQuery = '''
    query {
      accessories {
        id
        name
        brand
        price
        description
        image
        status
      }
    }
  ''';

  Future<void> fetchAllData() async {
    setState(() => isLoading = true);

    try {
      final HttpLink httpLink = HttpLink(backendUrl);

      final GraphQLClient client = GraphQLClient(
        cache: GraphQLCache(store: InMemoryStore()),
        link: httpLink,
      );

      // Fetch drones
      final droneResult = await client
          .query(
            QueryOptions(
              document: gql(getDronesQuery),
              fetchPolicy: FetchPolicy.noCache,
            ),
          )
          .timeout(Duration(seconds: 15));

      if (droneResult.hasException) {
        print("❌ Drone GraphQL Error: ${droneResult.exception}");
      } else {
        final allDrones = droneResult.data?['drones'] ?? [];
        drones = allDrones.where((d) => d['status'] == 'approved').toList();
      }

      // Fetch parts
      final partsResult = await client
          .query(
            QueryOptions(
              document: gql(getPartsQuery),
              fetchPolicy: FetchPolicy.noCache,
            ),
          )
          .timeout(Duration(seconds: 15));

      if (partsResult.hasException) {
        print("❌ Parts GraphQL Error: ${partsResult.exception}");
      } else {
        final allParts = partsResult.data?['parts'] ?? [];
        parts = allParts.where((p) => p['status'] == 'approved').toList();
      }

      // Fetch accessories
      final accessoriesResult = await client
          .query(
            QueryOptions(
              document: gql(getAccessoriesQuery),
              fetchPolicy: FetchPolicy.noCache,
            ),
          )
          .timeout(Duration(seconds: 15));

      if (accessoriesResult.hasException) {
        print("❌ Accessories GraphQL Error: ${accessoriesResult.exception}");
      } else {
        final allAccessories = accessoriesResult.data?['accessories'] ?? [];
        accessories = allAccessories
            .where((a) => a['status'] == 'approved')
            .toList();
      }

      setState(() => isLoading = false);
    } catch (e) {
      print("❌ Exception while fetching data: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Exception: $e")));
      setState(() => isLoading = false);
    }
  }

  Widget buildSubFilterTabs() {
    final List<String> subFilters = ['Under 50K', 'DJI', 'Camera', 'Racing'];
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: subFilters.length,
        separatorBuilder: (_, __) => SizedBox(width: 10),
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Color(0xffF7F7F8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                subFilters[index],
                style: GoogleFonts.lexend(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildMarketCard(Map<String, dynamic> item) {
    double screenWidth = MediaQuery.of(context).size.width;
    double imageHeight = screenWidth * 0.25;
    double padding = screenWidth * 0.025;
    double iconSize = screenWidth * 0.04;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DroneDetailPage(drone: item, Drone: null),
          ),
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        margin: EdgeInsets.symmetric(horizontal: padding, vertical: padding),
        elevation: 4,
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: item['image'] ?? '',
                  placeholder: (_, __) => Container(
                    height: imageHeight,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    height: imageHeight,
                    color: Colors.grey[200],
                    child: Icon(Icons.broken_image),
                  ),
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 4),
              Text(
                item['name'] ?? 'Name',
                style: GoogleFonts.lexend(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 2),
              Text(
                item['brand'] ?? '',
                style: GoogleFonts.lexend(color: Colors.grey[600]),
              ),
              SizedBox(height: 4),
              Row(
                children: List.generate(
                  5,
                  (index) =>
                      Icon(Icons.star, size: iconSize, color: Colors.orange),
                ),
              ),
              SizedBox(height: 4),
              Text(
                "₹${item['price'].toString()}",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTabView(List<dynamic> items) {
    if (items.isEmpty) return Center(child: Text("No items available"));
    return Column(
      children: [
        buildSubFilterTabs(),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.78,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return buildMarketCard(items[index]);
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Drone Rentals', style: GoogleFonts.lexend()),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        bottom: TabBar(
          controller: _mainTabController,
          labelColor: Color(0xff7057FF),
          unselectedLabelColor: Colors.grey,
          indicatorColor: Color(0xff7057FF),
          tabs: [
            Tab(text: 'All Drones'),
            Tab(text: 'Parts'),
            Tab(text: 'Accessories'),
          ],
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _mainTabController,
              children: [
                buildTabView(drones),
                buildTabView(parts),
                buildTabView(accessories),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff7057FF),
        onPressed: fetchAllData,
        child: Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }
}
