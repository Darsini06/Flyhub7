// // import 'package:flutter/material.dart';
// // import 'package:graphql_flutter/graphql_flutter.dart';
// //
// // class RentalsPage extends StatefulWidget {
// //   @override
// //   State<RentalsPage> createState() => _RentalsPageState();
// // }
// //
// // class _RentalsPageState extends State<RentalsPage> {
// //   final String graphqlUrl =
// //       "http://192.168.1.110:5001/graphql"; // Backend GraphQL URL
// //   late GraphQLClient client;
// //   List<dynamic> rentalList = [];
// //   bool loading = true;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     client = GraphQLClient(
// //       link: HttpLink(graphqlUrl),
// //       cache: GraphQLCache(store: InMemoryStore()),
// //     );
// //     fetchRentals();
// //   }
// //
// //   Future<void> fetchRentals() async {
// //     setState(() => loading = true);
// //
// //     const query = r'''
// //       query {
// //         rentals {
// //           id
// //           name
// //           brand
// //           location
// //           pricePerHour
// //           pricePerDay
// //           description
// //           status
// //         }
// //       }
// //     ''';
// //
// //     try {
// //       final result = await client.query(QueryOptions(document: gql(query)));
// //
// //       if (result.hasException) {
// //         print("Error fetching rentals: ${result.exception.toString()}");
// //         rentalList = [];
// //       } else {
// //         // Only keep approved rentals
// //         rentalList = (result.data?['rentals'] ?? [])
// //             .where((r) => r['status'] == 'approved')
// //             .toList();
// //       }
// //     } catch (e) {
// //       print("Unexpected error: $e");
// //       rentalList = [];
// //     }
// //
// //     setState(() => loading = false);
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Approved Rentals"),
// //         actions: [
// //           IconButton(icon: Icon(Icons.refresh), onPressed: fetchRentals),
// //         ],
// //       ),
// //       body: loading
// //           ? Center(child: CircularProgressIndicator())
// //           : rentalList.isEmpty
// //           ? Center(child: Text("No approved rentals"))
// //           : Padding(
// //               padding: const EdgeInsets.all(8.0),
// //               child: ListView.builder(
// //                 itemCount: rentalList.length,
// //                 itemBuilder: (_, index) {
// //                   var r = rentalList[index];
// //                   return Card(
// //                     elevation: 4,
// //                     margin: EdgeInsets.symmetric(vertical: 8),
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(12.0),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             r['name'] ?? '',
// //                             style: TextStyle(
// //                               fontSize: 20,
// //                               fontWeight: FontWeight.bold,
// //                             ),
// //                           ),
// //                           SizedBox(height: 4),
// //                           if (r['brand'] != null)
// //                             Text(
// //                               "Brand: ${r['brand']}",
// //                               style: TextStyle(color: Colors.grey[700]),
// //                             ),
// //                           if (r['location'] != null)
// //                             Text(
// //                               "Location: ${r['location']}",
// //                               style: TextStyle(color: Colors.grey[700]),
// //                             ),
// //                           SizedBox(height: 8),
// //                           Text(
// //                             "Price: ₹${r['pricePerHour']}/hr • ₹${r['pricePerDay']}/day",
// //                             style: TextStyle(color: Colors.green[700]),
// //                           ),
// //                           SizedBox(height: 8),
// //                           if (r['description'] != null)
// //                             Text(
// //                               r['description'],
// //                               style: TextStyle(color: Colors.black87),
// //                             ),
// //                         ],
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //     );
// //   }
// // }
//
// // import 'package:flutter/material.dart';
// // import 'package:graphql_flutter/graphql_flutter.dart';
// //
// // class RentalsPage extends StatefulWidget {
// //   @override
// //   State<RentalsPage> createState() => _RentalsPageState();
// // }
// //
// // class _RentalsPageState extends State<RentalsPage> {
// //   final String graphqlUrl =
// //       "http://192.168.1.110:5001/graphql"; // Backend GraphQL URL
// //   late GraphQLClient client;
// //   List<dynamic> rentalList = [];
// //   bool loading = true;
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     client = GraphQLClient(
// //       link: HttpLink(graphqlUrl),
// //       cache: GraphQLCache(store: InMemoryStore()),
// //     );
// //     fetchRentals();
// //   }
// //
// //   Future<void> fetchRentals() async {
// //     setState(() => loading = true);
// //
// //     // Query updated to use rentalId & uin
// //     const query = r'''
// //       query {
// //         rentals {
// //           rentalId
// //           uin
// //           name
// //           brand
// //           location
// //           pricePerHour
// //           pricePerDay
// //           description
// //           status
// //         }
// //       }
// //     ''';
// //
// //     try {
// //       final result = await client.query(QueryOptions(document: gql(query)));
// //
// //       if (result.hasException) {
// //         print("Error fetching rentals: ${result.exception.toString()}");
// //         rentalList = [];
// //       } else {
// //         // Only keep approved rentals (case-insensitive)
// //         rentalList = (result.data?['rentals'] ?? [])
// //             .where((r) => (r['status'] ?? '').toLowerCase() == 'approved')
// //             .toList();
// //       }
// //     } catch (e) {
// //       print("Unexpected error: $e");
// //       rentalList = [];
// //     }
// //
// //     setState(() => loading = false);
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Approved Rentals"),
// //         actions: [
// //           IconButton(icon: Icon(Icons.refresh), onPressed: fetchRentals),
// //         ],
// //       ),
// //       body: loading
// //           ? Center(child: CircularProgressIndicator())
// //           : rentalList.isEmpty
// //           ? Center(child: Text("No approved rentals"))
// //           : Padding(
// //               padding: const EdgeInsets.all(8.0),
// //               child: ListView.builder(
// //                 itemCount: rentalList.length,
// //                 itemBuilder: (_, index) {
// //                   var r = rentalList[index];
// //                   return Card(
// //                     elevation: 4,
// //                     margin: EdgeInsets.symmetric(vertical: 8),
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(12),
// //                     ),
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(12.0),
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             r['name'] ?? '',
// //                             style: TextStyle(
// //                               fontSize: 20,
// //                               fontWeight: FontWeight.bold,
// //                             ),
// //                           ),
// //                           SizedBox(height: 4),
// //                           if (r['brand'] != null)
// //                             Text(
// //                               "Brand: ${r['brand']}",
// //                               style: TextStyle(color: Colors.grey[700]),
// //                             ),
// //                           if (r['location'] != null)
// //                             Text(
// //                               "Location: ${r['location']}",
// //                               style: TextStyle(color: Colors.grey[700]),
// //                             ),
// //                           SizedBox(height: 8),
// //                           Text(
// //                             "Price: ₹${r['pricePerHour']}/hr • ₹${r['pricePerDay']}/day",
// //                             style: TextStyle(color: Colors.green[700]),
// //                           ),
// //                           SizedBox(height: 8),
// //                           if (r['description'] != null)
// //                             Text(
// //                               r['description'],
// //                               style: TextStyle(color: Colors.black87),
// //                             ),
// //                           SizedBox(height: 8),
// //                           Text(
// //                             "Rental ID: ${r['rentalId'] ?? r['uin']}",
// //                             style: TextStyle(color: Colors.blueGrey),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //             ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
//
// class RentalsPage extends StatefulWidget {
//   @override
//   State<RentalsPage> createState() => _RentalsPageState();
// }
//
// class _RentalsPageState extends State<RentalsPage> {
//   final String graphqlUrl =
//       "http://192.168.1.110:5001/graphql"; // Backend GraphQL URL
//   late GraphQLClient client;
//   List<dynamic> rentalList = [];
//   bool loading = true;
//
//   @override
//   void initState() {
//     super.initState();
//     client = GraphQLClient(
//       link: HttpLink(graphqlUrl),
//       cache: GraphQLCache(store: InMemoryStore()),
//     );
//     fetchRentals();
//   }
//
//   Future<void> fetchRentals() async {
//     setState(() => loading = true);
//
//     const query = r'''
//       query {
//         rentals {
//           rentalId
//           name
//           brand
//           location
//           pricePerHour
//           pricePerDay
//           description
//           status
//         }
//       }
//     ''';
//
//     try {
//       final result = await client.query(QueryOptions(document: gql(query)));
//
//       if (result.hasException) {
//         print("Error fetching rentals: ${result.exception.toString()}");
//         rentalList = [];
//       } else {
//         // Debug: print all rentals fetched from backend
//         print("All rentals fetched: ${result.data?['rentals']}");
//
//         // Filter only approved rentals (case-insensitive)
//         rentalList = (result.data?['rentals'] ?? [])
//             .where((r) =>
//                 r['status'] != null &&
//                 r['status'].toString().toLowerCase() == 'approved')
//             .toList();
//
//         // Debug: print filtered approved rentals
//         print("Approved rentals: $rentalList");
//       }
//     } catch (e) {
//       print("Unexpected error: $e");
//       rentalList = [];
//     }
//
//     setState(() => loading = false);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Approved Rentals"),
//         actions: [
//           IconButton(icon: Icon(Icons.refresh), onPressed: fetchRentals),
//         ],
//       ),
//       body: loading
//           ? Center(child: CircularProgressIndicator())
//           : rentalList.isEmpty
//               ? Center(child: Text("No approved rentals"))
//               : Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: ListView.builder(
//                     itemCount: rentalList.length,
//                     itemBuilder: (_, index) {
//                       var r = rentalList[index];
//                       return Card(
//                         elevation: 4,
//                         margin: EdgeInsets.symmetric(vertical: 8),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 r['name'] ?? '',
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 4),
//                               if (r['brand'] != null)
//                                 Text(
//                                   "Brand: ${r['brand']}",
//                                   style: TextStyle(color: Colors.grey[700]),
//                                 ),
//                               if (r['location'] != null)
//                                 Text(
//                                   "Location: ${r['location']}",
//                                   style: TextStyle(color: Colors.grey[700]),
//                                 ),
//                               SizedBox(height: 8),
//                               Text(
//                                 "Price: ₹${r['pricePerHour']}/hr • ₹${r['pricePerDay']}/day",
//                                 style: TextStyle(color: Colors.green[700]),
//                               ),
//                               SizedBox(height: 8),
//                               if (r['description'] != null)
//                                 Text(
//                                   r['description'],
//                                   style: TextStyle(color: Colors.black87),
//                                 ),
//                               SizedBox(height: 8),
//                               Text(
//                                 "Rental ID: ${r['rentalId'] ?? r['uin']}",
//                                 style: TextStyle(color: Colors.blueGrey),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class RentalsPage extends StatefulWidget {
  @override
  State<RentalsPage> createState() => _RentalsPageState();
}

