import 'package:flutter/material.dart';
import './SellerPage.dart';

class SellerFormDialog {
  static void show(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    // Login controllers
    final loginEmailController = TextEditingController();
    final loginPasswordController = TextEditingController();

    // Registration controllers
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();
    final addressController = TextEditingController();

    // Bank controllers
    final bankNameController1 = TextEditingController();
    final accountNumberController1 = TextEditingController();
    final ifscController1 = TextEditingController();

    final bankNameController2 = TextEditingController();
    final accountNumberController2 = TextEditingController();
    final ifscController2 = TextEditingController();

    // Company controllers
    final companyNameController = TextEditingController();
    final gstController = TextEditingController();
    final panController = TextEditingController();
    final shippingAddressController = TextEditingController();

    bool isLogin = true; // 🔹 Toggle between login & register
    bool showFirstBank = true; // 🔹 Control first bank visibility
    int currentStep = 0;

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
                const SizedBox(height: 10),
                Center(
                  child: TextButton(
                    onPressed: () {
                      setState(() => isLogin = false);
                    },
                    child: const Text(
                      "New Seller? Register Here",
                      style: TextStyle(color: Colors.deepPurple),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Login Successful!")),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ProfilePage()),
                      );
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ],
            );

            // ---------------- REGISTRATION PAGES ----------------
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
                  const SizedBox(height: 15),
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

              // Step 2: Bank Details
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
                  const SizedBox(height: 15),

                  // 🔹 First Bank Details (conditionally shown)
                  if (showFirstBank) ...[
                    buildStyledTextField(bankNameController1, "Bank Name"),
                    buildStyledAccountField(
                      controller: accountNumberController1,
                      label: "Account Number",
                      obscure: true, // first typing hidden
                    ),
                    buildStyledTextField(ifscController1, "IFSC Code"),
                    const SizedBox(height: 10),
                  ],

                  // 🔹 Second Bank Details (always visible)
                  buildStyledTextField(bankNameController2, "Bank Name"),
                  buildStyledAccountField(
                    controller: accountNumberController2,
                    label: "Account Number",
                    obscure: false, // always visible
                  ),
                  buildStyledTextField(ifscController2, "IFSC Code"),
                ],
              ),

              // Step 3: Company Details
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
                  const SizedBox(height: 15),
                  buildStyledTextField(companyNameController, "Company Name"),
                  buildStyledTextField(gstController, "GST Number"),
                  buildStyledTextField(panController, "PAN Number"),
                  buildStyledTextField(
                    shippingAddressController,
                    "Shipping Address",
                  ),
                ],
              ),
            ];

            // ---------------- DIALOG UI ----------------
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // 🔹 Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isLogin ? "Welcome Back!" : "New Seller Registration",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // 🔹 Conditional Body
                    isLogin
                        ? loginPage
                        : Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(
                                  registerSteps.length,
                                  (index) => AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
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
                              registerSteps[currentStep],
                              const SizedBox(height: 25),

                              // 🔹 Buttons
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  if (currentStep > 0)
                                    ElevatedButton(
                                      onPressed: () =>
                                          setState(() => currentStep--),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.grey.shade400,
                                      ),
                                      child: const Text("Back"),
                                    ),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (currentStep <
                                          registerSteps.length - 1) {
                                        setState(() => currentStep++);
                                      } else {
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Seller Registered Successfully!",
                                            ),
                                          ),
                                        );
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ProfilePage(),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.deepPurple,
                                    ),
                                    child: Text(
                                      currentStep == registerSteps.length - 1
                                          ? "Submit"
                                          : "Next",
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    isLogin = true;
                                    currentStep = 0;
                                  });
                                },
                                child: const Text(
                                  "Already have an account? Login",
                                  style: TextStyle(color: Colors.deepPurple),
                                ),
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

  // ---------------- COMMON FIELD WIDGETS ----------------
  static Widget buildStyledTextField(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
  }) {
    return Padding(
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
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  static Widget buildStyledPasswordField(
    TextEditingController controller,
    String label,
  ) {
    return Padding(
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
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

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
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}
