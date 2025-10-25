// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:graphql_flutter/graphql_flutter.dart';
// // import 'package:image_picker/image_picker.dart';
// //
// // class AddDroneRentalForm extends StatefulWidget {
// //   @override
// //   _AddDroneRentalFormState createState() => _AddDroneRentalFormState();
// // }
// //
// // class _AddDroneRentalFormState extends State<AddDroneRentalForm> {
// //   final _formKey = GlobalKey<FormState>();
// //
// //   String name = '';
// //   String brand = '';
// //   String location = '';
// //   String description = '';
// //   double? perHour;
// //   double? perDay;
// //   File? imageFile;
// //
// //   bool _isSubmitting = false;
// //   final picker = ImagePicker();
// //
// //   final TextEditingController perHourController = TextEditingController();
// //   final TextEditingController perDayController = TextEditingController();
// //   final TextEditingController locationController = TextEditingController();
// //
// //   final String graphqlUrl = "http://192.168.1.110:5001/graphql";
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     perHourController.addListener(_updatePerDay);
// //   }
// //
// //   @override
// //   void dispose() {
// //     perHourController.dispose();
// //     perDayController.dispose();
// //     locationController.dispose();
// //     super.dispose();
// //   }
// //
// //   void _updatePerDay() {
// //     if (perHourController.text.isEmpty) {
// //       perDayController.text = '';
// //       return;
// //     }
// //     final hourValue = double.tryParse(perHourController.text);
// //     if (hourValue != null) {
// //       final dayValue = hourValue * 24;
// //       perDayController.text = dayValue.toStringAsFixed(2);
// //     } else {
// //       perDayController.text = '';
// //     }
// //   }
// //
// //   Future<void> _pickImage() async {
// //     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
// //     if (pickedFile != null) {
// //       setState(() {
// //         imageFile = File(pickedFile.path);
// //       });
// //     }
// //   }
// //
// //   Future<void> _submitForm() async {
// //     if (!_formKey.currentState!.validate()) return;
// //     _formKey.currentState!.save();
// //     setState(() => _isSubmitting = true);
// //
// //     final HttpLink link = HttpLink(graphqlUrl);
// //     final client = GraphQLClient(
// //       link: link,
// //       cache: GraphQLCache(store: InMemoryStore()),
// //     );
// //
// //     // You can upload image to your server or use a placeholder
// //     final String imageUrl = imageFile != null
// //         ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
// //         : "";
// //
// //     final mutation = gql("""
// //       mutation CreateRental(\$input: RentalInput!) {
// //         createRental(input: \$input) {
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
// //     """);
// //
// //     final options = MutationOptions(
// //       document: mutation,
// //       variables: {
// //         'input': {
// //           'name': name,
// //           'brand': brand,
// //           'location': location,
// //           'pricePerHour': perHour,
// //           'pricePerDay': perDay,
// //           'description': description,
// //           'status': "pending", // optional
// //         },
// //       },
// //     );
// //
// //     try {
// //       final result = await client.mutate(options);
// //
// //       if (result.hasException) {
// //         final errorMsg = result.exception!.graphqlErrors.isNotEmpty
// //             ? result.exception!.graphqlErrors.first.message
// //             : "Network error or invalid mutation";
// //
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text("Error: $errorMsg"),
// //             backgroundColor: Colors.red,
// //           ),
// //         );
// //       } else {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text("✅ Rental submitted successfully!"),
// //             backgroundColor: Colors.green,
// //           ),
// //         );
// //         Navigator.pop(context);
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text("Unexpected Error: $e"),
// //           backgroundColor: Colors.red,
// //         ),
// //       );
// //     } finally {
// //       setState(() => _isSubmitting = false);
// //     }
// //   }
// //
// //   Widget _buildTextField(
// //     String label, {
// //     FormFieldSetter<String>? onSaved,
// //     TextEditingController? controller,
// //     TextInputType keyboardType = TextInputType.text,
// //     int maxLines = 1,
// //     bool readOnly = false,
// //   }) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 8),
// //       child: TextFormField(
// //         controller: controller,
// //         readOnly: readOnly,
// //         decoration: InputDecoration(
// //           labelText: label,
// //           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
// //         ),
// //         validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
// //         onSaved: onSaved,
// //         keyboardType: keyboardType,
// //         maxLines: maxLines,
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text("Add Drone for Rental"),
// //         backgroundColor: Colors.purple,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: EdgeInsets.all(16),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             children: [
// //               GestureDetector(
// //                 onTap: _pickImage,
// //                 child: Container(
// //                   height: 160,
// //                   width: double.infinity,
// //                   decoration: BoxDecoration(
// //                     color: Colors.grey[200],
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   child: imageFile == null
// //                       ? Center(child: Text("Tap to upload image"))
// //                       : ClipRRect(
// //                           borderRadius: BorderRadius.circular(12),
// //                           child: Image.file(imageFile!, fit: BoxFit.cover),
// //                         ),
// //                 ),
// //               ),
// //               SizedBox(height: 16),
// //               _buildTextField("Drone Name", onSaved: (v) => name = v!),
// //               _buildTextField("Brand", onSaved: (v) => brand = v!),
// //               _buildTextField(
// //                 "Location",
// //                 controller: locationController,
// //                 onSaved: (v) => location = v!,
// //               ),
// //               _buildTextField(
// //                 "Per Hour (₹)",
// //                 controller: perHourController,
// //                 keyboardType: TextInputType.number,
// //                 onSaved: (v) => perHour = double.tryParse(v!),
// //               ),
// //               _buildTextField(
// //                 "Per Day (₹)",
// //                 controller: perDayController,
// //                 readOnly: true,
// //                 onSaved: (v) => perDay = double.tryParse(v!),
// //               ),
// //               _buildTextField(
// //                 "Description",
// //                 onSaved: (v) => description = v!,
// //                 maxLines: 3,
// //               ),
// //               SizedBox(height: 20),
// //               ElevatedButton(
// //                 onPressed: _isSubmitting ? null : _submitForm,
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.purple,
// //                   padding: EdgeInsets.symmetric(vertical: 12, horizontal: 50),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(10),
// //                   ),
// //                 ),
// //                 child: _isSubmitting
// //                     ? CircularProgressIndicator(color: Colors.white)
// //                     : Text("Submit", style: TextStyle(fontSize: 16)),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:image_picker/image_picker.dart';
//
// class AddDroneRentalForm extends StatefulWidget {
//   final String sellerId; // ✅ Receive sellerId from parent
//   const AddDroneRentalForm({required this.sellerId, super.key});
//
//   @override
//   _AddDroneRentalFormState createState() => _AddDroneRentalFormState();
// }
//
// class _AddDroneRentalFormState extends State<AddDroneRentalForm> {
//   final _formKey = GlobalKey<FormState>();
//
//   String name = '';
//   String brand = '';
//   String location = '';
//   String description = '';
//   double? perHour;
//   double? perDay;
//   int quantity = 1;
//   File? imageFile;
//
//   bool _isSubmitting = false;
//   final picker = ImagePicker();
//
//   final TextEditingController perHourController = TextEditingController();
//   final TextEditingController perDayController = TextEditingController();
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController quantityController = TextEditingController(
//     text: "1",
//   );
//
//   final String graphqlUrl = "http://192.168.1.110:5001/graphql";
//
//   @override
//   void initState() {
//     super.initState();
//     perHourController.addListener(_updatePerDay);
//   }
//
//   @override
//   void dispose() {
//     perHourController.dispose();
//     perDayController.dispose();
//     locationController.dispose();
//     quantityController.dispose();
//     super.dispose();
//   }
//
//   void _updatePerDay() {
//     if (perHourController.text.isEmpty) {
//       perDayController.text = '';
//       return;
//     }
//     final hourValue = double.tryParse(perHourController.text);
//     if (hourValue != null) {
//       perDayController.text = (hourValue * 24).toStringAsFixed(2);
//     } else {
//       perDayController.text = '';
//     }
//   }
//
//   Future<void> _pickImage() async {
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//     if (pickedFile != null) {
//       setState(() => imageFile = File(pickedFile.path));
//     }
//   }
//
//   Future<void> _submitForm() async {
//     if (!_formKey.currentState!.validate()) return;
//     _formKey.currentState!.save();
//     setState(() => _isSubmitting = true);
//
//     final HttpLink link = HttpLink(graphqlUrl);
//     final client = GraphQLClient(
//       link: link,
//       cache: GraphQLCache(store: InMemoryStore()),
//     );
//
//     final String uin = "UIN-${DateTime.now().millisecondsSinceEpoch}";
//     final String imageUrl = imageFile != null
//         ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
//         : "";
//
//     final mutation = gql("""
//       mutation CreateRental(\$input: RentalInput!) {
//         createRental(input: \$input) {
//           rentalId
//           uin
//           name
//           brand
//           location
//           pricePerHour
//           pricePerDay
//           description
//           image
//           quantity
//           status
//           sellerId
//         }
//       }
//     """);
//
//     final options = MutationOptions(
//       document: mutation,
//       variables: {
//         'input': {
//           'uin': uin,
//           'name': name,
//           'brand': brand.isNotEmpty ? brand : "Unknown",
//           'location': location.isNotEmpty ? location : "Unknown",
//           'pricePerHour': perHour ?? 0.0,
//           'pricePerDay': perDay ?? (perHour != null ? perHour! * 24 : 0.0),
//           'description': description.isNotEmpty
//               ? description
//               : "No description",
//           'image': imageUrl,
//           'quantity': quantity,
//           'sellerId': widget.sellerId, // ✅ Pass sellerId
//         },
//       },
//     );
//
//     try {
//       final result = await client.mutate(options);
//
//       if (result.hasException) {
//         final errorMsg = result.exception!.graphqlErrors.isNotEmpty
//             ? result.exception!.graphqlErrors.first.message
//             : "Network error or invalid mutation";
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Error: $errorMsg"),
//             backgroundColor: Colors.red,
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text("✅ Rental submitted successfully!"),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Unexpected Error: $e"),
//           backgroundColor: Colors.red,
//         ),
//       );
//     } finally {
//       setState(() => _isSubmitting = false);
//     }
//   }
//
//   Widget _buildTextField(
//     String label, {
//     FormFieldSetter<String>? onSaved,
//     TextEditingController? controller,
//     TextInputType keyboardType = TextInputType.text,
//     int maxLines = 1,
//     bool readOnly = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextFormField(
//         controller: controller,
//         readOnly: readOnly,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
//         ),
//         validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
//         onSaved: onSaved,
//         keyboardType: keyboardType,
//         maxLines: maxLines,
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Add Drone Rental"),
//         backgroundColor: Colors.purple,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: Container(
//                   height: 160,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: imageFile == null
//                       ? const Center(child: Text("Tap to upload image"))
//                       : ClipRRect(
//                           borderRadius: BorderRadius.circular(12),
//                           child: Image.file(imageFile!, fit: BoxFit.cover),
//                         ),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               _buildTextField("Drone Name", onSaved: (v) => name = v!),
//               _buildTextField("Brand", onSaved: (v) => brand = v!),
//               _buildTextField(
//                 "Location",
//                 controller: locationController,
//                 onSaved: (v) => location = v!,
//               ),
//               _buildTextField(
//                 "Per Hour (₹)",
//                 controller: perHourController,
//                 keyboardType: TextInputType.number,
//                 onSaved: (v) => perHour = double.tryParse(v!),
//               ),
//               _buildTextField(
//                 "Per Day (₹)",
//                 controller: perDayController,
//                 readOnly: true,
//                 onSaved: (v) => perDay = double.tryParse(v!),
//               ),
//               _buildTextField(
//                 "Quantity",
//                 controller: quantityController,
//                 keyboardType: TextInputType.number,
//                 onSaved: (v) => quantity = int.tryParse(v!) ?? 1,
//               ),
//               _buildTextField(
//                 "Description",
//                 onSaved: (v) => description = v!,
//                 maxLines: 3,
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _isSubmitting ? null : _submitForm,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.purple,
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 12,
//                     horizontal: 50,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),
//                 child: _isSubmitting
//                     ? const CircularProgressIndicator(color: Colors.white)
//                     : const Text("Submit", style: TextStyle(fontSize: 16)),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:image_picker/image_picker.dart';

class AddDroneRentalForm extends StatefulWidget {
  final String sellerId; // ✅ Receive sellerId from parent
  const AddDroneRentalForm({required this.sellerId, super.key});

  @override
  _AddDroneRentalFormState createState() => _AddDroneRentalFormState();
}

class _AddDroneRentalFormState extends State<AddDroneRentalForm> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String brand = '';
  String location = '';
  String description = '';
  double? perHour;
  double? perDay;
  int quantity = 1;
  File? imageFile;

  bool _isSubmitting = false;
  final picker = ImagePicker();

  final TextEditingController perHourController = TextEditingController();
  final TextEditingController perDayController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController quantityController = TextEditingController(
    text: "1",
  );

  final String graphqlUrl = "http://192.168.1.110:5001/graphql";

  @override
  void initState() {
    super.initState();
    perHourController.addListener(_updatePerDay);
  }

  @override
  void dispose() {
    perHourController.dispose();
    perDayController.dispose();
    locationController.dispose();
    quantityController.dispose();
    super.dispose();
  }

  void _updatePerDay() {
    if (perHourController.text.isEmpty) {
      perDayController.text = '';
      return;
    }
    final hourValue = double.tryParse(perHourController.text);
    if (hourValue != null) {
      perDayController.text = (hourValue * 24).toStringAsFixed(2);
    } else {
      perDayController.text = '';
    }
  }

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() => imageFile = File(pickedFile.path));
    }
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

    final String imageUrl = imageFile != null
        ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
        : "";

    final mutation = gql("""
      mutation CreateRental(\$input: RentalInput!) {
        createRental(input: \$input) {
          rentalId
          name
          brand
          location
          pricePerHour
          pricePerDay
          description
          image
          quantity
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
          'brand': brand.isNotEmpty ? brand : "Unknown",
          'location': location.isNotEmpty ? location : "Unknown",
          'pricePerHour': perHour ?? 0.0,
          'pricePerDay': perDay ?? (perHour != null ? perHour! * 24 : 0.0),
          'description':
              description.isNotEmpty ? description : "No description",
          'image': imageUrl,
          'quantity': quantity,
          'sellerId': widget.sellerId, // ✅ Pass sellerId
        },
      },
    );

    try {
      final result = await client.mutate(options);

      if (result.hasException) {
        final errorMsg = result.exception!.graphqlErrors.isNotEmpty
            ? result.exception!.graphqlErrors.first.message
            : "Network error or invalid mutation";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: $errorMsg"),
            backgroundColor: Colors.red,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("✅ Rental submitted successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Unexpected Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  Widget _buildTextField(
    String label, {
    FormFieldSetter<String>? onSaved,
    TextEditingController? controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool readOnly = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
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
        title: const Text("Add Drone Rental"),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 160,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: imageFile == null
                      ? const Center(child: Text("Tap to upload image"))
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(imageFile!, fit: BoxFit.cover),
                        ),
                ),
              ),
              const SizedBox(height: 16),
              _buildTextField("Drone Name", onSaved: (v) => name = v!),
              _buildTextField("Brand", onSaved: (v) => brand = v!),
              _buildTextField(
                "Location",
                controller: locationController,
                onSaved: (v) => location = v!,
              ),
              _buildTextField(
                "Per Hour (₹)",
                controller: perHourController,
                keyboardType: TextInputType.number,
                onSaved: (v) => perHour = double.tryParse(v!),
              ),
              _buildTextField(
                "Per Day (₹)",
                controller: perDayController,
                readOnly: true,
                onSaved: (v) => perDay = double.tryParse(v!),
              ),
              _buildTextField(
                "Quantity",
                controller: quantityController,
                keyboardType: TextInputType.number,
                onSaved: (v) => quantity = int.tryParse(v!) ?? 1,
              ),
              _buildTextField(
                "Description",
                onSaved: (v) => description = v!,
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 50,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: _isSubmitting
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Submit", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
