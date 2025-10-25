import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class AddJobForm extends StatefulWidget {
  final String sellerId; // Pass Seller.customId
  const AddJobForm({required this.sellerId, super.key});

  @override
  State<AddJobForm> createState() => _AddJobFormState();
}

class _AddJobFormState extends State<AddJobForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController jobNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController requirementController = TextEditingController();

  String jobType = 'Full-time';
  String experience = 'Fresher';
  bool _isSubmitting = false;

  final String graphqlUrl = "http://192.168.1.110:5001/graphql";
  final Color themeColor = const Color(0xFF1A0A5B);

  @override
  void dispose() {
    jobNameController.dispose();
    companyNameController.dispose();
    locationController.dispose();
    salaryController.dispose();
    descriptionController.dispose();
    requirementController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);

    final HttpLink link = HttpLink(graphqlUrl);
    final client = GraphQLClient(link: link, cache: GraphQLCache());

    const mutation = r"""
      mutation AddJob($input: JobInput!) {
        addJob(input: $input) {
          jobId
          jobName
          companyName
          location
          email
          phoneNumber
        }
      }
    """;

    final options = MutationOptions(
      document: gql(mutation),
      variables: {
        "input": {
          "jobName": jobNameController.text,
          "companyName": companyNameController.text,
          "jobType": jobType,
          "experience": experience,
          "location": locationController.text,
          "salary": salaryController.text,
          "description": descriptionController.text,
          "requirement": requirementController.text,
          "sellerId": widget.sellerId, // auto-fill email/phone on backend
        },
      },
    );

    try {
      final result = await client.mutate(options);

      if (result.hasException) {
        final errorMsg = result.exception!.graphqlErrors.isNotEmpty
            ? result.exception!.graphqlErrors.first.message
            : result.exception!.linkException != null
                ? "Network Error: ${result.exception!.linkException}"
                : "Unknown error";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("❌ Error: $errorMsg"),
            backgroundColor: Colors.redAccent,
          ),
        );
      } else {
        final jobData = result.data?['addJob'];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "✅ Job posted!\nID: ${jobData['jobId']}\nEmail: ${jobData['email']}\nPhone: ${jobData['phoneNumber']}",
            ),
            backgroundColor: Colors.green,
          ),
        );
        _formKey.currentState!.reset();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Unexpected Error: $e"),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Job Post", style: TextStyle(color: themeColor)),
        backgroundColor: Colors.white,
        foregroundColor: themeColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField("Job Title", controller: jobNameController),
              _buildTextField("Company Name",
                  controller: companyNameController),
              _buildDropdown(
                label: "Job Type",
                value: jobType,
                items: ['Full-time', 'Part-time', 'Contract', 'Internship'],
                onChanged: (v) => setState(() => jobType = v!),
              ),
              _buildDropdown(
                label: "Experience",
                value: experience,
                items: ['Fresher', '1-2 years', '3-5 years', '5+ years'],
                onChanged: (v) => setState(() => experience = v!),
              ),
              _buildTextField("Location", controller: locationController),
              _buildTextField("Salary (₹)",
                  controller: salaryController,
                  keyboardType: TextInputType.number),
              _buildTextField("Description",
                  controller: descriptionController, maxLines: 3),
              _buildTextField("Requirement",
                  controller: requirementController, maxLines: 3),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeColor,
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: _isSubmitting
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Post Job",
                        style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label,
      {required TextEditingController controller,
      int maxLines = 1,
      TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        validator: (v) => v == null || v.isEmpty ? "Please enter $label" : null,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildDropdown(
      {required String label,
      required String value,
      required List<String> items,
      required void Function(String?) onChanged}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: onChanged,
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
