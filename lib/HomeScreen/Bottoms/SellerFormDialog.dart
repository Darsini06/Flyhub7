// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import './SellerPage.dart';
//
// class SellerFormDialog {
//   static final String backendUrl = "http://192.168.1.110:5001/graphql";
//
//   static void show(BuildContext context) async {
//     await initHiveForFlutter();
//     final _formKey = GlobalKey<FormState>();
//
//     // Controllers
//     final loginEmailController = TextEditingController();
//     final loginPasswordController = TextEditingController();
//     final nameController = TextEditingController();
//     final phoneController = TextEditingController();
//     final emailController = TextEditingController();
//     final addressController = TextEditingController();
//     final bankNameController = TextEditingController();
//     final accountNumberController = TextEditingController();
//     final ifscController = TextEditingController();
//     final companyNameController = TextEditingController();
//     final gstController = TextEditingController();
//     final panController = TextEditingController();
//     final shippingAddressController = TextEditingController();
//
//     bool isLogin = true;
//     int currentStep = 0;
//
//     final HttpLink httpLink = HttpLink(backendUrl);
//     final GraphQLClient client = GraphQLClient(
//       link: httpLink,
//       cache: GraphQLCache(store: HiveStore()),
//     );
//
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             // LOGIN PAGE
//             Widget loginPage = Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Seller Login",
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.deepPurple,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 buildStyledTextField(
//                   loginEmailController,
//                   "Email",
//                   keyboardType: TextInputType.emailAddress,
//                 ),
//                 buildStyledPasswordField(loginPasswordController, "Password"),
//                 const SizedBox(height: 20),
//                 Center(
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.deepPurple,
//                     ),
//                     onPressed: () async {
//                       try {
//                         const String query = '''
//                         query {
//                           getSellers {
//                             customId
//                             email
//                             status
//                           }
//                         }
//                         ''';
//
//                         final result = await client
//                             .query(
//                               QueryOptions(
//                                 document: gql(query),
//                                 fetchPolicy: FetchPolicy.networkOnly,
//                               ),
//                             )
//                             .timeout(const Duration(seconds: 10));
//
//                         if (result.hasException) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text("❌ ${result.exception.toString()}"),
//                             ),
//                           );
//                           return;
//                         }
//
//                         final sellers = result.data?['getSellers'] ?? [];
//                         final seller = sellers.firstWhere(
//                           (s) =>
//                               s['email'] ==
//                               loginEmailController.text.trim().toLowerCase(),
//                           orElse: () => null,
//                         );
//
//                         if (seller != null) {
//                           if (seller['status'] == 'pending') {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text(
//                                   "⚠️ Your registration is pending admin approval.",
//                                 ),
//                               ),
//                             );
//                             return;
//                           } else if (seller['status'] == 'rejected') {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text(
//                                   "❌ Your registration was rejected.",
//                                 ),
//                               ),
//                             );
//                             return;
//                           }
//                           Navigator.pop(context);
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) =>
//                                   SellerPage(customId: "FLYHUBS020"),
//                             ),
//                           );
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text("⚠️ Seller not found."),
//                             ),
//                           );
//                         }
//                       } catch (e) {
//                         ScaffoldMessenger.of(
//                           context,
//                         ).showSnackBar(SnackBar(content: Text("❌ $e")));
//                       }
//                     },
//                     child: const Text(
//                       "Login",
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ),
//                 TextButton(
//                   onPressed: () => setState(() => isLogin = false),
//                   child: const Text(
//                     "New Seller? Register Here",
//                     style: TextStyle(color: Colors.deepPurple),
//                   ),
//                 ),
//               ],
//             );
//
//             // REGISTRATION STEPS
//             final List<Widget> registerSteps = [
//               // Step 1: Personal
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Personal Details",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.deepPurple,
//                     ),
//                   ),
//                   buildStyledTextField(nameController, "Full Name"),
//                   buildStyledTextField(
//                     phoneController,
//                     "Phone Number",
//                     keyboardType: TextInputType.phone,
//                   ),
//                   buildStyledTextField(
//                     emailController,
//                     "Email",
//                     keyboardType: TextInputType.emailAddress,
//                   ),
//                   buildStyledTextField(addressController, "Address"),
//                 ],
//               ),
//               // Step 2: Bank
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Bank Details",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.deepPurple,
//                     ),
//                   ),
//                   buildStyledTextField(bankNameController, "Bank Name"),
//                   buildStyledTextField(
//                     accountNumberController,
//                     "Account Number",
//                   ),
//                   buildStyledTextField(ifscController, "IFSC Code"),
//                 ],
//               ),
//               // Step 3: Company
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Company Details",
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.deepPurple,
//                     ),
//                   ),
//                   buildStyledTextField(companyNameController, "Company Name"),
//                   buildStyledTextField(gstController, "GST Number (Optional)"),
//                   buildStyledTextField(panController, "PAN Number"),
//                   buildStyledTextField(
//                     shippingAddressController,
//                     "Shipping Address",
//                   ),
//                 ],
//               ),
//             ];
//
//             return Dialog(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Flexible(
//                           child: Text(
//                             isLogin
//                                 ? "Welcome Back!"
//                                 : "New Seller Registration",
//                             style: const TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.deepPurple,
//                             ),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         IconButton(
//                           icon: const Icon(Icons.close, color: Colors.grey),
//                           onPressed: () => Navigator.pop(context),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     isLogin
//                         ? loginPage
//                         : Column(
//                             children: [
//                               registerSteps[currentStep],
//                               const SizedBox(height: 20),
//                               Row(
//                                 children: [
//                                   if (currentStep > 0)
//                                     Expanded(
//                                       child: ElevatedButton(
//                                         onPressed: () =>
//                                             setState(() => currentStep--),
//                                         style: ElevatedButton.styleFrom(
//                                           backgroundColor: Colors.grey.shade400,
//                                         ),
//                                         child: const Text("Back"),
//                                       ),
//                                     ),
//                                   if (currentStep > 0)
//                                     const SizedBox(width: 10),
//                                   Expanded(
//                                     child: ElevatedButton(
//                                       onPressed: () async {
//                                         if (currentStep <
//                                             registerSteps.length - 1) {
//                                           setState(() => currentStep++);
//                                         } else {
//                                           // Final Submit Mutation
//                                           final input = {
//                                             "name": nameController.text.trim(),
//                                             "companyName": companyNameController
//                                                 .text
//                                                 .trim(),
//                                             "PANnumber": panController.text
//                                                 .trim(),
//                                             "gstNumber":
//                                                 gstController.text
//                                                     .trim()
//                                                     .isEmpty
//                                                 ? null
//                                                 : gstController.text.trim(),
//                                             "address": addressController.text
//                                                 .trim(),
//                                             "bankIFCnumber":
//                                                 ifscController.text
//                                                     .trim()
//                                                     .isEmpty
//                                                 ? null
//                                                 : ifscController.text.trim(),
//                                             "bankAccountNumber":
//                                                 accountNumberController.text
//                                                     .trim()
//                                                     .isEmpty
//                                                 ? null
//                                                 : accountNumberController.text
//                                                       .trim(),
//                                             "authorized": "Yes",
//                                             "email": emailController.text
//                                                 .trim(),
//                                             "phoneNumber": phoneController.text
//                                                 .trim(),
//                                             "shippingAddresses":
//                                                 shippingAddressController.text
//                                                     .trim()
//                                                     .isEmpty
//                                                 ? []
//                                                 : [
//                                                     shippingAddressController
//                                                         .text
//                                                         .trim(),
//                                                   ],
//                                             "pickupAddresses": [],
//                                             "companyPan": panController.text
//                                                 .trim(),
//                                             "bankName": bankNameController.text
//                                                 .trim(),
//                                           };
//
//                                           const String mutation = '''
//                                           mutation CreateSeller(\$input: SellerInput!) {
//                                             createSeller(input: \$input) {
//                                               customId
//                                               name
//                                               email
//                                               phoneNumber
//                                               status
//                                             }
//                                           }
//                                           ''';
//
//                                           try {
//                                             final result = await client
//                                                 .mutate(
//                                                   MutationOptions(
//                                                     document: gql(mutation),
//                                                     variables: {"input": input},
//                                                     fetchPolicy:
//                                                         FetchPolicy.noCache,
//                                                   ),
//                                                 )
//                                                 .timeout(
//                                                   const Duration(seconds: 10),
//                                                 );
//
//                                             if (result.hasException) {
//                                               ScaffoldMessenger.of(
//                                                 context,
//                                               ).showSnackBar(
//                                                 SnackBar(
//                                                   content: Text(
//                                                     "❌ ${result.exception.toString()}",
//                                                   ),
//                                                 ),
//                                               );
//                                               return;
//                                             }
//
//                                             final created =
//                                                 result.data?['createSeller'];
//
//                                             ScaffoldMessenger.of(
//                                               context,
//                                             ).showSnackBar(
//                                               SnackBar(
//                                                 content: Text(
//                                                   "✅ Registered successfully! Your Seller ID: ${created['customId']} (Pending Admin Approval)",
//                                                 ),
//                                               ),
//                                             );
//
//                                             setState(() {
//                                               isLogin = true;
//                                               currentStep = 0;
//                                             });
//                                           } catch (e) {
//                                             ScaffoldMessenger.of(
//                                               context,
//                                             ).showSnackBar(
//                                               SnackBar(content: Text("❌ $e")),
//                                             );
//                                           }
//                                         }
//                                       },
//                                       child: Text(
//                                         currentStep == registerSteps.length - 1
//                                             ? "Submit"
//                                             : "Next",
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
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
//   // ---------------- Helper Widgets ----------------
//   static Widget buildStyledTextField(
//     TextEditingController controller,
//     String label, {
//     TextInputType? keyboardType,
//   }) => Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8),
//     child: TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       decoration: InputDecoration(
//         labelText: label,
//         filled: true,
//         fillColor: Colors.grey.shade100,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     ),
//   );
//
//   static Widget buildStyledPasswordField(
//     TextEditingController controller,
//     String label,
//   ) => Padding(
//     padding: const EdgeInsets.symmetric(vertical: 8),
//     child: TextFormField(
//       controller: controller,
//       obscureText: true,
//       decoration: InputDecoration(
//         labelText: label,
//         filled: true,
//         fillColor: Colors.grey.shade100,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     ),
//   );
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import './SellerPage.dart';

