import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../pilotBookNow.dart';

class PilotPage extends StatefulWidget {
  const PilotPage({super.key});

  @override
  State<PilotPage> createState() => _PilotPageState();
}

class _PilotPageState extends State<PilotPage> {
  static const String GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

  List<dynamic> pilots = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchApprovedPilots();
  }

  Future<void> _fetchApprovedPilots() async {
    const String query = r'''
      query GetHirePilots {
        hirePilots {
          pilotId
          pilotName
          specification
          description
          availability
          status
          price { perHour perDay }
          certifications { url }
          resume { url }
        }
      }
    ''';

    try {
      final response = await http.post(
        Uri.parse(GRAPHQL_URL),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"query": query}),
      );

      final data = jsonDecode(response.body);

      if (data["data"] != null) {
        List<dynamic> allPilots = data["data"]["hirePilots"];

        // ✅ Only approved pilots
        pilots = allPilots
            .where((p) =>
                p["status"] != null &&
                p["status"].toString().toLowerCase() == "approved")
            .toList();
      }
    } catch (e) {
      print("❌ Error: $e");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hire Pilots")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : pilots.isEmpty
              ? const Center(child: Text("No approved pilots available"))
              : ListView.builder(
                  itemCount: pilots.length,
                  padding: const EdgeInsets.all(12),
                  itemBuilder: (context, index) {
                    final pilot = pilots[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundImage:
                              const AssetImage("assets/images/pilot1.png"),
                        ),
                        title: Text(pilot["pilotName"] ?? ""),
                        subtitle: Text(pilot["specification"] ?? ""),
                        trailing: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PilotBookNowPage(pilot: pilot),
                              ),
                            );
                          },
                          child: const Text("Book"),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
