import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AddHirePilotForm extends StatefulWidget {
  final String sellerId;

  const AddHirePilotForm({
    super.key,
    required this.sellerId,
  });

  @override
  State<AddHirePilotForm> createState() => _AddHirePilotFormState();
}

class _AddHirePilotFormState extends State<AddHirePilotForm> {
  final _formKey = GlobalKey<FormState>();

  // GraphQL API URL
  static const String GRAPHQL_URL = "http://192.168.1.110:5001/graphql";

  // Text Controllers
  final TextEditingController pilotNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController companyLocationController =
      TextEditingController();
  final TextEditingController specificationController = TextEditingController();
  final TextEditingController pricePerHourController = TextEditingController();
  final TextEditingController pricePerDayController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController contactEmailController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();

  // ✅ PDF URL Controllers
  final TextEditingController certificationUrlController =
      TextEditingController();
  final TextEditingController resumeUrlController = TextEditingController();

  bool availability = true;
  bool isLoading = false;

  final Color themeColor = const Color(0xFF1A0A5B);

  @override
  void dispose() {
    pilotNameController.dispose();
    companyNameController.dispose();
    companyLocationController.dispose();
    specificationController.dispose();
    pricePerHourController.dispose();
    pricePerDayController.dispose();
    descriptionController.dispose();
    contactEmailController.dispose();
    contactNumberController.dispose();
    certificationUrlController.dispose();
    resumeUrlController.dispose();
    super.dispose();
  }

  // GraphQL Mutation
  String get _addHirePilotMutation => '''
    mutation AddHirePilot(\$input: HirePilotInput!) {
      addHirePilot(input: \$input) {
        id
        pilotId
        pilotName
        pilotCompany
        location
        availability
        specification
        price { perHour perDay }
        certifications { url }
        resume { url }
        description
        email
        phoneNumber
        status
        sellerId
      }
    }
  ''';

