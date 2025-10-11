import 'package:flutter/material.dart';

class AddHirePilotForm extends StatefulWidget {
  const AddHirePilotForm({super.key});

  @override
  State<AddHirePilotForm> createState() => _AddHirePilotFormState();
}

class _AddHirePilotFormState extends State<AddHirePilotForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController pilotNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController licenseNumberController = TextEditingController();
  final TextEditingController skillsController = TextEditingController();
  final TextEditingController contactEmailController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();

  String employmentType = 'Full-time';
  String droneType = 'Quadcopter';

  @override
  void dispose() {
    pilotNameController.dispose();
    companyNameController.dispose();
    locationController.dispose();
    salaryController.dispose();
    experienceController.dispose();
    licenseNumberController.dispose();
    skillsController.dispose();
    contactEmailController.dispose();
    contactNumberController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilot hire post added successfully!')),
      );
      _formKey.currentState!.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Hire Pilot Post"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Pilot Name
              TextFormField(
                controller: pilotNameController,
                decoration: const InputDecoration(
                  labelText: 'Pilot Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter pilot name' : null,
              ),
              const SizedBox(height: 15),

              // Company Name
              TextFormField(
                controller: companyNameController,
                decoration: const InputDecoration(
                  labelText: 'Company / Organization Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.business),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter company name' : null,
              ),
              const SizedBox(height: 15),

              // Employment Type Dropdown
              DropdownButtonFormField<String>(
                value: employmentType,
                decoration: const InputDecoration(
                  labelText: 'Employment Type',
                  border: OutlineInputBorder(),
                ),
                items: ['Full-time', 'Part-time', 'Contract', 'Freelance']
                    .map(
                      (type) =>
                          DropdownMenuItem(value: type, child: Text(type)),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    employmentType = value!;
                  });
                },
              ),
              const SizedBox(height: 15),

              // Drone Type Dropdown
              DropdownButtonFormField<String>(
                value: droneType,
                decoration: const InputDecoration(
                  labelText: 'Drone Type',
                  border: OutlineInputBorder(),
                ),
                items: ['Quadcopter', 'Fixed-wing', 'Hybrid VTOL', 'Hexacopter']
                    .map(
                      (type) =>
                          DropdownMenuItem(value: type, child: Text(type)),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    droneType = value!;
                  });
                },
              ),
              const SizedBox(height: 15),

              // Location
              TextFormField(
                controller: locationController,
                decoration: const InputDecoration(
                  labelText: 'Job Location',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter job location' : null,
              ),
              const SizedBox(height: 15),

              // Salary / Pay
              TextFormField(
                controller: salaryController,
                decoration: const InputDecoration(
                  labelText: 'Pay Range (e.g. ₹30,000 - ₹60,000)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.currency_rupee),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter pay range' : null,
              ),
              const SizedBox(height: 15),

              // Experience
              TextFormField(
                controller: experienceController,
                decoration: const InputDecoration(
                  labelText: 'Experience Required (e.g. 2+ years)',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.timer),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please specify experience' : null,
              ),
              const SizedBox(height: 15),

              // License Number
              TextFormField(
                controller: licenseNumberController,
                decoration: const InputDecoration(
                  labelText: 'Drone License Number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.badge),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter license number' : null,
              ),
              const SizedBox(height: 15),

              // Skills
              TextFormField(
                controller: skillsController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText:
                      'Skills / Certifications (e.g. FPV, Mapping, etc.)',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter pilot skills' : null,
              ),
              const SizedBox(height: 15),

              // Contact Email
              TextFormField(
                controller: contactEmailController,
                decoration: const InputDecoration(
                  labelText: 'Contact Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) => value!.isEmpty
                    ? 'Please enter contact email'
                    : (!value.contains('@')
                          ? 'Enter a valid email address'
                          : null),
              ),
              const SizedBox(height: 15),

              // Contact Number
              TextFormField(
                controller: contactNumberController,
                decoration: const InputDecoration(
                  labelText: 'Contact Number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value!.length < 10 ? 'Enter valid 10-digit number' : null,
              ),
              const SizedBox(height: 25),

              // ✅ Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.upload_rounded, color: Colors.white),
                  label: const Text(
                    "Post Hire Pilot",
                    style: TextStyle(fontSize: 16, color: Colors.white),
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
