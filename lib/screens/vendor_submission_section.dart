import 'package:flutter/material.dart';

class PurchaseTableNew extends StatefulWidget {
  const PurchaseTableNew({super.key});

  @override
  State<PurchaseTableNew> createState() => _PurchaseTableNewState();
}

class _PurchaseTableNewState extends State<PurchaseTableNew> {
  String? _selectedResponseType = 'Link';
  String? _selectedValidPeriod = 'Hrs';
  final TextEditingController _mailController =
      TextEditingController(text: 'Ken@gmail.com');
  final TextEditingController _validPeriodController =
      TextEditingController(text: '48');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E), // dark background
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----- Response Type -----
            const Text(
              "Vendor Submission Settings",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Response Type",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 8),

            _buildRadioRow("None", _selectedResponseType, (value) {
              setState(() => _selectedResponseType = value);
            }),
            _buildRadioRow("OTP", _selectedResponseType, (value) {
              setState(() => _selectedResponseType = value);
            }),
            _buildRadioRow("Link", _selectedResponseType, (value) {
              setState(() => _selectedResponseType = value);
            }),

            const SizedBox(height: 10),
            if (_selectedResponseType == 'Link') ...[
              const Text(
                "Mail Id",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 4),
              TextField(
                controller: _mailController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF2A2A2A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  // Add field action
                },
                child: const Text(
                  "Add Field",
                  style: TextStyle(color: Colors.orange),
                ),
              ),
            ],

            const SizedBox(height: 20),

            // ----- Valid Period -----
            const Text(
              "Valid Period",
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 8),

            _buildRadioRow("Days", _selectedValidPeriod, (value) {
              setState(() => _selectedValidPeriod = value);
            }),
            _buildRadioRow("Hrs", _selectedValidPeriod, (value) {
              setState(() => _selectedValidPeriod = value);
            }),

            const SizedBox(height: 10),
            SizedBox(
              width: 80,
              child: TextField(
                controller: _validPeriodController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFF2A2A2A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioRow(
      String label, String? groupValue, ValueChanged<String?> onChanged) {
    return InkWell(
          onTap: () => onChanged(label), // Tap anywhere on label or radio
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: label,
          groupValue: groupValue,
          activeColor: Colors.orange,
          onChanged: onChanged,
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    ));
  }
}
