// import 'package:flutter/material.dart';
// import './SellerPage.dart'; // After successful registration
//
// class SellerFormDialog {
//   static void show(BuildContext context) {
//     final _formKey = GlobalKey<FormState>();
//
//     // Controllers
//     final nameController = TextEditingController();
//     final phoneController = TextEditingController();
//     final emailController = TextEditingController();
//     final addressController = TextEditingController();
//     final bankNameController = TextEditingController();
//     final accountNumberController = TextEditingController();
//     final ifscController = TextEditingController();
//     final companyNameController = TextEditingController();
//     final gstController = TextEditingController();
//     final websiteController = TextEditingController();
//
//     int currentStep = 0;
//
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             // ✅ Form Pages (Steps)
//             final List<Widget> pages = [
//               // ------------------ PERSONAL DETAILS ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Personal Details",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                         color: Colors.purple),
//                   ),
//                   const SizedBox(height: 15),
//                   buildStyledTextField(nameController, "Full Name"),
//                   buildStyledTextField(phoneController, "Phone Number",
//                       keyboardType: TextInputType.phone),
//                   buildStyledTextField(emailController, "Email",
//                       keyboardType: TextInputType.emailAddress),
//                   buildStyledTextField(addressController, "Address"),
//                 ],
//               ),
//
//               // ------------------ BANK DETAILS ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Bank Details",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                         color: Colors.purple),
//                   ),
//                   const SizedBox(height: 15),
//                   buildStyledTextField(bankNameController, "Bank Name"),
//                   buildStyledTextField(accountNumberController, "Account Number",
//                       keyboardType: TextInputType.number),
//                   buildStyledTextField(ifscController, "IFSC Code"),
//                 ],
//               ),
//
//               // ------------------ COMPANY DETAILS ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Company Details",
//                     style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                         color: Colors.purple),
//                   ),
//                   const SizedBox(height: 15),
//                   buildStyledTextField(companyNameController, "Company Name"),
//                   buildStyledTextField(gstController, "GST Number"),
//                   buildStyledTextField(websiteController, "Website (Optional)"),
//                 ],
//               ),
//             ];
//
//             return Dialog(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16)),
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(20),
//                 child: Form(
//                   key: _formKey,
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       Center(
//                         child: Text(
//                           "Seller Registration",
//                           style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.purple),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//
//                       // Step Progress Indicator
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: List.generate(
//                           pages.length,
//                               (index) => Container(
//                             margin: const EdgeInsets.symmetric(horizontal: 4),
//                             width: 12,
//                             height: 12,
//                             decoration: BoxDecoration(
//                               color: currentStep == index
//                                   ? Colors.purple
//                                   : Colors.grey.shade300,
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       // Show Current Step
//                       pages[currentStep],
//
//                       const SizedBox(height: 25),
//
//                       // Navigation Buttons
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           if (currentStep > 0)
//                             ElevatedButton(
//                               onPressed: () {
//                                 setState(() {
//                                   currentStep--;
//                                 });
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.grey.shade400,
//                               ),
//                               child: const Text("Previous"),
//                             ),
//                           ElevatedButton(
//                             onPressed: () {
//                               if (_formKey.currentState!.validate()) {
//                                 if (currentStep < pages.length - 1) {
//                                   setState(() {
//                                     currentStep++;
//                                   });
//                                 } else {
//                                   // ✅ All steps complete → Submit
//                                   Navigator.pop(context);
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(
//                                         content: Text(
//                                             "Seller Registered Successfully!")),
//                                   );
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => ProfilePage(),
//                                     ),
//                                   );
//                                 }
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.purple,
//                             ),
//                             child: Text(
//                                 currentStep == pages.length - 1
//                                     ? "Submit"
//                                     : "Next",
//                                 style: const TextStyle(color: Colors.white)),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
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
//           contentPadding:
//           const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//         ),
//         validator: (value) {
//           if (value == null || value.trim().isEmpty) {
//             if (!label.contains("(Optional)")) {
//               return 'Enter $label';
//             }
//           }
//           if (label == 'Phone Number' &&
//               !RegExp(r'^[0-9]{10}$').hasMatch(value!.trim())) {
//             return 'Enter valid 10-digit number';
//           }
//           if (label == 'Email' &&
//               !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
//                   .hasMatch(value!.trim())) {
//             return 'Enter valid email';
//           }
//           if (label == 'GST Number' &&
//               value!.isNotEmpty &&
//               !RegExp(r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$')
//                   .hasMatch(value.trim())) {
//             return 'Enter valid GST number';
//           }
//           return null;
//         },
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import './SellerPage.dart';
//
// class SellerFormDialog {
//   static void show(BuildContext context) {
//     final _formKey = GlobalKey<FormState>();
//
//     // Controllers
//     final nameController = TextEditingController();
//     final phoneController = TextEditingController();
//     final emailController = TextEditingController();
//     final addressController = TextEditingController();
//     final bankNameController1 = TextEditingController();
//     final accountNumberController1 = TextEditingController();
//     final ifscController1 = TextEditingController();
//     final bankNameController2 = TextEditingController();
//     final accountNumberController2 = TextEditingController();
//     final ifscController2 = TextEditingController();
//     final companyNameController = TextEditingController();
//     final gstController = TextEditingController();
//     final panController = TextEditingController();
//     final websiteController = TextEditingController();
//
//     int currentStep = 0;
//     bool showFirstBank = false;
//
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             final List<Widget> pages = [
//               // ------------------ PERSONAL DETAILS ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Personal Details",
//                     style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.deepPurple),
//                   ),
//                   const SizedBox(height: 15),
//                   buildStyledTextField(nameController, "Full Name"),
//                   buildStyledTextField(phoneController, "Phone Number",
//                       keyboardType: TextInputType.phone),
//                   buildStyledTextField(emailController, "Email",
//                       keyboardType: TextInputType.emailAddress),
//                   buildStyledTextField(addressController, "Address"),
//                 ],
//               ),
//
//               // ------------------ BANK DETAILS ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Bank Details",
//                     style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.deepPurple),
//                   ),
//                   const SizedBox(height: 15),
//                   if (showFirstBank) ...[
//                     buildStyledTextField(bankNameController1, "Bank Name 1"),
//                     buildStyledTextField(accountNumberController1,
//                         "Account Number 1",
//                         keyboardType: TextInputType.number),
//                     buildStyledTextField(ifscController1, "IFSC Code 1"),
//                     const SizedBox(height: 10),
//                   ],
//                   buildStyledTextField(bankNameController2, "Bank Name 2"),
//                   buildStyledTextField(accountNumberController2,
//                       "Account Number 2",
//                       keyboardType: TextInputType.number),
//                   buildStyledTextField(ifscController2, "IFSC Code 2"),
//                   const SizedBox(height: 10),
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       setState(() {
//                         showFirstBank = true;
//                       });
//                     },
//                     icon: const Icon(Icons.edit, size: 18),
//                     label: const Text("Add/Edit First Bank"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.deepPurple,
//                       shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8)),
//                     ),
//                   ),
//                 ],
//               ),
//
//               // ------------------ COMPANY DETAILS ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Company Details",
//                     style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.deepPurple),
//                   ),
//                   const SizedBox(height: 15),
//                   buildStyledTextField(companyNameController, "Company Name"),
//                   buildStyledTextField(gstController, "GST Number"),
//                   buildStyledTextField(panController, "PAN Number"),
//                   buildStyledTextField(websiteController, "Website (Optional)"),
//                 ],
//               ),
//
//               // ------------------ SUMMARY ------------------
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Summary",
//                     style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.deepPurple),
//                   ),
//                   const SizedBox(height: 15),
//                   buildSummaryRow("Full Name", nameController, () {
//                     setState(() {
//                       currentStep = 0;
//                     });
//                   }),
//                   buildSummaryRow("Phone", phoneController, () {
//                     setState(() {
//                       currentStep = 0;
//                     });
//                   }),
//                   buildSummaryRow("Email", emailController, () {
//                     setState(() {
//                       currentStep = 0;
//                     });
//                   }),
//                   buildSummaryRow("Address", addressController, () {
//                     setState(() {
//                       currentStep = 0;
//                     });
//                   }),
//                   if (showFirstBank) ...[
//                     buildSummaryRow("Bank Name 1", bankNameController1, () {
//                       setState(() {
//                         currentStep = 1;
//                       });
//                     }),
//                     buildSummaryRow(
//                         "Account Number 1", accountNumberController1, () {
//                       setState(() {
//                         currentStep = 1;
//                       });
//                     }),
//                     buildSummaryRow("IFSC 1", ifscController1, () {
//                       setState(() {
//                         currentStep = 1;
//                       });
//                     }),
//                   ],
//                   buildSummaryRow("Bank Name 2", bankNameController2, () {
//                     setState(() {
//                       currentStep = 1;
//                     });
//                   }),
//                   buildSummaryRow(
//                       "Account Number 2", accountNumberController2, () {
//                     setState(() {
//                       currentStep = 1;
//                     });
//                   }),
//                   buildSummaryRow("IFSC 2", ifscController2, () {
//                     setState(() {
//                       currentStep = 1;
//                     });
//                   }),
//                   buildSummaryRow("Company Name", companyNameController, () {
//                     setState(() {
//                       currentStep = 2;
//                     });
//                   }),
//                   buildSummaryRow("GST", gstController, () {
//                     setState(() {
//                       currentStep = 2;
//                     });
//                   }),
//                   buildSummaryRow("PAN", panController, () {
//                     setState(() {
//                       currentStep = 2;
//                     });
//                   }),
//                   buildSummaryRow("Website", websiteController, () {
//                     setState(() {
//                       currentStep = 2;
//                     });
//                   }),
//                 ],
//               ),
//             ];
//
//             return Dialog(
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16)),
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Center(
//                       child: Text(
//                         "Seller Registration",
//                         style: const TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.deepPurple),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//
//                     // Step Indicator
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: List.generate(
//                         pages.length,
//                             (index) => AnimatedContainer(
//                           duration: const Duration(milliseconds: 300),
//                           margin: const EdgeInsets.symmetric(horizontal: 4),
//                           width: currentStep == index ? 18 : 12,
//                           height: 12,
//                           decoration: BoxDecoration(
//                             color: currentStep == index
//                                 ? Colors.deepPurple
//                                 : Colors.grey.shade300,
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(height: 20),
//                     pages[currentStep],
//                     const SizedBox(height: 25),
//
//                     // Navigation Buttons
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         if (currentStep > 0 && currentStep != pages.length - 1)
//                           ElevatedButton(
//                             onPressed: () {
//                               setState(() {
//                                 currentStep--;
//                               });
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.grey.shade400,
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 20, vertical: 12),
//                             ),
//                             child: const Text("Previous"),
//                           ),
//                         ElevatedButton(
//                           onPressed: () {
//                             if (currentStep < pages.length - 1) {
//                               setState(() {
//                                 currentStep++;
//                               });
//                             } else {
//                               Navigator.pop(context);
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                     content: Text(
//                                         "Seller Registered Successfully!")),
//                               );
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                     builder: (context) => ProfilePage()),
//                               );
//                             }
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.deepPurple,
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 20, vertical: 12),
//                           ),
//                           child: Text(
//                               currentStep == pages.length - 1
//                                   ? "Submit"
//                                   : "Next",
//                               style: const TextStyle(color: Colors.white)),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   // ------------------ Styled Text Field ------------------
//   static Widget buildStyledTextField(TextEditingController controller, String label,
//       {TextInputType? keyboardType}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType,
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.grey.shade100,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide.none,
//           ),
//           contentPadding:
//           const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//       ),
//     );
//   }
//
//   // ------------------ Summary Row ------------------
//   static Widget buildSummaryRow(
//       String label, TextEditingController controller, VoidCallback onEdit) {
//     return Card(
//       elevation: 1,
//       margin: const EdgeInsets.symmetric(vertical: 4),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//       child: ListTile(
//         title: Text("$label: ${controller.text}"),
//         trailing: TextButton(
//           onPressed: onEdit,
//           child: const Text(
//             "Edit",
//             style: TextStyle(color: Colors.deepPurple),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import './SellerPage.dart';

class SellerFormDialog {
  static void show(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    // Controllers
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();
    final bankNameController1 = TextEditingController();
    final accountNumberController1 = TextEditingController();
    final ifscController1 = TextEditingController();
    final bankNameController2 = TextEditingController();
    final accountNumberController2 = TextEditingController();
    final ifscController2 = TextEditingController();
    final companyNameController = TextEditingController();
    final gstController = TextEditingController();
    final panController = TextEditingController();
    final websiteController = TextEditingController();

    int currentStep = 0;
    bool showFirstBank = true; // always show first bank field

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            final List<Widget> pages = [
              // ------------------ PERSONAL DETAILS ------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Personal Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 15),
                  buildStyledTextField(nameController, "Full Name"),
                  buildStyledTextField(phoneController, "Phone Number",
                      keyboardType: TextInputType.phone),
                  buildStyledTextField(emailController, "Email",
                      keyboardType: TextInputType.emailAddress),
                  buildStyledTextField(addressController, "Address"),
                ],
              ),

              // ------------------ BANK DETAILS ------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Bank Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 15),
                  if (showFirstBank) ...[
                    buildStyledTextField(bankNameController1, "Bank Name "),
                    buildStyledAccountField(
                        controller: accountNumberController1,
                        label: "Account Number ",
                        obscure: true // first typing hidden
                    ),
                    buildStyledTextField(ifscController1, "IFSC Code "),
                    const SizedBox(height: 10),
                  ],

                  buildStyledAccountField(
                      controller: accountNumberController2,
                      label: "Account Number ",
                      obscure: false // always visible
                  ),
                  buildStyledTextField(ifscController2, "IFSC Code "),
                ],
              ),

              // ------------------ COMPANY DETAILS ------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Company Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 15),
                  buildStyledTextField(companyNameController, "Company Name"),
                  buildStyledTextField(gstController, "GST Number"),
                  buildStyledTextField(panController, "PAN Number"),

                ],
              ),

              // ------------------ SUMMARY ------------------
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Summary",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                  const SizedBox(height: 15),
                  buildSummaryRow("Full Name", nameController, () {
                    setState(() {
                      currentStep = 0;
                    });
                  }),
                  buildSummaryRow("Phone", phoneController, () {
                    setState(() {
                      currentStep = 0;
                    });
                  }),
                  buildSummaryRow("Email", emailController, () {
                    setState(() {
                      currentStep = 0;
                    });
                  }),
                  buildSummaryRow("Address", addressController, () {
                    setState(() {
                      currentStep = 0;
                    });
                  }),
                  if (showFirstBank) ...[
                    buildSummaryRow("Bank Name ", bankNameController1, () {
                      setState(() {
                        currentStep = 1;
                      });
                    }),
                    buildSummaryRow(
                        "Account Number ", accountNumberController1, () {
                      setState(() {
                        currentStep = 1;
                      });
                    }),
                    buildSummaryRow("IFSC ", ifscController1, () {
                      setState(() {
                        currentStep = 1;
                      });
                    }),
                  ],

                  buildSummaryRow(
                      "Account Number ", accountNumberController2, () {
                    setState(() {
                      currentStep = 1;
                    });
                  }),
                  buildSummaryRow("IFSC ", ifscController2, () {
                    setState(() {
                      currentStep = 1;
                    });
                  }),
                  buildSummaryRow("Company Name", companyNameController, () {
                    setState(() {
                      currentStep = 2;
                    });
                  }),
                  buildSummaryRow("GST", gstController, () {
                    setState(() {
                      currentStep = 2;
                    });
                  }),
                  buildSummaryRow("PAN", panController, () {
                    setState(() {
                      currentStep = 2;
                    });
                  }),

                ],
              ),
            ];

            return Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: Text(
                        "Seller Registration",
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Step Indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        pages.length,
                            (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: currentStep == index ? 18 : 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: currentStep == index
                                ? Colors.deepPurple
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    pages[currentStep],
                    const SizedBox(height: 25),

                    // Navigation Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (currentStep > 0 && currentStep != pages.length - 1)
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                currentStep--;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade400,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                            ),
                            child: const Text("Previous"),
                          ),
                        ElevatedButton(
                          onPressed: () {
                            if (currentStep < pages.length - 1) {
                              setState(() {
                                currentStep++;
                              });
                            } else {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        "Seller Registered Successfully!")),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ProfilePage()),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          child: Text(
                              currentStep == pages.length - 1
                                  ? "Submit"
                                  : "Next",
                              style: const TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ------------------ Styled Text Field ------------------
  static Widget buildStyledTextField(TextEditingController controller, String label,
      {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: false,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  // ------------------ Bank Account Field ------------------
  static Widget buildStyledAccountField({
    required TextEditingController controller,
    required String label,
    required bool obscure,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  // ------------------ Summary Row ------------------
  static Widget buildSummaryRow(
      String label, TextEditingController controller, VoidCallback onEdit) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        title: Text("$label: ${controller.text}"),
        trailing: TextButton(
          onPressed: onEdit,
          child: const Text(
            "Edit",
            style: TextStyle(color: Colors.deepPurple),
          ),
        ),
      ),
    );
  }
}
