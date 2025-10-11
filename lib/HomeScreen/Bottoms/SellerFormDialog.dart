import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'SellerPage.dart';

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
    final panControllerPersonal = TextEditingController();
    final aadharVoterController = TextEditingController();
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
    final panControllerCompany = TextEditingController();
    final shippingAddressController = TextEditingController();

    bool isLogin = true;
    bool showFirstBank = true;
    int currentStep = 0;
    bool acceptedTerms = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            // Login Page
            Widget loginPage = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Seller Login",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A0A5B)),
                ),
                const SizedBox(height: 20),
                buildStyledTextField(loginEmailController, "Email",
                    keyboardType: TextInputType.emailAddress),
                buildStyledPasswordField(loginPasswordController, "Password"),
                const SizedBox(height: 10),
                Center(
                  child: TextButton(
                    onPressed: () {
                      setState(() => isLogin = false);
                    },
                    child: const Text(
                      "New Seller? Register Here",
                      style: TextStyle(color: Color(0xFF1A0A5B)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A0A5B),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Login Successful!")));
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

            // Registration Steps
            final List<Widget> registerSteps = [
              // Step 1: Personal Details
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Personal Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A0A5B)),
                  ),
                  const SizedBox(height: 15),
                  buildStyledTextField(nameController, "Full Name"),
                  buildStyledTextField(phoneController, "Phone Number",
                      keyboardType: TextInputType.phone),
                  buildStyledTextField(emailController, "Email",
                      keyboardType: TextInputType.emailAddress),
                  buildStyledTextField(panControllerPersonal, "PAN Number"),
                  buildStyledTextField(aadharVoterController, "Aadhar/Voter ID"),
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
                        color: Color(0xFF1A0A5B)),
                  ),
                  const SizedBox(height: 15),
                  if (showFirstBank) ...[
                    buildStyledTextField(bankNameController1, "Bank Name"),
                    buildStyledAccountField(
                        controller: accountNumberController1,
                        label: "Account Number",
                        obscure: true),
                    buildStyledTextField(ifscController1, "IFSC Code"),
                    const SizedBox(height: 10),
                  ],
                  buildStyledTextField(bankNameController2, "Bank Name"),
                  buildStyledAccountField(
                      controller: accountNumberController2,
                      label: "Account Number",
                      obscure: false),
                  buildStyledTextField(ifscController2, "IFSC Code"),
                ],
              ),

              // Step 3: Company Details + T&C
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Company Details",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A0A5B)),
                  ),
                  const SizedBox(height: 15),
                  buildStyledTextField(companyNameController, "Company Name"),
                  buildStyledTextField(gstController, "GST Number"),
                  buildStyledTextField(panControllerCompany, "PAN Number"),
                  buildStyledTextField(shippingAddressController, "Shipping Address"),
                  const SizedBox(height: 15),

                  // Terms & Conditions
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: acceptedTerms,
                        onChanged: (val) async {
                          final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => TermsPage()));
                          if (result == true) {
                            setState(() {
                              acceptedTerms = true;
                            });
                          }
                        },
                        activeColor: const Color(0xFF1A0A5B),
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                                color: Colors.black87, fontSize: 14),
                            children: [
                              const TextSpan(text: "I agree to the "),
                              TextSpan(
                                  text: "Terms & Conditions",
                                  style: const TextStyle(
                                      color: Color(0xFF1A0A5B),
                                      decoration: TextDecoration.underline),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () async {
                                      final accepted = await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) => TermsPage()));
                                      if (accepted == true) {
                                        setState(() {
                                          acceptedTerms = true;
                                        });
                                      }
                                    }),
                              const TextSpan(text: " and "),
                              TextSpan(
                                  text: "Privacy Policy",
                                  style: const TextStyle(
                                      color: Color(0xFF1A0A5B),
                                      decoration: TextDecoration.underline),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () async {
                                      final accepted = await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (_) => TermsPage()));
                                      if (accepted == true) {
                                        setState(() {
                                          acceptedTerms = true;
                                        });
                                      }
                                    }),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ];

            return Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isLogin ? "Welcome Back!" : "New Seller Registration",
                          style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A0A5B)),
                        ),
                        IconButton(
                            icon: const Icon(Icons.close, color: Colors.grey),
                            onPressed: () => Navigator.pop(context)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    isLogin
                        ? loginPage
                        : Column(
                      children: [
                        // Step indicators
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            registerSteps.length,
                                (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: currentStep == index ? 18 : 12,
                              height: 12,
                              decoration: BoxDecoration(
                                  color: currentStep == index
                                      ? const Color(0xFF1A0A5B)
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(6)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        registerSteps[currentStep],
                        const SizedBox(height: 25),
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            if (currentStep > 0)
                              ElevatedButton(
                                onPressed: () =>
                                    setState(() => currentStep--),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey.shade400),
                                child: const Text("Back"),
                              ),
                            ElevatedButton(
                              onPressed: () {
                                if (currentStep <
                                    registerSteps.length - 1) {
                                  setState(() => currentStep++);
                                } else {
                                  if (!acceptedTerms) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                        content: Text(
                                            "You must accept Terms & Conditions and Privacy Policy to submit."),
                                        backgroundColor: Colors.red));
                                    return;
                                  }
                                  Navigator.pop(context);
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(const SnackBar(
                                      content: Text(
                                          "Seller Registered Successfully!")));
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => ProfilePage()),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(0xFF1A0A5B)),
                              child: Text(
                                  currentStep ==
                                      registerSteps.length - 1
                                      ? "Submit"
                                      : "Next",
                                  style:
                                  const TextStyle(color: Colors.white)),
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
                              style: TextStyle(color: Color(0xFF1A0A5B)),
                            ))
                      ],
                    )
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
  static Widget buildStyledTextField(TextEditingController controller, String label,
      {TextInputType? keyboardType}) {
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
              borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  static Widget buildStyledPasswordField(
      TextEditingController controller, String label) {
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
              borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
              borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}

// ---------------- TERMS & PRIVACY PAGE ----------------
class TermsPage extends StatefulWidget {
  @override
  _TermsPageState createState() => _TermsPageState();
}

class _TermsPageState extends State<TermsPage> {
  bool accepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms & Privacy"),
        backgroundColor: const Color(0xFF1A0A5B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: const [
                    Text(
                      "Terms and Conditions\n\n"
                          "1. You agree to follow our rules.\n"
                          "2. Content usage policies...\n\n"
                          "Privacy Policy\n\n"
                          "1. We respect your data...\n"
                          "2. Data usage policies...",
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Checkbox(
                    value: accepted,
                    onChanged: (value) => setState(() => accepted = value!)),
                const Expanded(child: Text("I have read and accept all terms.")),
              ],
            ),
            ElevatedButton(
              onPressed: accepted ? () => Navigator.pop(context, true) : null,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A0A5B)),
              child: const Text("Accept", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}