class _RentalsPageState extends State<RentalsPage> {
  final String graphqlUrl =
      "http://192.168.1.110:5001/graphql"; // Backend GraphQL URL
  late GraphQLClient client;
  List<dynamic> rentalList = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    client = GraphQLClient(
      link: HttpLink(graphqlUrl),
      cache: GraphQLCache(store: InMemoryStore()),
    );
    fetchRentals();
  }

  Future<void> fetchRentals() async {
    setState(() => loading = true);

    const query = r'''
      query {
        rentals {
          rentalId
          name
          brand
          location
          pricePerHour
          pricePerDay
          description
          status
        }
      }
    ''';

    try {
      final result = await client.query(QueryOptions(document: gql(query)));

      if (result.hasException) {
        print("Error fetching rentals: ${result.exception.toString()}");
        rentalList = [];
      } else {
        // Debug: print all rentals fetched from backend
        print("All rentals fetched: ${result.data?['rentals']}");

        // Filter only approved rentals (case-insensitive)
        rentalList = (result.data?['rentals'] ?? [])
            .where((r) =>
                r['status'] != null &&
                r['status'].toString().toLowerCase() == 'approved')
            .toList();

        // Debug: print filtered approved rentals
        print("Approved rentals: $rentalList");
      }
    } catch (e) {
      print("Unexpected error: $e");
      rentalList = [];
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Approved Rentals"),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: fetchRentals),
        ],
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : rentalList.isEmpty
              ? Center(child: Text("No approved rentals"))
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: rentalList.length,
                    itemBuilder: (_, index) {
                      var r = rentalList[index];
                      return Card(
                        elevation: 4,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                r['name'] ?? '',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              if (r['brand'] != null)
                                Text(
                                  "Brand: ${r['brand']}",
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              if (r['location'] != null)
                                Text(
                                  "Location: ${r['location']}",
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              SizedBox(height: 8),
                              Text(
                                "Price: ₹${r['pricePerHour']}/hr • ₹${r['pricePerDay']}/day",
                                style: TextStyle(color: Colors.green[700]),
                              ),
                              SizedBox(height: 8),
                              if (r['description'] != null)
                                Text(
                                  r['description'],
                                  style: TextStyle(color: Colors.black87),
                                ),
                              // Rental ID removed
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
