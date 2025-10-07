// // import 'package:flutter/material.dart';
// //
// // class LoginPage extends StatelessWidget {
// //   final String logoPath; // Pass your image path here
// //
// //   const LoginPage({super.key, required this.logoPath});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.purple[50], // soft purple background
// //       body: Center(
// //         child: SingleChildScrollView(
// //           child: Padding(
// //             padding: const EdgeInsets.all(24.0),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 // Logo
// //                 Image.asset(
// //                   logoPath,
// //                   height: 120,
// //                   width: 120,
// //                   fit: BoxFit.contain,
// //                 ),
// //                 const SizedBox(height: 40),
// //
// //                 // Login Form
// //                 Container(
// //                   padding: const EdgeInsets.all(20),
// //                   decoration: BoxDecoration(
// //                     color: Colors.purple[100],
// //                     borderRadius: BorderRadius.circular(16),
// //                     boxShadow: [
// //                       BoxShadow(
// //                         color: Colors.purple.withOpacity(0.3),
// //                         blurRadius: 10,
// //                         offset: const Offset(0, 5),
// //                       ),
// //                     ],
// //                   ),
// //                   child: Column(
// //                     children: [
// //                       TextField(
// //                         decoration: InputDecoration(
// //                           filled: true,
// //                           fillColor: Colors.white,
// //                           hintText: 'Email',
// //                           prefixIcon: const Icon(Icons.email, color: Colors.purple),
// //                           border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                             borderSide: BorderSide.none,
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(height: 20),
// //                       TextField(
// //                         obscureText: true,
// //                         decoration: InputDecoration(
// //                           filled: true,
// //                           fillColor: Colors.white,
// //                           hintText: 'Password',
// //                           prefixIcon: const Icon(Icons.lock, color: Colors.purple),
// //                           border: OutlineInputBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                             borderSide: BorderSide.none,
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(height: 30),
// //                       ElevatedButton(
// //                         style: ElevatedButton.styleFrom(
// //                           backgroundColor: Colors.purple,
// //                           padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
// //                           shape: RoundedRectangleBorder(
// //                             borderRadius: BorderRadius.circular(12),
// //                           ),
// //                         ),
// //                         onPressed: () {
// //                           // Handle login
// //                         },
// //                         child: const Text(
// //                           'Login',
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             fontWeight: FontWeight.bold,
// //                             color: Colors.white, // <-- change made here
// //                           ),
// //                         ),
// //                       ),
// //
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import '../HomeScreen/Dynamichome.dart'; // Fixed import
//
// class LoginPage extends StatefulWidget {
//   final String logoPath;
//
//   const LoginPage({super.key, required this.logoPath});
//
//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }
//
// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   bool isLoading = false;
//   String? errorMessage;
//
//   final String loginMutation = """
//     mutation Login(\$email: String!, \$password: String!) {
//       login(email: \$email, password: \$password) {
//         id
//         name
//         email
//         token
//       }
//     }
//   """;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.purple[50],
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24),
//           child: Mutation(
//             options: MutationOptions(
//               document: gql(loginMutation),
//               onCompleted: (dynamic resultData) {
//                 setState(() => isLoading = false);
//
//                 if (resultData != null && resultData['login'] != null) {
//                   // ✅ Successful login → navigate to Dynamichome
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => const Dynamichome(selectedIndex: 0),
//                     ),
//                   );
//                 } else {
//                   setState(() => errorMessage = "Invalid credentials");
//                 }
//               },
//               onError: (OperationException? error) {
//                 setState(() {
//                   isLoading = false;
//                   if (error != null && error.graphqlErrors.isNotEmpty) {
//                     errorMessage = error.graphqlErrors.first.message;
//                   } else if (error != null && error.linkException != null) {
//                     errorMessage = error.linkException.toString();
//                   } else {
//                     errorMessage = "Login failed. Please try again.";
//                   }
//                 });
//               },
//             ),
//             builder: (RunMutation runMutation, QueryResult? result) {
//               return Form(
//                 key: _formKey,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Image.asset(widget.logoPath, height: 120, width: 120),
//                     const SizedBox(height: 40),
//                     Container(
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         color: Colors.purple[100],
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.purple.withOpacity(0.3),
//                             blurRadius: 10,
//                             offset: const Offset(0, 5),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         children: [
//                           TextFormField(
//                             controller: emailController,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.white,
//                               hintText: 'Email',
//                               prefixIcon: const Icon(
//                                 Icons.email,
//                                 color: Colors.purple,
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                             validator: (value) =>
//                                 value!.isEmpty ? 'Enter your email' : null,
//                           ),
//                           const SizedBox(height: 20),
//                           TextFormField(
//                             controller: passwordController,
//                             obscureText: true,
//                             decoration: InputDecoration(
//                               filled: true,
//                               fillColor: Colors.white,
//                               hintText: 'Password',
//                               prefixIcon: const Icon(
//                                 Icons.lock,
//                                 color: Colors.purple,
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                             validator: (value) =>
//                                 value!.isEmpty ? 'Enter your password' : null,
//                           ),
//                           const SizedBox(height: 20),
//                           if (errorMessage != null)
//                             Text(
//                               errorMessage!,
//                               style: const TextStyle(color: Colors.red),
//                             ),
//                           const SizedBox(height: 10),
//                           ElevatedButton(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.purple,
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 80,
//                                 vertical: 15,
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                             ),
//                             onPressed: isLoading
//                                 ? null
//                                 : () {
//                                     if (_formKey.currentState!.validate()) {
//                                       setState(() {
//                                         isLoading = true;
//                                         errorMessage = null;
//                                       });
//
//                                       runMutation({
//                                         'email': emailController.text.trim(),
//                                         'password': passwordController.text
//                                             .trim(),
//                                       });
//                                     }
//                                   },
//                             child: isLoading
//                                 ? const CircularProgressIndicator(
//                                     color: Colors.white,
//                                   )
//                                 : const Text(
//                                     'Login',
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