class SellerFormDialog {
  static final String backendUrl = "http://192.168.1.110:5001/graphql";

  static void show(BuildContext context) async {
    await initHiveForFlutter();
    final _formKey = GlobalKey<FormState>();

    // Controllers
    final loginEmailController = TextEditingController();
    final loginPasswordController = TextEditingController();
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();
    final bankNameController = TextEditingController();
    final accountNumberController = TextEditingController();
    final ifscController = TextEditingController();
    final companyNameController = TextEditingController();
    final gstController = TextEditingController();
    final panController = TextEditingController();
    final shippingAddressController = TextEditingController();

    bool isLogin = true;
    int currentStep = 0;

    final HttpLink httpLink = HttpLink(backendUrl);
    final GraphQLClient client = GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(store: HiveStore()),
    );

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            // ---------------- LOGIN PAGE ----------------
            Widget loginPage = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Seller Login",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 20),
                buildStyledTextField(
                  loginEmailController,
                  "Email",
                  keyboardType: TextInputType.emailAddress,
                ),
                buildStyledPasswordField(loginPasswordController, "Password"),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                    ),
                    onPressed: () async {
                      try {
                        const String query = '''
                        query {
                          getSellers {
                            customId
                            email
                            status
                          }
                        }
                        ''';

                        final result = await client
                            .query(
                              QueryOptions(
                                document: gql(query),
                                fetchPolicy: FetchPolicy.networkOnly,
                              ),
                            )
                            .timeout(const Duration(seconds: 10));

                        if (result.hasException) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("❌ ${result.exception.toString()}"),
                            ),
                          );
                          return;
                        }

                        final sellers = result.data?['getSellers'] ?? [];
                        final seller = sellers.firstWhere(
                          (s) =>
                              s['email'] ==
                              loginEmailController.text.trim().toLowerCase(),
                          orElse: () => null,
                        );

                        if (seller != null) {
                          if (seller['status'] == 'pending') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "⚠️ Your registration is pending admin approval.",
                                ),
                              ),
                            );
                            return;
                          } else if (seller['status'] == 'rejected') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "❌ Your registration was rejected.",
                                ),
                              ),
                            );
                            return;
                          }

                          // ✅ Navigate using the seller’s actual customId
                          Navigator.pop(context);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  SellerPage(customId: seller['customId']),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("⚠️ Seller not found."),
                            ),
                          );
                        }
                      } catch (e) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text("❌ $e")));
                      }
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => isLogin = false),
                  child: const Text(
                    "New Seller? Register Here",
                    style: TextStyle(color: Colors.deepPurple),
                  ),
                ),
              ],
            );

            // ---------------- REGISTRATION STEPS ----------------
            final List<Widget> registerSteps = [
              // Step 1: Personal
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Personal Details",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  buildStyledTextField(nameController, "Full Name"),
                  buildStyledTextField(
                    phoneController,
                    "Phone Number",
                    keyboardType: TextInputType.phone,
                  ),
                  buildStyledTextField(
                    emailController,
                    "Email",
                    keyboardType: TextInputType.emailAddress,
                  ),
                  buildStyledTextField(addressController, "Address"),
                ],
              ),
              // Step 2: Bank
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Bank Details",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  buildStyledTextField(bankNameController, "Bank Name"),
                  buildStyledTextField(
                    accountNumberController,
                    "Account Number",
                  ),
                  buildStyledTextField(ifscController, "IFSC Code"),
                ],
              ),
              // Step 3: Company
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Company Details",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  buildStyledTextField(companyNameController, "Company Name"),
                  buildStyledTextField(gstController, "GST Number (Optional)"),
                  buildStyledTextField(panController, "PAN Number"),
                  buildStyledTextField(
                    shippingAddressController,
                    "Shipping Address",
                  ),
                ],
              ),
            ];

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            isLogin
                                ? "Welcome Back!"
                                : "New Seller Registration",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    isLogin
                        ? loginPage
                        : Column(
                            children: [
                              registerSteps[currentStep],
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  if (currentStep > 0)
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () =>
                                            setState(() => currentStep--),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.grey.shade400,
                                        ),
                                        child: const Text("Back"),
                                      ),
                                    ),
                                  if (currentStep > 0)
                                    const SizedBox(width: 10),
                                  Expanded(
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        if (currentStep <
                                            registerSteps.length - 1) {
                                          setState(() => currentStep++);
                                        } else {
                                          // ✅ Final Submit Mutation
                                          final input = {
                                            "name": nameController.text.trim(),
                                            "companyName": companyNameController
                                                .text
                                                .trim(),
                                            "PANnumber": panController.text
                                                .trim(),
                                            "gstNumber":
                                                gstController.text
                                                    .trim()
                                                    .isEmpty
                                                ? null
                                                : gstController.text.trim(),
                                            "address": addressController.text
                                                .trim(),
                                            "bankIFCnumber":
                                                ifscController.text
                                                    .trim()
                                                    .isEmpty
                                                ? null
                                                : ifscController.text.trim(),
                                            "bankAccountNumber":
                                                accountNumberController.text
                                                    .trim()
                                                    .isEmpty
                                                ? null
                                                : accountNumberController.text
                                                      .trim(),
                                            "authorized": "Yes",
                                            "email": emailController.text
                                                .trim(),
                                            "phoneNumber": phoneController.text
                                                .trim(),
                                            "shippingAddresses":
                                                shippingAddressController.text
                                                    .trim()
                                                    .isEmpty
                                                ? []
                                                : [
                                                    shippingAddressController
                                                        .text
                                                        .trim(),
                                                  ],
                                            "pickupAddresses": [],
                                            "companyPan": panController.text
                                                .trim(),
                                            "bankName": bankNameController.text
                                                .trim(),
                                          };

                                          const String mutation = '''
                                          mutation CreateSeller(\$input: SellerInput!) {
                                            createSeller(input: \$input) {
                                              customId
                                              name
                                              email
                                              phoneNumber
                                              status
                                            }
                                          }
                                          ''';

                                          try {
                                            final result = await client
                                                .mutate(
                                                  MutationOptions(
                                                    document: gql(mutation),
                                                    variables: {"input": input},
                                                    fetchPolicy:
                                                        FetchPolicy.noCache,
                                                  ),
                                                )
                                                .timeout(
                                                  const Duration(seconds: 10),
                                                );

                                            if (result.hasException) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    "❌ ${result.exception.toString()}",
                                                  ),
                                                ),
                                              );
                                              return;
                                            }

                                            final created =
                                                result.data?['createSeller'];

                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "✅ Registered successfully! Your Seller ID: ${created['customId']} (Pending Admin Approval)",
                                                ),
                                              ),
                                            );

                                            setState(() {
                                              isLogin = true;
                                              currentStep = 0;
                                            });
                                          } catch (e) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(content: Text("❌ $e")),
                                            );
                                          }
                                        }
                                      },
                                      child: Text(
                                        currentStep == registerSteps.length - 1
                                            ? "Submit"
                                            : "Next",
                                      ),
                                    ),
                                  ),
                                ],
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

  // ---------------- Helper Widgets ----------------
  static Widget buildStyledTextField(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );

  static Widget buildStyledPasswordField(
    TextEditingController controller,
    String label,
  ) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: TextFormField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}
