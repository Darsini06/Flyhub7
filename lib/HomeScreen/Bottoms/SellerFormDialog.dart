// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import './SellerPage.dart'; // Your Profile page
//
// class SellerFormDialog {
//   static void show(BuildContext context) {
//     final _formKey = GlobalKey<FormState>();
//     final companyController = TextEditingController();
//     final phoneController = TextEditingController();
//     final emailController = TextEditingController();
//     final addressController = TextEditingController();
//     final panController = TextEditingController();
//
//     PlatformFile? panPdf, gstPdf, bankPdf, idProof;
//
//     showDialog(
//       context: context,
//       builder: (context) {
//         return Dialog(
//           shape:
//           RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(20),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(
//                     child: Text(
//                       'Seller Registration',
//                       style: TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.purple),
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//
//                   // --------- Personal Info ---------
//                   const Text('Personal Information',
//                       style:
//                       TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                   const SizedBox(height: 10),
//                   buildStyledTextField(companyController, 'Company/Seller Name'),
//                   buildStyledTextField(phoneController, 'Phone Number',
//                       keyboardType: TextInputType.phone),
//                   buildStyledTextField(emailController, 'Email',
//                       keyboardType: TextInputType.emailAddress),
//                   buildStyledTextField(addressController, 'Address'),
//                   buildStyledTextField(panController, 'PAN Card Number'),
//
//                   const SizedBox(height: 20),
//
//                   // --------- Document Uploads ---------
//                   const Text('Upload Documents',
//                       style:
//                       TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                   const SizedBox(height: 10),
//                   buildFilePicker("PAN Card PDF", (file) => panPdf = file),
//                   buildFilePicker("GST PDF", (file) => gstPdf = file),
//                   buildFilePicker("Bank Passbook PDF", (file) => bankPdf = file),
//                   buildFilePicker("Authorized ID (Aadhaar/Voter ID)",
//                           (file) => idProof = file),
//
//                   const SizedBox(height: 20),
//
//                   // --------- Submit Button ---------
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         if (_formKey.currentState!.validate()) {
//                           if (panPdf == null ||
//                               gstPdf == null ||
//                               bankPdf == null ||
//                               idProof == null) {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                     content:
//                                     Text('Please upload all documents')));
//                             return;
//                           }
//                           Navigator.pop(context);
//                           ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                   content: Text(
//                                       'Seller Registered Successfully!')));
//                           Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (context) => ProfilePage()));
//                         }
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.purple,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12)),
//                       ),
//                       child: const Text('Submit',
//                           style: TextStyle(
//                               fontSize: 16, fontWeight: FontWeight.bold)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   // ------------------ Styled Text Field ------------------
//   static Widget buildStyledTextField(TextEditingController controller, String label,
//       {TextInputType? keyboardType}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
//           contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//         ),
//         validator: (value) {
//           if (value == null || value.trim().isEmpty) return 'Enter $label';
//           if (label == 'Phone Number' &&
//               !RegExp(r'^[0-9]{10}$').hasMatch(value.trim()))
//             return 'Enter valid 10-digit number';
//           if (label == 'Email' &&
//               !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
//                   .hasMatch(value.trim())) return 'Enter valid email';
//           if (label == 'PAN Card Number' &&
//               !RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(value.trim()))
//             return 'Enter valid PAN number';
//           return null;
//         },
//       ),
//     );
//   }
//
//   // ------------------ File Picker ------------------
//   static Widget buildFilePicker(String label, Function(PlatformFile) onFileSelected) {
//     PlatformFile? selectedFile;
//
//     return StatefulBuilder(
//       builder: (context, setState) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(label,
//                 style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
//             const SizedBox(height: 6),
//             InkWell(
//               onTap: () async {
//                 FilePickerResult? result = await FilePicker.platform.pickFiles(
//                     type: FileType.custom, allowedExtensions: ['pdf']);
//                 if (result != null && result.files.isNotEmpty) {
//                   setState(() {
//                     selectedFile = result.files.first;
//                   });
//                   onFileSelected(result.files.first);
//                 }
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                       color: selectedFile != null ? Colors.green : Colors.grey,
//                       width: 1.5),
//                   borderRadius: BorderRadius.circular(8),
//                   color: Colors.grey[100],
//                 ),
//                 child: Row(
//                   children: [
//                     Icon(
//                       selectedFile != null ? Icons.check_circle : Icons.upload_file,
//                       color: selectedFile != null ? Colors.green : Colors.purple,
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Text(
//                         selectedFile != null ? selectedFile!.name : 'Click to upload PDF',
//                         style: TextStyle(
//                             color: selectedFile != null ? Colors.black : Colors.grey[600]),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//           ],
//         );
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import './SellerPage.dart'; // Your Profile page

class SellerFormDialog {
  static void show(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    final companyController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();
    final panController = TextEditingController();

    PlatformFile? panPdf, gstPdf, bankPdf, idProof;

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      'Seller Registration',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.purple),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // --------- Personal Info ---------
                  const Text('Personal Information',
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  buildStyledTextField(companyController, 'Company/Seller Name'),
                  buildStyledTextField(phoneController, 'Phone Number',
                      keyboardType: TextInputType.phone),
                  buildStyledTextField(emailController, 'Email',
                      keyboardType: TextInputType.emailAddress),
                  buildStyledTextField(addressController, 'Address'),
                  buildStyledTextField(panController, 'PAN Card Number'),

                  const SizedBox(height: 20),

                  // --------- Document Uploads ---------
                  const Text('Upload Documents',
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  buildFilePicker("PAN Card PDF", (file) => panPdf = file),
                  buildFilePicker("GST PDF", (file) => gstPdf = file),
                  buildFilePicker("Bank Passbook PDF", (file) => bankPdf = file),
                  buildFilePicker("Authorized ID (Aadhaar/Voter ID)",
                          (file) => idProof = file),

                  const SizedBox(height: 20),

                  // --------- Submit Button ---------
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Seller Registered Successfully!')),
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ProfilePage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Submit',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ------------------ Styled Text Field ------------------
  static Widget buildStyledTextField(TextEditingController controller, String label,
      {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
      ),
    );
  }

  // ------------------ File Picker ------------------
  static Widget buildFilePicker(String label, Function(PlatformFile) onFileSelected) {
    PlatformFile? selectedFile;

    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 6),
            InkWell(
              onTap: () async {
                FilePickerResult? result = await FilePicker.platform.pickFiles(
                    type: FileType.custom, allowedExtensions: ['pdf']);
                if (result != null && result.files.isNotEmpty) {
                  setState(() {
                    selectedFile = result.files.first;
                  });
                  onFileSelected(result.files.first);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: selectedFile != null ? Colors.green : Colors.grey,
                      width: 1.5),
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey[100],
                ),
                child: Row(
                  children: [
                    Icon(
                      selectedFile != null ? Icons.check_circle : Icons.upload_file,
                      color: selectedFile != null ? Colors.green : Colors.purple,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        selectedFile != null ? selectedFile!.name : 'Click to upload PDF',
                        style: TextStyle(
                            color: selectedFile != null ? Colors.black : Colors.grey[600]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }
}
