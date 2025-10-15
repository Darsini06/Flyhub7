import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flyhub/add_accessories_form.dart';
import 'package:flyhub/add_drone_form.dart';
import 'package:flyhub/add_service_form.dart';
import 'package:flyhub/add_spare_parts.dart';
import 'package:flyhub/drone_rental_form.dart';
import 'package:image_picker/image_picker.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class RejectedProductsPage extends StatefulWidget {
  const RejectedProductsPage({super.key});

  @override
  State<RejectedProductsPage> createState() => _RejectedProductsPageState();
}

class _RejectedProductsPageState extends State<RejectedProductsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final Color primaryColor = const Color(0xFF1A0A5B);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rejected Products", style: TextStyle(color: Colors.white),),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: "Drones"),
            Tab(text: "Parts"),
            Tab(text: "Accessories"),
            Tab(text: "Rental"),
            Tab(text: "Services"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          CategoryListView(title: "Rejected Drones"),
          CategoryListView(title: "Rejected Spare Parts"),
          CategoryListView(title: "Rejected Accessories"),
          CategoryListView(title: "Rejected Rentals"),
          CategoryListView(title: "Rejected Services"),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////
/// 🧾 CATEGORY LIST VIEW WITH EDIT & DELETE OPTIONS
//////////////////////////////////////////////////////////////
class CategoryListView extends StatefulWidget {
  final String title;
  const CategoryListView({super.key, required this.title});

  @override
  State<CategoryListView> createState() => _CategoryListViewState();
}

class _CategoryListViewState extends State<CategoryListView> {
  List<String> rejectedItems = [];
  final Color primaryColor = const Color(0xFF1A0A5B);

  @override
  void initState() {
    super.initState();
    rejectedItems =
        List.generate(5, (index) => "${widget.title} ${index + 1}");
  }

  void _editItem(int index) {
    if (widget.title.contains("Drone")) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddDroneForm()),
      );
    } else if (widget.title.contains("Part")) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddSparePartForm()),
      );
    } else if (widget.title.contains("Accessories")) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddAccessoryForm()),
      );
    } else if (widget.title.contains("Rental")) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AddDroneRentalForm()),
      );
    } else if (widget.title.contains("Service")) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddServiceForm()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Editing ${rejectedItems[index]}...")),
      );
    }
  }

  void _deleteItem(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Confirmation"),
        content:
        Text("Are you sure you want to delete ${rejectedItems[index]}?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context, false),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            child: const Text("Delete"),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        rejectedItems.removeAt(index);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Item deleted successfully.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: rejectedItems.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 3,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Icon(Icons.cancel, color: primaryColor),
            title: Text(
              rejectedItems[index],
              style: TextStyle(color: primaryColor, fontWeight: FontWeight.w600),
            ),
            subtitle: const Text(
              "Rejected due to incomplete or invalid information.",
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: primaryColor.withOpacity(0.7)),
                  onPressed: () => _editItem(index),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: primaryColor),
                  onPressed: () => _deleteItem(index),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}