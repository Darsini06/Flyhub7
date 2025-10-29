// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:graphql_flutter/graphql_flutter.dart';
// // import 'package:image_picker/image_picker.dart';
// //
// // class AddServiceForm extends StatefulWidget {
// //   final String sellerId; // pass Seller.customId from parent
// //   const AddServiceForm({required this.sellerId, super.key});
// //
// //   @override
// //   _AddServiceFormState createState() => _AddServiceFormState();
// // }
// //
// // class _AddServiceFormState extends State<AddServiceForm> {
// //   final _formKey = GlobalKey<FormState>();
// //   final picker = ImagePicker();
// //
// //   String name = '';
// //   String specificDrone = '';
// //   String experience = '';
// //   String location = '';
// //   String description = '';
// //   double? price;
// //   File? imageFile;
// //
// //   bool _isSubmitting = false;
// //   final String graphqlUrl = "http://192.168.1.110:5001/graphql";
// //
// //   Future<void> _pickImage() async {
// //     final pickedFile = await picker.pickImage(source: ImageSource.gallery);
// //     if (pickedFile != null) setState(() => imageFile = File(pickedFile.path));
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
// //     final String imageUrl = imageFile != null
// //         ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
// //         : "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}";
// //
// //     final mutation = gql("""
// //       mutation CreateService(\$input: ServiceInput!) {
// //         createService(input: \$input) {
// //           serviceId
// //           name
// //           specificDrone
// //           experience
// //           location
// //           description
// //           price
// //           status
// //           sellerId
// //         }
// //       }
// //     """);
// //
// //     final options = MutationOptions(
// //       document: mutation,
// //       variables: {
// //         'input': {
// //           'name': name,
// //           'specificDrone': specificDrone,
// //           'experience': int.tryParse(experience) ?? 0,
// //           'location': location,
// //           'description': description,
// //           'price': price ?? 0.0,
// //           'image': imageUrl,
// //           'sellerId': widget.sellerId,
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
// //             : "Network or mutation error";
// //
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //               content: Text("❌ Error: $errorMsg"),
// //               backgroundColor: Colors.redAccent),
// //         );
// //       } else {
// //         final serviceData = result.data?['createService'];
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           SnackBar(
// //             content: Text(
// //               "✅ Service added!\nID: ${serviceData['serviceId']}\nSeller: ${serviceData['sellerId']}",
// //             ),
// //             backgroundColor: Colors.green,
// //           ),
// //         );
// //         _formKey.currentState!.reset();
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //             content: Text("Unexpected Error: $e"),
// //             backgroundColor: Colors.redAccent),
// //       );
// //     } finally {
// //       setState(() => _isSubmitting = false);
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Add Service", style: TextStyle(color: Colors.white)),
// //         backgroundColor: const Color(0xFF7F1DBA),
// //         centerTitle: true,
// //       ),
// //       body: SingleChildScrollView(
// //         padding: const EdgeInsets.all(18),
// //         child: Form(
// //           key: _formKey,
// //           child: Column(
// //             children: [
// //               GestureDetector(
// //                 onTap: _pickImage,
// //                 child: Container(
// //                   height: 180,
// //                   width: double.infinity,
// //                   decoration: BoxDecoration(
// //                     color: Colors.grey[100],
// //                     borderRadius: BorderRadius.circular(16),
// //                     border: Border.all(color: Colors.grey.shade300, width: 1.5),
// //                   ),
// //                   child: imageFile == null
// //                       ? Column(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: const [
// //                             Icon(Icons.image,
// //                                 size: 60, color: Color(0xFF7F1DBA)),
// //                             SizedBox(height: 10),
// //                             Text("Tap to upload image",
// //                                 style: TextStyle(color: Color(0xFF7F1DBA))),
// //                           ],
// //                         )
// //                       : ClipRRect(
// //                           borderRadius: BorderRadius.circular(16),
// //                           child: Image.file(imageFile!, fit: BoxFit.cover),
// //                         ),
// //                 ),
// //               ),
// //               const SizedBox(height: 20),
// //               _buildTextField("Service Name", onSaved: (v) => name = v!),
// //               _buildTextField("Specific Drone",
// //                   onSaved: (v) => specificDrone = v!),
// //               _buildTextField("Experience (years)",
// //                   keyboardType: TextInputType.number,
// //                   onSaved: (v) => experience = v!),
// //               _buildTextField("Location", onSaved: (v) => location = v!),
// //               _buildTextField("Description",
// //                   onSaved: (v) => description = v!, maxLines: 3),
// //               _buildTextField("Price (₹)",
// //                   keyboardType: TextInputType.number,
// //                   onSaved: (v) => price = double.tryParse(v!)),
// //               const SizedBox(height: 30),
// //               SizedBox(
// //                 width: double.infinity,
// //                 child: ElevatedButton(
// //                   onPressed: _isSubmitting ? null : _submitForm,
// //                   style: ElevatedButton.styleFrom(
// //                     padding: const EdgeInsets.symmetric(vertical: 14),
// //                     backgroundColor: const Color(0xFF7F1DBA),
// //                     shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(12)),
// //                   ),
// //                   child: _isSubmitting
// //                       ? const CircularProgressIndicator(color: Colors.white)
// //                       : const Text("Submit",
// //                           style: TextStyle(fontSize: 18, color: Colors.white)),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildTextField(String label,
// //       {required FormFieldSetter<String> onSaved,
// //       TextInputType keyboardType = TextInputType.text,
// //       int maxLines = 1}) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 10),
// //       child: TextFormField(
// //         decoration: InputDecoration(
// //           labelText: label,
// //           filled: true,
// //           fillColor: Colors.grey[100],
// //           focusedBorder: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(12),
// //             borderSide: const BorderSide(color: Color(0xFF7F1DBA), width: 2),
// //           ),
// //           enabledBorder: OutlineInputBorder(
// //             borderRadius: BorderRadius.circular(12),
// //             borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
// //           ),
// //         ),
// //         validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
// //         onSaved: onSaved,
// //         keyboardType: keyboardType,
// //         maxLines: maxLines,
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
// class AddServiceForm extends StatefulWidget {
//   final String sellerId; // <-- SellerID taken from parent
//   const AddServiceForm({required this.sellerId, super.key});
//
//   @override
//   _AddServiceFormState createState() => _AddServiceFormState();
// }
//
// class _AddServiceFormState extends State<AddServiceForm> {
//   final _formKey = GlobalKey<FormState>();
//   final picker = ImagePicker();
//
//   String name = '';
//   String specificDrone = '';
//   String experience = '';
//   String location = '';
//   String description = '';
//   double? price;
//   File? imageFile;
//
//   bool _isSubmitting = false;
//
//   // ✅ BACKEND URL
//   final String graphqlUrl =
//       "http://192.168.1.110:5001/graphql"; // change if needed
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
//     final String imageUrl = imageFile != null
//         ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
//         : "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}";
//
//     // ✅ GraphQL Mutation
//     final mutation = gql("""
//       mutation CreateService(\$input: ServiceInput!) {
//         createService(input: \$input) {
//           serviceId
//           name
//           specificDrone
//           experience
//           location
//           description
//           price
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
//           'name': name,
//           'specificDrone': specificDrone,
//           'experience': int.tryParse(experience) ?? 0,
//           'location': location,
//           'description': description,
//           'price': price ?? 0.0,
//           'image': imageUrl,
//           'sellerId': widget.sellerId, // ✅ coming from parent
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
//             : "Network or mutation error";
//
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content: Text("❌ Error: $errorMsg"),
//               backgroundColor: Colors.redAccent),
//         );
//       } else {
//         final serviceData = result.data?['createService'];
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               "✅ Service added!\nID: ${serviceData['serviceId']}\nSeller: ${serviceData['sellerId']}",
//             ),
//             backgroundColor: Colors.green,
//           ),
//         );
//         _formKey.currentState!.reset();
//         setState(() => imageFile = null);
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//             content: Text("Unexpected Error: $e"),
//             backgroundColor: Colors.redAccent),
//       );
//     } finally {
//       setState(() => _isSubmitting = false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Add Service", style: TextStyle(color: Colors.white)),
//         backgroundColor: const Color(0xFF7F1DBA),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(18),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: Container(
//                   height: 180,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.grey[100],
//                     borderRadius: BorderRadius.circular(16),
//                     border: Border.all(color: Colors.grey.shade300, width: 1.5),
//                   ),
//                   child: imageFile == null
//                       ? Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: const [
//                             Icon(Icons.image,
//                                 size: 60, color: Color(0xFF7F1DBA)),
//                             SizedBox(height: 10),
//                             Text("Tap to upload image",
//                                 style: TextStyle(color: Color(0xFF7F1DBA))),
//                           ],
//                         )
//                       : ClipRRect(
//                           borderRadius: BorderRadius.circular(16),
//                           child: Image.file(imageFile!, fit: BoxFit.cover),
//                         ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               _buildTextField("Service Name", onSaved: (v) => name = v!),
//               _buildTextField("Specific Drone",
//                   onSaved: (v) => specificDrone = v!),
//               _buildTextField("Experience (years)",
//                   keyboardType: TextInputType.number,
//                   onSaved: (v) => experience = v!),
//               _buildTextField("Location", onSaved: (v) => location = v!),
//               _buildTextField("Description",
//                   onSaved: (v) => description = v!, maxLines: 3),
//               _buildTextField("Price (₹)",
//                   keyboardType: TextInputType.number,
//                   onSaved: (v) => price = double.tryParse(v!)),
//               const SizedBox(height: 30),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: _isSubmitting ? null : _submitForm,
//                   style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     backgroundColor: const Color(0xFF7F1DBA),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: _isSubmitting
//                       ? const CircularProgressIndicator(color: Colors.white)
//                       : const Text("Submit",
//                           style: TextStyle(fontSize: 18, color: Colors.white)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField(
//     String label, {
//     required FormFieldSetter<String> onSaved,
//     TextInputType keyboardType = TextInputType.text,
//     int maxLines = 1,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       child: TextFormField(
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.grey[100],
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: const BorderSide(color: Color(0xFF7F1DBA), width: 2),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
//           ),
//         ),
//         validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
//         onSaved: onSaved,
//         keyboardType: keyboardType,
//         maxLines: maxLines,
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:image_picker/image_picker.dart';

class AddServiceForm extends StatefulWidget {
  final String sellerId; // Coming from parent
  const AddServiceForm({required this.sellerId, super.key});

  @override
  _AddServiceFormState createState() => _AddServiceFormState();
}

class _AddServiceFormState extends State<AddServiceForm> {
  final _formKey = GlobalKey<FormState>();
  final picker = ImagePicker();

  String name = '';
  String specificDrone = '';
  String experience = '';
  String location = '';
  String description = '';
  double? price;
  File? imageFile;

  bool _isSubmitting = false;

  // ✅ BACKEND GRAPHQL URL
  final String graphqlUrl = "http://192.168.1.110:5001/graphql";

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) setState(() => imageFile = File(pickedFile.path));
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _isSubmitting = true);

    final client = GraphQLClient(
      link: HttpLink(graphqlUrl),
      cache: GraphQLCache(store: InMemoryStore()),
    );

    // Temporary image link (until you add upload API)
    final String imageLink = imageFile != null
        ? "https://via.placeholder.com/300x200.png?text=${Uri.encodeComponent(name)}"
        : "";

    // ✅ This matches your GraphQL schema exactly
    final mutation = gql("""
      mutation CreateService(\$input: ServiceInput!) {
        createService(input: \$input) {
          serviceId
          name
          specificDrone
          experience
          location
          description
          price
          image
          status
          sellerId
        }
      }
    """);

    final options = MutationOptions(
      document: mutation,
      variables: {
        "input": {
          "name": name,
          "specificDrone": specificDrone,
          "experience": int.tryParse(experience) ?? 0,
          "location": location,
          "description": description,
          "price": price ?? 0.0,
          "image": imageLink,
          "sellerId": widget.sellerId, // ✅ Passed exactly as schema expects
        }
      },
    );

    try {
      final result = await client.mutate(options);

      if (result.hasException) {
        final errorMsg = result.exception?.graphqlErrors.isNotEmpty == true
            ? result.exception!.graphqlErrors.first.message
            : "Network or mutation error";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("❌ Error: $errorMsg"),
              backgroundColor: Colors.redAccent),
        );
      } else {
        final data = result.data?['createService'];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("✅ Service Added!\nID: ${data['serviceId']}"),
            backgroundColor: Colors.green,
          ),
        );
        _formKey.currentState?.reset();
        setState(() => imageFile = null);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text("Unexpected Error: $e"),
            backgroundColor: Colors.redAccent),
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Service", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF7F1DBA),
        centerTitle: true,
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
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  ),
                  child: imageFile == null
                      ? const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.image,
                                size: 60, color: Color(0xFF7F1DBA)),
                            SizedBox(height: 10),
                            Text("Tap to upload image",
                                style: TextStyle(color: Color(0xFF7F1DBA))),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(imageFile!, fit: BoxFit.cover),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              _buildField("Service Name", onSaved: (v) => name = v!),
              _buildField("Specific Drone", onSaved: (v) => specificDrone = v!),
              _buildField("Experience (years)",
                  keyboardType: TextInputType.number,
                  onSaved: (v) => experience = v!),
              _buildField("Location", onSaved: (v) => location = v!),
              _buildField("Description",
                  maxLines: 3, onSaved: (v) => description = v!),
              _buildField("Price (₹)",
                  keyboardType: TextInputType.number,
                  onSaved: (v) => price = double.tryParse(v!)),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: const Color(0xFF7F1DBA),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isSubmitting
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Submit",
                          style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(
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
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF7F1DBA), width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300, width: 1.5),
          ),
        ),
        validator: (v) => v == null || v.isEmpty ? 'Please enter $label' : null,
        onSaved: onSaved,
        keyboardType: keyboardType,
        maxLines: maxLines,
      ),
    );
  }
}
