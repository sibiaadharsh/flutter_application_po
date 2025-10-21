import 'package:flutter/material.dart';

class PurchaseTable1 extends StatefulWidget {
  const PurchaseTable1({super.key});

  @override
  State<PurchaseTable1> createState() => _PurchaseTableState();
}

class _PurchaseTableState extends State<PurchaseTable1> {
  // Dropdown selection variables
  String selectedProject = 'M/s.Vijay Gowtham Engineering Works, Sipcot Industrial Area, IRUNGATTUKOTTAI, KANCHIPURAM - 602105';

  // Text controllers
  final TextEditingController emailController = TextEditingController(text: 'Kevin@gmail.com');
  final TextEditingController mobileController = TextEditingController(text: '65465654655');

  @override
  void dispose() {
    emailController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildDropDownSection(),
      ),
    );
  }

  Widget _buildDropDownSection() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        // Delivery Location Dropdown
        _buildDropDown(
          'Delivery Location',
          selectedProject,
          [
            'M/s.Vijay Gowtham Engineering Works, Sipcot Industrial Area, IRUNGATTUKOTTAI, KANCHIPURAM - 602105',
            'Building X Project'
          ],
          (val) {
            setState(() => selectedProject = val!);
          },
        ),
        const SizedBox(height: 16),

        // Email + Mobile
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                label: 'Email Address',
                controller: emailController,
                hint: 'Kevin@gmail.com',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTextField(
                label: 'Mobile Number',
                controller: mobileController,
                hint: '65465654655',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDropDown(String label, String selectedValue, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: selectedValue,
          isExpanded: true,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, maxLines:2, overflow: TextOverflow.ellipsis,),
          )).toList(),
          onChanged: onChanged,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({required String label, required TextEditingController controller, String? hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            border: const OutlineInputBorder(),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
        ),
      ],
    );
  }
}
