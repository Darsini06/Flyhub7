import 'package:flutter/material.dart';

class ApprovalProductsPage extends StatefulWidget {
  const ApprovalProductsPage({super.key});

  @override
  State<ApprovalProductsPage> createState() => _ApprovalProductsPageState();
}

class _ApprovalProductsPageState extends State<ApprovalProductsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
        title: const Text("Approval Products"),
        backgroundColor: Colors.green,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: Colors.white,
          indicatorColor: Colors.white,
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
          ApprovedCategoryList(title: "Approved Drones"),
          ApprovedCategoryList(title: "Approved Spare Parts"),
          ApprovedCategoryList(title: "Approved Accessories"),
          ApprovedCategoryList(title: "Approved Rentals"),
          ApprovedCategoryList(title: "Approved Services"),
        ],
      ),
    );
  }
}

class ApprovedCategoryList extends StatelessWidget {
  final String title;
  const ApprovedCategoryList({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 5, // placeholder data
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Icons.verified, color: Colors.green),
            title: Text("$title ${index + 1}"),
            subtitle: const Text("Approved successfully by admin."),
            trailing: const Icon(Icons.check_circle_outline),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("$title ${index + 1} details coming soon"),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
