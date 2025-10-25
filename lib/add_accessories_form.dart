import 'dart:io';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:image_picker/image_picker.dart';

class AddAccessoryForm extends StatefulWidget {
  final String sellerId; // Seller ID from logged-in user
  const AddAccessoryForm({required this.sellerId, super.key});

  @override
  _AddAccessoryFormState createState() => _AddAccessoryFormState();
}

class _AddAccessoryFormState extends State<AddAccessoryForm> {
  final _formKey = GlobalKey<FormState>();
  String name = '', brand = '', category = '', description = '';
  double? price;
  int? quantity;
  File? imageFile;
  bool _isSubmitting = false;
  final picker = ImagePicker();

  final String graphqlUrl = "http://192.168.1.110:5001/graphql";

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) setState(() => imageFile = File(pickedFile.path));
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _isSubmitting = true);

    final HttpLink link = HttpLink(graphqlUrl);
    final client = GraphQLClient(
      link: link,
      cache: GraphQLCache(store: InMemoryStore()),
    );

    final String imageUrl = imageFile == null
        ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
        : ""; // Placeholder, replace with actual upload logic

    final mutation = gql("""
      mutation CreateAccessory(\$input: AccessoryInput!) {
        createAccessory(input: \$input) {
          accessoryId
          name
          brand
          category
          price
          quantity
          description
          image
          status
          sellerId
        }
      }
    """);

    final options = MutationOptions(
      document: mutation,
      variables: {
        'input': {
          'name': name,
          'brand': brand,
          'category': category,
          'price': price ?? 0.0,
          'quantity': quantity ?? 1,
          'description': description,
          'image': imageUrl,
          'sellerId': widget.sellerId,
        },
      },
    );

    try {
      final result = await client.mutate(options);

      if (result.hasException) {
        final errorMsg = result.exception!.graphqlErrors.isNotEmpty
            ? result.exception!.graphqlErrors.first.message
            : "Network or mutation error";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("❌ Error: $errorMsg"),
            backgroundColor: Colors.redAccent,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("✅ Accessory submitted successfully!"),
            backgroundColor: Color(0xFF7F1DBA),
          ),
        );
        Navigator.pop(context, true); // send true to indicate success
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

  Widget _buildTextField(
    String label, {
    required FormFieldSetter<String> onSaved,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
        onSaved: onSaved,
        keyboardType: keyboardType,
        maxLines: maxLines,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Accessory"),
        backgroundColor: const Color(0xFF7F1DBA),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  ),
                  child: imageFile == null
                      ? const Center(
                          child: Icon(
                            Icons.image,
                            size: 60,
                            color: Color(0xFF7F1DBA),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(imageFile!, fit: BoxFit.cover),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              _buildTextField("Accessory Name", onSaved: (v) => name = v!),
              _buildTextField("Brand", onSaved: (v) => brand = v!),
              _buildTextField("Category", onSaved: (v) => category = v!),
              _buildTextField(
                "Price (₹)",
                keyboardType: TextInputType.number,
                onSaved: (v) => price = double.tryParse(v!),
              ),
              _buildTextField(
                "Quantity",
                keyboardType: TextInputType.number,
                onSaved: (v) => quantity = int.tryParse(v!),
              ),
              _buildTextField(
                "Description",
                onSaved: (v) => description = v!,
                maxLines: 3,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7F1DBA),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _isSubmitting
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Submit",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