  // ✅ URL Validation
  bool _isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.isAbsolute && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }

  // Submit Form
  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      // ✅ Validate URLs
      if (certificationUrlController.text.isEmpty ||
          resumeUrlController.text.isEmpty) {
        _showErrorSnackBar(
            'Please provide both Certification and Resume PDF URLs');
        return;
      }

      if (!_isValidUrl(certificationUrlController.text)) {
        _showErrorSnackBar('Invalid Certification PDF URL');
        return;
      }

      if (!_isValidUrl(resumeUrlController.text)) {
        _showErrorSnackBar('Invalid Resume PDF URL');
        return;
      }

      setState(() => isLoading = true);

      try {
        // ✅ Build variables with URLs
        final Map<String, dynamic> variables = {
          'input': {
            'pilotName': pilotNameController.text,
            'pilotCompany': companyNameController.text,
            'location': companyLocationController.text,
            'email': contactEmailController.text,
            'phoneNumber': contactNumberController.text,
            'sellerId': widget.sellerId,
            'availability': availability,
            'specification': specificationController.text,
            'description': descriptionController.text,
            'price': {
              'perHour': double.parse(pricePerHourController.text),
              'perDay': double.parse(pricePerDayController.text),
            },
            'certifications': [
              {'url': certificationUrlController.text}
            ],
            'resume': {
              'url': resumeUrlController.text,
            },
          }
        };

        final requestBody = jsonEncode({
          'query': _addHirePilotMutation,
          'variables': variables,
        });

        print('📤 Sending request...');

        // Make HTTP POST request
        final response = await http
            .post(
          Uri.parse(GRAPHQL_URL),
          headers: {
            'Content-Type': 'application/json',
          },
          body: requestBody,
        )
            .timeout(
          const Duration(seconds: 30),
          onTimeout: () {
            throw 'Request timeout. Please check your internet connection.';
          },
        );

        setState(() => isLoading = false);

        print('✅ Response Status: ${response.statusCode}');

        if (response.statusCode == 200) {
          final responseData = jsonDecode(response.body);

          if (responseData['errors'] != null) {
            _showErrorSnackBar(
              'Error: ${responseData['errors'][0]['message']}',
            );
          } else if (responseData['data'] != null) {
            _showSuccessSnackBar('Pilot hire post added successfully!');
            _formKey.currentState!.reset();
            _clearControllers();

            Future.delayed(const Duration(seconds: 2), () {
              if (mounted) {
                Navigator.pop(context);
              }
            });
          }
        } else {
          _showErrorSnackBar(
            'Server error: ${response.statusCode} - ${response.reasonPhrase}',
          );
        }
      } catch (e) {
        setState(() => isLoading = false);
        _showErrorSnackBar('Error: $e');
        print('❌ Error details: $e');
      }
    }
  }

  void _clearControllers() {
    pilotNameController.clear();
    companyNameController.clear();
    companyLocationController.clear();
    specificationController.clear();
    pricePerHourController.clear();
    pricePerDayController.clear();
    descriptionController.clear();
    contactEmailController.clear();
    contactNumberController.clear();
    certificationUrlController.clear();
    resumeUrlController.clear();
    setState(() {
      availability = true;
    });
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Hire Pilot Post"),
        backgroundColor: Colors.white,
        foregroundColor: themeColor,
        elevation: 0,
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // ===== PILOT INFORMATION =====
                    _buildSectionHeader("Pilot Information"),
                    _buildTextField(
                      "Pilot Name *",
                      pilotNameController,
                      Icons.person,
                    ),
                    const SizedBox(height: 15),

                    // ===== COMPANY SECTION =====
                    _buildTextField(
                      "Company / Organization Name *",
                      companyNameController,
                      Icons.business,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      "Company Location *",
                      companyLocationController,
                      Icons.location_on,
                      hintText: "City, State",
                    ),
                    const SizedBox(height: 15),

                    // ===== AVAILABILITY SWITCH =====
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Available for hire",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Switch(
                            value: availability,
                            onChanged: (value) {
                              setState(() => availability = value);
                            },
                            activeColor: themeColor,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),

                    // ===== SKILLS & SPECIFICATION SECTION =====
                    _buildSectionHeader("Skills & Certification"),
                    _buildTextField(
                      "Specification / Skills *",
                      specificationController,
                      Icons.school,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 15),

                    // ✅ CERTIFICATION PDF URL INPUT
                    _buildTextField(
                      "Certification PDF URL *",
                      certificationUrlController,
                      Icons.link,
                      hintText: "https://example.com/certification.pdf",
                      keyboardType: TextInputType.url,
                    ),
                    const SizedBox(height: 15),

                    // ✅ RESUME PDF URL INPUT
                    _buildTextField(
                      "Resume PDF URL *",
                      resumeUrlController,
                      Icons.link,
                      hintText: "https://example.com/resume.pdf",
                      keyboardType: TextInputType.url,
                    ),
                    const SizedBox(height: 15),

                    // ===== PRICING SECTION =====
                    _buildSectionHeader("Pricing"),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            "Price per Hour (₹) *",
                            pricePerHourController,
                            Icons.currency_rupee,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildTextField(
                            "Price per Day (₹) *",
                            pricePerDayController,
                            Icons.currency_rupee,
                            keyboardType: TextInputType.number,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),

                    // ===== DESCRIPTION SECTION =====
                    _buildSectionHeader("Additional Details"),
                    _buildTextField(
                      "Description / Bioinformation",
                      descriptionController,
                      Icons.description,
                      maxLines: 3,
                    ),
                    const SizedBox(height: 15),

                    // ===== CONTACT INFORMATION SECTION =====
                    _buildSectionHeader("Contact Information"),
                    _buildTextField(
                      "Email *",
                      contactEmailController,
                      Icons.email,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField(
                      "Phone Number *",
                      contactNumberController,
                      Icons.phone,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 30),

                    // ===== SUBMIT BUTTON =====
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: isLoading ? null : _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeColor,
                          disabledBackgroundColor: themeColor.withOpacity(0.6),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation(Colors.white),
                                ),
                              )
                            : const Icon(
                                Icons.upload_rounded,
                                color: Colors.white,
                              ),
                        label: Text(
                          isLoading ? "Posting..." : "Post Hire Pilot",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  // Section Header Widget
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: themeColor,
        ),
      ),
    );
  }

  // Input Decoration
  InputDecoration _inputDecoration(String label, {String? hintText}) {
    return InputDecoration(
      labelText: label,
      hintText: hintText,
      labelStyle: TextStyle(color: themeColor),
      hintStyle: TextStyle(color: themeColor.withOpacity(0.4)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: themeColor, width: 2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: themeColor.withOpacity(0.5)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }

  // Text Field Widget
  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData? icon, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? hintText,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: _inputDecoration(label, hintText: hintText).copyWith(
        prefixIcon: icon != null ? Icon(icon, color: themeColor) : null,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }

        // Email validation
        if (label.toLowerCase().contains('email')) {
          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
            return 'Please enter a valid email';
          }
        }

        // Phone validation
        if (label.toLowerCase().contains('phone')) {
          if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
            return 'Please enter a valid 10-digit phone number';
          }
        }

        // Price validation
        if (label.toLowerCase().contains('price')) {
          try {
            double.parse(value);
          } catch (e) {
            return 'Please enter a valid number';
          }
        }

        // URL validation
        if (label.toLowerCase().contains('url')) {
          if (!_isValidUrl(value)) {
            return 'Please enter a valid URL (https://...)';
          }
        }

        return null;
      },
    );
  }
}
