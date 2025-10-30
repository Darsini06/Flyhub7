// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:intl/intl.dart';
// // import 'package:http/http.dart' as http;
// //
// // class PilotBookNowPage extends StatefulWidget {
// //   final Map pilot;
// //   const PilotBookNowPage({super.key, required this.pilot});
// //
// //   @override
// //   State<PilotBookNowPage> createState() => _PilotBookNowPageState();
// // }
// //
// // class _PilotBookNowPageState extends State<PilotBookNowPage> {
// //   static const String GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
// //
// //   final _formKey = GlobalKey<FormState>();
// //   DateTime? selectedDate;
// //   TimeOfDay? startTime;
// //   TimeOfDay? endTime;
// //
// //   final TextEditingController locationController = TextEditingController();
// //   final TextEditingController contactController = TextEditingController();
// //
// //   final Color primaryColor = const Color(0xFF1A0A5B);
// //   final Color accentColor = const Color(0xFF00C6FF);
// //
// //   Future<void> _pickDate() async {
// //     DateTime now = DateTime.now();
// //     final DateTime? picked = await showDatePicker(
// //       context: context,
// //       initialDate: now,
// //       firstDate: now,
// //       lastDate: DateTime(now.year + 1),
// //     );
// //     if (picked != null) setState(() => selectedDate = picked);
// //   }
// //
// //   Future<void> _pickStartTime() async {
// //     final TimeOfDay? picked =
// //         await showTimePicker(context: context, initialTime: TimeOfDay.now());
// //     if (picked != null) setState(() => startTime = picked);
// //   }
// //
// //   Future<void> _pickEndTime() async {
// //     final TimeOfDay? picked =
// //         await showTimePicker(context: context, initialTime: TimeOfDay.now());
// //     if (picked != null) setState(() => endTime = picked);
// //   }
// //
// //   Future<void> _submitBooking() async {
// //     if (_formKey.currentState!.validate()) {
// //       if (selectedDate == null || startTime == null || endTime == null) {
// //         ScaffoldMessenger.of(context).showSnackBar(
// //           const SnackBar(content: Text("Please select date and time range")),
// //         );
// //         return;
// //       }
// //
// //       final String bookingDate = DateFormat('yyyy-MM-dd').format(selectedDate!);
// //       final String start = startTime!.format(context);
// //       final String end = endTime!.format(context);
// //
// //       const String mutation = r'''
// //         mutation BookPilot(
// //           $pilotId: String!,
// //           $date: String!,
// //           $startTime: String!,
// //           $endTime: String!,
// //           $location: String!,
// //           $contact: String!
// //         ) {
// //           createPilotBooking(
// //             pilotId: $pilotId,
// //             date: $date,
// //             startTime: $startTime,
// //             endTime: $endTime,
// //             location: $location,
// //             contact: $contact
// //           ) {
// //             message
// //             status
// //           }
// //         }
// //       ''';
// //
// //       try {
// //         final response = await http.post(
// //           Uri.parse(GRAPHQL_URL),
// //           headers: {"Content-Type": "application/json"},
// //           body: jsonEncode({
// //             "query": mutation,
// //             "variables": {
// //               "pilotId": widget.pilot["pilotId"],
// //               "date": bookingDate,
// //               "startTime": start,
// //               "endTime": end,
// //               "location": locationController.text,
// //               "contact": contactController.text,
// //             }
// //           }),
// //         );
// //
// //         final data = jsonDecode(response.body);
// //
// //         if (data["data"] != null &&
// //             data["data"]["createPilotBooking"] != null) {
// //           ScaffoldMessenger.of(context).showSnackBar(
// //             SnackBar(
// //               backgroundColor: primaryColor,
// //               content: Text(data["data"]["createPilotBooking"]["message"]),
// //             ),
// //           );
// //           Navigator.pop(context);
// //         }
// //       } catch (e) {
// //         print("❌ Booking Error: $e");
// //       }
// //     }
// //   }
// //
// //   Widget _buildTextField({
// //     required String label,
// //     required IconData icon,
// //     required TextEditingController controller,
// //     TextInputType type = TextInputType.text,
// //     String? Function(String?)? validator,
// //   }) {
// //     return Container(
// //       margin: const EdgeInsets.only(bottom: 16),
// //       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
// //       decoration: BoxDecoration(
// //         color: Colors.grey[100],
// //         borderRadius: BorderRadius.circular(14),
// //       ),
// //       child: Row(
// //         children: [
// //           Icon(icon, color: primaryColor),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: TextFormField(
// //               controller: controller,
// //               keyboardType: type,
// //               validator: validator,
// //               style: GoogleFonts.poppins(fontSize: 15),
// //               decoration: InputDecoration(
// //                 labelText: label,
// //                 labelStyle:
// //                     GoogleFonts.poppins(color: Colors.grey[600], fontSize: 14),
// //                 border: InputBorder.none,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _buildTile({
// //     required String title,
// //     required String? value,
// //     required IconData icon,
// //     required VoidCallback onTap,
// //   }) {
// //     return GestureDetector(
// //       onTap: onTap,
// //       child: Container(
// //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
// //         decoration: BoxDecoration(
// //           color: Colors.grey[100],
// //           borderRadius: BorderRadius.circular(14),
// //         ),
// //         child: Row(
// //           children: [
// //             Icon(icon, color: primaryColor, size: 20),
// //             const SizedBox(width: 12),
// //             Expanded(
// //               child: Text(
// //                 value ?? title,
// //                 style: GoogleFonts.poppins(
// //                     color: value == null ? Colors.grey[600] : Colors.black,
// //                     fontSize: 15),
// //               ),
// //             ),
// //             const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildPilotAvatar({double size = 80}) {
// //     return CircleAvatar(
// //       radius: size / 2,
// //       backgroundColor: primaryColor,
// //       child: Text(
// //         (widget.pilot["pilotName"] ?? "P")[0],
// //         style: GoogleFonts.poppins(color: Colors.white, fontSize: size / 3),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final pilotName = widget.pilot["pilotName"] ?? "Pilot";
// //     final pilotSpecialty = widget.pilot["specification"] ?? "General";
// //     final pilotPrice = widget.pilot["price"]?["perHour"]?.toString() ?? "1200";
// //     final pilotRating = "4.8";
// //
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF2F7FB),
// //       body: SafeArea(
// //         child: SingleChildScrollView(
// //           padding: const EdgeInsets.all(20),
// //           child: Column(
// //             children: [
// //               // HEADER (UNCHANGED)
// //               Container(
// //                 width: double.infinity,
// //                 padding:
// //                     const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
// //                 decoration: BoxDecoration(
// //                   gradient: LinearGradient(
// //                     colors: [primaryColor, accentColor],
// //                     begin: Alignment.topLeft,
// //                     end: Alignment.bottomRight,
// //                   ),
// //                   borderRadius: BorderRadius.circular(20),
// //                 ),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     GestureDetector(
// //                       onTap: () => Navigator.pop(context),
// //                       child: const Icon(Icons.arrow_back_ios,
// //                           color: Colors.white, size: 20),
// //                     ),
// //                     const SizedBox(height: 20),
// //                     Text(
// //                       "Let’s book your pilot ✈",
// //                       style: GoogleFonts.poppins(
// //                         fontSize: 22,
// //                         color: Colors.white,
// //                         fontWeight: FontWeight.w600,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 10),
// //                     Text(
// //                       "Book a professional pilot at your preferred time and location.",
// //                       style: GoogleFonts.poppins(
// //                         fontSize: 13,
// //                         color: Colors.white.withOpacity(0.9),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               const SizedBox(height: 24),
// //
// //               // PILOT CARD (UNCHANGED)
// //               Container(
// //                 padding: const EdgeInsets.all(16),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius: BorderRadius.circular(16),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: Colors.black12,
// //                       blurRadius: 6,
// //                       offset: const Offset(0, 3),
// //                     ),
// //                   ],
// //                 ),
// //                 child: Row(
// //                   children: [
// //                     _buildPilotAvatar(size: 80),
// //                     const SizedBox(width: 16),
// //                     Expanded(
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(pilotName,
// //                               style: GoogleFonts.poppins(
// //                                 fontSize: 18,
// //                                 color: primaryColor,
// //                                 fontWeight: FontWeight.w600,
// //                               )),
// //                           Text(pilotSpecialty,
// //                               style: GoogleFonts.poppins(
// //                                 fontSize: 14,
// //                                 color: Colors.grey[600],
// //                               )),
// //                           const SizedBox(height: 4),
// //                           Row(
// //                             children: [
// //                               Icon(Icons.star,
// //                                   color: Colors.amber.shade600, size: 20),
// //                               const SizedBox(width: 4),
// //                               Text("$pilotRating / 5.0",
// //                                   style: GoogleFonts.poppins(
// //                                       fontSize: 13, color: Colors.black87)),
// //                               const Spacer(),
// //                               Text("₹$pilotPrice/hr",
// //                                   style: GoogleFonts.poppins(
// //                                       fontSize: 15,
// //                                       color: primaryColor,
// //                                       fontWeight: FontWeight.w600)),
// //                             ],
// //                           )
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //
// //               const SizedBox(height: 24),
// //
// //               // FORM FIELDS (UNCHANGED)
// //               Form(
// //                 key: _formKey,
// //                 child: Column(
// //                   children: [
// //                     _buildTile(
// //                       title: "Select Date",
// //                       value: selectedDate != null
// //                           ? DateFormat('dd MMM yyyy').format(selectedDate!)
// //                           : null,
// //                       icon: Icons.calendar_today,
// //                       onTap: _pickDate,
// //                     ),
// //                     const SizedBox(height: 16),
// //                     _buildTile(
// //                       title: "Select Start Time",
// //                       value:
// //                           startTime != null ? startTime!.format(context) : null,
// //                       icon: Icons.access_time,
// //                       onTap: _pickStartTime,
// //                     ),
// //                     const SizedBox(height: 16),
// //                     _buildTile(
// //                       title: "Select End Time",
// //                       value: endTime != null ? endTime!.format(context) : null,
// //                       icon: Icons.access_time_outlined,
// //                       onTap: _pickEndTime,
// //                     ),
// //                     const SizedBox(height: 16),
// //                     _buildTextField(
// //                       label: "Enter Location",
// //                       icon: Icons.location_on,
// //                       controller: locationController,
// //                       validator: (v) =>
// //                           v == null || v.isEmpty ? "Enter location" : null,
// //                     ),
// //                     _buildTextField(
// //                       label: "Contact Number",
// //                       icon: Icons.phone,
// //                       controller: contactController,
// //                       type: TextInputType.phone,
// //                       validator: (v) {
// //                         if (v == null || v.isEmpty) return "Enter contact";
// //                         if (!RegExp(r'^\d{10}$').hasMatch(v)) {
// //                           return "Enter valid 10-digit number";
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //
// //               const SizedBox(height: 30),
// //
// //               // BOOK NOW BUTTON
// //               SizedBox(
// //                 width: double.infinity,
// //                 height: 55,
// //                 child: ElevatedButton(
// //                   onPressed: _submitBooking,
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: primaryColor,
// //                     shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(14),
// //                     ),
// //                     elevation: 3,
// //                   ),
// //                   child: Text(
// //                     "Book Now",
// //                     style: GoogleFonts.poppins(
// //                       fontSize: 17,
// //                       color: Colors.white,
// //                       fontWeight: FontWeight.w600,
// //                     ),
// //                   ),
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:http/http.dart' as http;
//
// class PilotBookNowPage extends StatefulWidget {
//   final Map pilot;
//   const PilotBookNowPage({super.key, required this.pilot});
//
//   @override
//   State<PilotBookNowPage> createState() => _PilotBookNowPageState();
// }
//
// class _PilotBookNowPageState extends State<PilotBookNowPage> {
//   static const String GRAPHQL_URL = "http://192.168.1.110:5001/graphql";
//
//   final _formKey = GlobalKey<FormState>();
//   DateTime? selectedDate;
//   TimeOfDay? startTime;
//   TimeOfDay? endTime;
//
//   final TextEditingController locationController = TextEditingController();
//   final TextEditingController contactController = TextEditingController();
//
//   final Color primaryColor = const Color(0xFF1A0A5B);
//   final Color accentColor = const Color(0xFF00C6FF);
//
//   Future<void> _pickDate() async {
//     DateTime now = DateTime.now();
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: now,
//       firstDate: now,
//       lastDate: DateTime(now.year + 1),
//     );
//     if (picked != null) setState(() => selectedDate = picked);
//   }
//
//   Future<void> _pickStartTime() async {
//     final TimeOfDay? picked =
//         await showTimePicker(context: context, initialTime: TimeOfDay.now());
//     if (picked != null) setState(() => startTime = picked);
//   }
//
//   Future<void> _pickEndTime() async {
//     final TimeOfDay? picked =
//         await showTimePicker(context: context, initialTime: TimeOfDay.now());
//     if (picked != null) setState(() => endTime = picked);
//   }
//
//   Future<void> _submitBooking() async {
//     if (_formKey.currentState!.validate()) {
//       if (selectedDate == null || startTime == null || endTime == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Please select date and time range")),
//         );
//         return;
//       }
//
//       final String bookingDate = DateFormat('yyyy-MM-dd').format(selectedDate!);
//       final String start = startTime!.format(context);
//       final String end = endTime!.format(context);
//
//       const String mutation = r'''
//         mutation CreatePilotRental(
//           $pilotId: String!,
//           $name: String!,
//           $email: String!,
//           $phone: String!,
//           $location: String!,
//           $amount: Float!,
//           $rentalDate: String!,
//           $startDate: String!,
//           $endDate: String!
//         ) {
//           createPilotRental(
//             pilotId: $pilotId,
//             name: $name,
//             email: $email,
//             phone: $phone,
//             location: $location,
//             amount: $amount,
//             rentalDate: $rentalDate,
//             rentalPeriod: {
//               startDate: $startDate,
//               endDate: $endDate
//             }
//           ) {
//             message
//             status
//           }
//         }
//       ''';
//
//       try {
//         final response = await http.post(
//           Uri.parse(GRAPHQL_URL),
//           headers: {"Content-Type": "application/json"},
//           body: jsonEncode({
//             "query": mutation,
//             "variables": {
//               "pilotId": widget.pilot["pilotId"],
//               "name": widget.pilot["pilotName"] ?? "Unknown Pilot",
//               "email": widget.pilot["email"] ?? "pilot@example.com",
//               "phone": contactController.text,
//               "location": locationController.text,
//               "amount": double.tryParse(
//                       widget.pilot["price"]?["perHour"]?.toString() ??
//                           "1200") ??
//                   1200.0,
//               "rentalDate": bookingDate,
//               "startDate": "$bookingDate $start",
//               "endDate": "$bookingDate $end",
//             }
//           }),
//         );
//
//         final data = jsonDecode(response.body);
//         print("📦 Response: $data");
//
//         if (data["data"] != null && data["data"]["createPilotRental"] != null) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               backgroundColor: primaryColor,
//               content: Text(data["data"]["createPilotRental"]["message"]),
//             ),
//           );
//           Navigator.pop(context);
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("❌ Failed to create booking")),
//           );
//         }
//       } catch (e) {
//         print("❌ Booking Error: $e");
//       }
//     }
//   }
//
//   Widget _buildTextField({
//     required String label,
//     required IconData icon,
//     required TextEditingController controller,
//     TextInputType type = TextInputType.text,
//     String? Function(String?)? validator,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: BoxDecoration(
//         color: Colors.grey[100],
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: primaryColor),
//           const SizedBox(width: 12),
//           Expanded(
//             child: TextFormField(
//               controller: controller,
//               keyboardType: type,
//               validator: validator,
//               style: GoogleFonts.poppins(fontSize: 15),
//               decoration: InputDecoration(
//                 labelText: label,
//                 labelStyle:
//                     GoogleFonts.poppins(color: Colors.grey[600], fontSize: 14),
//                 border: InputBorder.none,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTile({
//     required String title,
//     required String? value,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
//         decoration: BoxDecoration(
//           color: Colors.grey[100],
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Row(
//           children: [
//             Icon(icon, color: primaryColor, size: 20),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 value ?? title,
//                 style: GoogleFonts.poppins(
//                     color: value == null ? Colors.grey[600] : Colors.black,
//                     fontSize: 15),
//               ),
//             ),
//             const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPilotAvatar({double size = 80}) {
//     return CircleAvatar(
//       radius: size / 2,
//       backgroundColor: primaryColor,
//       child: Text(
//         (widget.pilot["pilotName"] ?? "P")[0],
//         style: GoogleFonts.poppins(color: Colors.white, fontSize: size / 3),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final pilotName = widget.pilot["pilotName"] ?? "Pilot";
//     final pilotSpecialty = widget.pilot["specification"] ?? "General";
//     final pilotPrice = widget.pilot["price"]?["perHour"]?.toString() ?? "1200";
//     final pilotRating = "4.8";
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF2F7FB),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             children: [
//               // HEADER
//               Container(
//                 width: double.infinity,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [primaryColor, accentColor],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: const Icon(Icons.arrow_back_ios,
//                           color: Colors.white, size: 20),
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       "Let’s book your pilot ✈",
//                       style: GoogleFonts.poppins(
//                         fontSize: 22,
//                         color: Colors.white,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       "Book a professional pilot at your preferred time and location.",
//                       style: GoogleFonts.poppins(
//                         fontSize: 13,
//                         color: Colors.white.withOpacity(0.9),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 24),
//
//               // PILOT CARD
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     _buildPilotAvatar(size: 80),
//                     const SizedBox(width: 16),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(pilotName,
//                               style: GoogleFonts.poppins(
//                                 fontSize: 18,
//                                 color: primaryColor,
//                                 fontWeight: FontWeight.w600,
//                               )),
//                           Text(pilotSpecialty,
//                               style: GoogleFonts.poppins(
//                                 fontSize: 14,
//                                 color: Colors.grey[600],
//                               )),
//                           const SizedBox(height: 4),
//                           Row(
//                             children: [
//                               Icon(Icons.star,
//                                   color: Colors.amber.shade600, size: 20),
//                               const SizedBox(width: 4),
//                               Text("$pilotRating / 5.0",
//                                   style: GoogleFonts.poppins(
//                                       fontSize: 13, color: Colors.black87)),
//                               const Spacer(),
//                               Text("₹$pilotPrice/hr",
//                                   style: GoogleFonts.poppins(
//                                       fontSize: 15,
//                                       color: primaryColor,
//                                       fontWeight: FontWeight.w600)),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 24),
//
//               // FORM
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     _buildTile(
//                       title: "Select Date",
//                       value: selectedDate != null
//                           ? DateFormat('dd MMM yyyy').format(selectedDate!)
//                           : null,
//                       icon: Icons.calendar_today,
//                       onTap: _pickDate,
//                     ),
//                     const SizedBox(height: 16),
//                     _buildTile(
//                       title: "Select Start Time",
//                       value:
//                           startTime != null ? startTime!.format(context) : null,
//                       icon: Icons.access_time,
//                       onTap: _pickStartTime,
//                     ),
//                     const SizedBox(height: 16),
//                     _buildTile(
//                       title: "Select End Time",
//                       value: endTime != null ? endTime!.format(context) : null,
//                       icon: Icons.access_time_outlined,
//                       onTap: _pickEndTime,
//                     ),
//                     const SizedBox(height: 16),
//                     _buildTextField(
//                       label: "Enter Location",
//                       icon: Icons.location_on,
//                       controller: locationController,
//                       validator: (v) =>
//                           v == null || v.isEmpty ? "Enter location" : null,
//                     ),
//                     _buildTextField(
//                       label: "Contact Number",
//                       icon: Icons.phone,
//                       controller: contactController,
//                       type: TextInputType.phone,
//                       validator: (v) {
//                         if (v == null || v.isEmpty) return "Enter contact";
//                         if (!RegExp(r'^\d{10}$').hasMatch(v)) {
//                           return "Enter valid 10-digit number";
//                         }
//                         return null;
//                       },
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 30),
//
//               // BUTTON
//               SizedBox(
//                 width: double.infinity,
//                 height: 55,
//                 child: ElevatedButton(
//                   onPressed: _submitBooking,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: primaryColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                     elevation: 3,
//                   ),
//                   child: Text(
//                     "Book Now",
//                     style: GoogleFonts.poppins(
//                       fontSize: 17,
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class PilotBookNowPage extends StatefulWidget {
  final Map<String, String> pilot;
  const PilotBookNowPage({super.key, required this.pilot});

  @override
  State<PilotBookNowPage> createState() => _PilotBookNowPageState();
}

class _PilotBookNowPageState extends State<PilotBookNowPage> {
  final _formKey = GlobalKey<FormState>();

  DateTime? startDate;
  DateTime? endDate;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  final Color primaryColor = const Color(0xFF1A0A5B);
  final Color accentColor = const Color(0xFF00C6FF);

  Future<void> _pickDate({required bool isStart}) async {
    DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          startDate = picked;
          if (endDate != null && endDate!.isBefore(startDate!)) {
            endDate = null;
          }
        } else {
          endDate = picked;
        }
      });
    }
  }

  void _submitBooking() {
    if (_formKey.currentState!.validate()) {
      if (startDate == null || endDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Please select both start and end dates")),
        );
        return;
      }

      final pilotName = widget.pilot['name'] ?? 'Pilot';
      final price = widget.pilot['price'] ?? 'N/A';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: primaryColor,
          content: Text(
            "Booking confirmed for ${nameController.text}\n"
            "Pilot: $pilotName\n"
            "From: ${DateFormat('dd MMM yyyy').format(startDate!)} "
            "To: ${DateFormat('dd MMM yyyy').format(endDate!)}\n"
            "Location: ${locationController.text}\n"
            "Rate: ₹$price/hr",
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );

      Navigator.pop(context);
    }
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    TextInputType type = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: primaryColor),
          const SizedBox(width: 12),
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: type,
              validator: validator,
              style: GoogleFonts.poppins(fontSize: 15),
              decoration: InputDecoration(
                labelText: label,
                labelStyle:
                    GoogleFonts.poppins(color: Colors.grey[600], fontSize: 14),
                border: InputBorder.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateTile({
    required String title,
    required DateTime? value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, color: primaryColor, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                value != null ? DateFormat('dd MMM yyyy').format(value) : title,
                style: GoogleFonts.poppins(
                  color: value == null ? Colors.grey[600] : Colors.black,
                  fontSize: 15,
                ),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildPilotAvatar({double size = 80}) {
    final imagePath = widget.pilot['image'];
    final name = (widget.pilot['name'] ?? 'Pilot').trim();
    final initials = name.isNotEmpty
        ? name.split(' ').map((s) => s.isNotEmpty ? s[0] : '').take(2).join()
        : 'P';

    if (imagePath != null && imagePath.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          imagePath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => CircleAvatar(
            radius: size / 2,
            backgroundColor: primaryColor,
            child: Text(
              initials,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: size / 3,
              ),
            ),
          ),
        ),
      );
    } else {
      return CircleAvatar(
        radius: size / 2,
        backgroundColor: primaryColor,
        child: Text(
          initials,
          style: GoogleFonts.poppins(color: Colors.white, fontSize: size / 3),
        ),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    emailController.dispose();
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pilotName = (widget.pilot['name'] ?? 'Pilot').trim();
    final pilotRole = (widget.pilot['role'] ?? 'Professional').trim();
    final pilotPrice = (widget.pilot['price'] ?? '1200').trim();

    return Scaffold(
      backgroundColor: const Color(0xFFF2F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [primaryColor, accentColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Book Your Pilot ✈",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Fill out your details to confirm the booking.",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Pilot Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    _buildPilotAvatar(size: 80),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(pilotName,
                              style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600)),
                          Text(pilotRole,
                              style: GoogleFonts.poppins(
                                  fontSize: 14, color: Colors.grey[600])),
                          const SizedBox(height: 8),
                          Text("₹$pilotPrice/hr",
                              style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  color: primaryColor,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Booking Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildTextField(
                      label: "Full Name",
                      icon: Icons.person,
                      controller: nameController,
                      validator: (v) =>
                          v == null || v.isEmpty ? "Enter your name" : null,
                    ),
                    _buildTextField(
                      label: "Mobile Number",
                      icon: Icons.phone,
                      controller: mobileController,
                      type: TextInputType.phone,
                      validator: (v) {
                        if (v == null || v.isEmpty)
                          return "Enter mobile number";
                        if (!RegExp(r'^\d{10}$').hasMatch(v)) {
                          return "Enter valid 10-digit number";
                        }
                        return null;
                      },
                    ),
                    _buildTextField(
                      label: "Email Address",
                      icon: Icons.email,
                      controller: emailController,
                      type: TextInputType.emailAddress,
                      validator: (v) {
                        if (v == null || v.isEmpty) return "Enter email";
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v)) {
                          return "Enter valid email";
                        }
                        return null;
                      },
                    ),
                    _buildTextField(
                      label: "Location",
                      icon: Icons.location_on,
                      controller: locationController,
                      validator: (v) =>
                          v == null || v.isEmpty ? "Enter location" : null,
                    ),
                    _buildDateTile(
                      title: "Select Starting Date",
                      value: startDate,
                      icon: Icons.calendar_today,
                      onTap: () => _pickDate(isStart: true),
                    ),
                    const SizedBox(height: 16),
                    _buildDateTile(
                      title: "Select Ending Date",
                      value: endDate,
                      icon: Icons.date_range,
                      onTap: () => _pickDate(isStart: false),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Book Now Button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _submitBooking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 3,
                  ),
                  child: Text(
                    "Book Now",
                    style: GoogleFonts.poppins(
                      fontSize: 17,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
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
