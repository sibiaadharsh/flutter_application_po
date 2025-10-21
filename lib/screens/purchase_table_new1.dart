  import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

  class PurchaseTablePage extends StatefulWidget {
    const PurchaseTablePage({super.key});
    

    @override
    State<PurchaseTablePage> createState() => _PurchaseTablePageState();
    
  }

  class _PurchaseTablePageState extends State<PurchaseTablePage> {
    // --- form state ---
    String? poMethod = ' Value ';
    String? paymentTerm = 'Credit';
    int creditDays = 4;
    String poType = 'Material';
    bool includeGst = true;
    String selectedMaterial = 'Steel';
    String selectedVendor = 'VIJAY GOWTHAM ENGINEERINGWOI';
    String selectedProject = 'Building X Project';
    bool _isDarkMode = false;


    final List<Map<String, String>> materials = [
      {
        'hsn': 'stl-001',
        'brand': 'TATA',
        'size': '8',
        'grade': '500',
        'steelType': 'Straight',
        'type': 'Tendered',
        'qty': '8.0',
        'price': '51,150.00',
        'total': '4,09,200.00',
      },
      {
        'hsn': 'stl-002',
        'brand': 'TATA',
        'size': '10',
        'grade': '550',
        'steelType': 'Bend rod',
        'type': 'Tendered',
        'qty': '4.0',
        'price': '46,650.00',
        'total': '1,98,600.00',
      }
    ];

    final List<Map<String, String>> terms = [
      {'term': 'Price', 'condition': 'Including of all taxes & duties'},
      {'term': 'Transport', 'condition': 'Including cost of above prices'},
      {'term': 'Delivery Period', 'condition': 'Immediate Delivery at site'},
      {'term': 'Payment Terms', 'condition': '12 days'},
      {'term': 'Other', 'condition': '0% TAX'},
    ];

    final String mainAddress =
        'M/s.Vijay Gowtham Engineering Works,\nSipcot Industrial Area,\nIRUNGATTUKOTTAI, KANCHIPURAM - 602105';

    // vendor submission controls
    String? _selectedResponseType = 'Link';
    String? _selectedValidPeriod = 'Hrs';
    final TextEditingController _mailController =
        TextEditingController(text: 'Ken@gmail.com');
    final TextEditingController _validPeriodController =
        TextEditingController(text: '48');

    // delivery location list & selection
    String? selectedDeliveryLocation;
    final List<String> deliveryLocations = [
      'Warehouse 1 - Main Street',
      'Warehouse 2 - Industrial Area',
      'Warehouse 3 - City Outskirts',
    ];

    @override
    void initState() {
      super.initState();
      if (!deliveryLocations.contains(mainAddress)) {
        deliveryLocations.insert(0, mainAddress);
      }
      selectedDeliveryLocation = mainAddress;
    }

    // --- Combined delivery + vendor section (this replaces the old single-column function) ---
    Widget _buildDeliveryLocationDropdown() {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT: Delivery location + email/mobile inputs
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedDeliveryLocation,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Delivery Location',
                    border: OutlineInputBorder(),
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                  ),
                  items: deliveryLocations.map((location) {
                    return DropdownMenuItem<String>(
                      value: location,
                      child: SizedBox(
                        width: double.infinity,
                        child: Text(
                          location,
                          softWrap: true,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14, color: Colors.white),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedDeliveryLocation = newValue;
                    });
                  },
                  dropdownColor: const Color(0xFF2A2A2A),
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Email Address',
                          border: OutlineInputBorder(),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Mobile Number',
                          border: OutlineInputBorder(),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 24),

          // RIGHT: Vendor Submission Settings
          Expanded(
            flex: 1,
            child: SingleChildScrollView(
              child: _buildVendorSubmissionSettings(),
            ),
          ),
        ],
      );
    }

    Widget _buildVendorSubmissionSettings() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Vendor Submission Settings",
            style: TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            "Response Type",
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 8),
          _buildVendorRadioRow("None", _selectedResponseType, (value) {
            setState(() => _selectedResponseType = value);
          }),
          _buildVendorRadioRow("OTP", _selectedResponseType, (value) {
            setState(() => _selectedResponseType = value);
          }),
          _buildVendorRadioRow("Link", _selectedResponseType, (value) {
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
          Column(
            children: [
              const Text(
                "Valid Period",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildVendorRadioRow("Days", _selectedValidPeriod, (value) {
            setState(() => _selectedValidPeriod = value);
          }),
          _buildVendorRadioRow("Hrs", _selectedValidPeriod, (value) {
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
      );
    }

    Widget _buildVendorRadioRow(
        String label, String? groupValue, ValueChanged<String?> onChanged) {
      return InkWell(
            onTap: () => onChanged(label), // Clicking label also selects radio
    child: Row(
      mainAxisSize: MainAxisSize.min,
        children: [
          Radio<String>(
            value: label,
            groupValue: groupValue,
            activeColor: Colors.orange,
            onChanged: onChanged,
          ),
          Text(label, style: const TextStyle(color: Colors.white)),
        ],
      ));
    }

    // --- rest of your original helpers (adjusted minor types) ---
    double getTotalPrice() => 607800;
    double getGst() => 109404;
    double getGrandTotal() => getTotalPrice() + getGst();

    @override
    Widget build(BuildContext context) {
      return Scaffold(
      backgroundColor: _isDarkMode ? Colors.black : Colors.white,
        body: Row(
          children: <Widget>[
            // Main content area (takes full width now; remove the old PurchaseTableNew widget)
            Expanded(
              flex: 5,
              child: Column(
                children: [
                  AppBar(
                    title: const Text('Create Purchase Order'),
                    backgroundColor: _isDarkMode ? Colors.black : Colors.white,
                  foregroundColor: _isDarkMode ? Colors.white : Colors.black,
                    elevation: 0,
                    
                    actions: [
                    IconButton(
                      icon: const Icon(Icons.help_outline),
                      onPressed: () {},
                      tooltip: 'Help',
                    ),
                    IconButton(
                      icon: Icon(
                        _isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      ),
                      onPressed: () {
                        setState(() {
                          _isDarkMode = !_isDarkMode;
                        });
                      },
                      tooltip: _isDarkMode
                          ? 'Switch to Light Mode'
                          : 'Switch to Dark Mode',
                    ),
                    IconButton(
                      icon: const Icon(Icons.account_circle),
                      onPressed: () {},
                      tooltip: 'Account',
                    ),
                  ],
                ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 63, 58, 58),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: ListView(
                          children: [
                            _buildPoMethod(),
                            const SizedBox(height: 10),
                            // _buildRadio1(String? label, String? groupValue, ValueChanged<String?> onChanged),
                            _buildDropdownRow(),
                            const SizedBox(height: 10),
                            _buildPaymentTerms(),
                            const Divider(color: Colors.white24),
                            _buildPoType(),
                            const SizedBox(height: 10),
                            _buildMaterialSection(),
                            const SizedBox(height: 20),
                            _buildMaterialTable(),
                            const SizedBox(height: 20),
                            _buildTotalsSection(),
                            const SizedBox(height: 20),
                            _buildTermsTableSection(),
                            const SizedBox(height: 20),
                            _buildDeliveryLocationDropdown(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // --- other UI helpers (kept names you used) ---
Widget _buildPoMethod() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Choose PO',
        style: TextStyle(
          fontSize: 16,
          color: Color.fromARGB(173, 173, 173, 173), //#ADADAD -hexadecimal -173,173,173 
        ),
      ),
      const SizedBox(height: 8),

      // Radio options in one horizontal row
      Row(
        children: [
          _buildRadio('Direct PO', poMethod, (val) => setState(() => poMethod = val)),
          const SizedBox(width: 15),
          _buildRadio('Quotation-based PO', poMethod, (val) => setState(() => poMethod = val)),
        ],
      ),
    ],
  );
}
Widget _buildDropdownRow() {
  return Row(
    children: [
      Expanded(
        child: _buildDropdown(
          'Choose Project',
          selectedProject,
          ['Building X Project', 'xyz construction'],
          (val) {
            setState(() => selectedProject = val!);
          },
        ),
      ),
      const SizedBox(width: 20),
      Expanded(
        child: _buildDropdown(
          'Choose Vendor',
          selectedVendor,
          ['VIJAY GOWTHAM ENGINEERINGWOI', 'cretr'],
          (val) {
            setState(() => selectedVendor = val!);
          },
        ),
      ),
    ],
  );
}



  Widget _buildRadio(String label, String? groupValue, ValueChanged<String?> onChanged) {
    return InkWell(
      onTap: () => onChanged(label), // tap anywhere in row
      child: Row(
        mainAxisSize: MainAxisSize.min, // keeps radios tight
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
      ),
    );
  }

Widget _buildDropdown(
  String label,
  String? selectedValue,
  List<String> options,
  ValueChanged<String?> onChanged,
) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: selectedValue,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          isExpanded: false,
          items: options.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    ),
  );
}

    Widget _buildPaymentTerms() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Payment Term',
          style: TextStyle(color: const Color.fromARGB(173, 173, 173, 173)),),
          Row(
            children: [
              _buildRadio('Immediate', paymentTerm, (val) => setState(() => paymentTerm = val)),
              const SizedBox(width: 10),
              _buildRadio('Credit', paymentTerm, (val) => setState(() => paymentTerm = val)),
              if (paymentTerm == 'Credit') ...[
                const SizedBox(width: 10),
                SizedBox(
                  width: 50,
                  child: TextFormField(
                    initialValue: '$creditDays',
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Days',
                      labelStyle: TextStyle(color: Colors.grey),
                    ),
                    onChanged: (val) => setState(() => creditDays = int.tryParse(val) ?? 0),
                  ),
                ),
              ]
            ],
          ),
        ],
      );
    }

    Widget _buildPoType() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('PO Type',
          style: TextStyle(color: const Color.fromARGB(173 , 173, 173, 173)),),

          SizedBox(height:10),
          Row(
            children: [
              _buildRadio('Material', poType, (val) => setState(() => poType = val!)),
              _buildRadio('Machineries', poType, (val) => setState(() => poType = val!)),
              _buildRadio('Others', poType, (val) => setState(() => poType = val!)),
            ],
          )
         
        ],
      );
    }

    Widget _buildMaterialSection() {
  return Row(
    children: [
      // Choose Material Dropdown
      Expanded(
        flex: 2,
        child: _buildDropdown(
          'Choose Material',
          selectedMaterial,
          ['Steel','Iron','Wood'],
          (val) {
            setState(() => selectedMaterial = val!);
          },
        ),
      ),

      const SizedBox(width: 20),

      // Include GST (checkbox + label)
      InkWell(
        onTap: () {
          setState(() => includeGst = !includeGst);
        },
        child: Row(
          children: [
            Checkbox(
              value: includeGst,
              onChanged: (val) =>
                  setState(() => includeGst = val ?? true),
              activeColor: Colors.orange,
            ),
            const Text(
              'Include GST',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),

      const Spacer(),

      // Add Material Button
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          // Your add material logic
        },
        child: const Text('Add Material'),
      ),
    ],
  );
}


int? _sortColumnIndex;
bool _sortAscending = true;

Widget _buildMaterialTable() {
  return DataTable(
    sortColumnIndex: _sortColumnIndex,
    sortAscending: _sortAscending,
    dataRowColor: WidgetStateProperty.all(Colors.grey.shade900),
    dividerThickness: 0, // no row borders
    columnSpacing: 16,
    columns: [
      DataColumn(
        label: Row(
          children: [
            const Text(
              'HSN or SCH Number',
              style: TextStyle(color: Colors.white),
            ),
            //extra sort icon button for reuse- 
            // if (_sortColumnIndex == 0)
            //   Icon(
            //     _sortAscending ? Icons.arrow_drop_up : Icons.arrow_drop_down,
            //     color: Colors.white,
            //   ),
          ],
        ),
        onSort: (columnIndex, ascending) {
          setState(() {
            _sortColumnIndex = columnIndex;
            _sortAscending = ascending;
            materials.sort((a, b) {
              return ascending
                  ? a['hsn']!.compareTo(b['hsn']!)
                  : b['hsn']!.compareTo(a['hsn']!);
            });
          });
        },
      ),
      const DataColumn(label: Text('Brand', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Size (mm)', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Grade', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Steel Type', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Tendered Type', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Qty (Tons)', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Per Ton (₹)', style: TextStyle(color: Colors.white))),
      const DataColumn(label: Text('Total (₹)', style: TextStyle(color: Colors.white))),
    ],
    rows: materials.map((m) {
      return DataRow(
        cells: [
          DataCell(Text(m['hsn']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['brand']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['size']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['grade']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['steelType']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['type']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['qty']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['price']!, style: const TextStyle(color: Colors.white))),
          DataCell(Text(m['total']!, style: const TextStyle(color: Colors.white))),
        ],
      );
    }).toList(),
  );
}


    Widget _buildTotalsSection() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('Total: ₹${getTotalPrice().toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)),
          Text('GST 18%: ₹${getGst().toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)),
          Text('Grand Total: ₹${getGrandTotal().toStringAsFixed(2)}', style: const TextStyle(
            color: Colors.orangeAccent,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          )),
        ],
      );
    }
int? _sortColumnIndex1;
final bool _sortAscending1 = true;

Widget _buildTermsTableSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Divider(color: Colors.white24),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Terms and Conditions:',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: const Text('Add T&C'),
          ),
        ],
      ),
      const SizedBox(height: 10),
      DataTable(
        sortColumnIndex: _sortColumnIndex,
        sortAscending: _sortAscending,
        headingRowColor: WidgetStateProperty.all(Colors.transparent),
        dataRowColor: WidgetStateProperty.all(Colors.grey.shade900),
        dividerThickness: 0,
        columnSpacing: 16,
        columns: [
          DataColumn(
            label: Row(
              children: [
                const Text('Terms', style: TextStyle(color: Colors.white)),
                if (_sortColumnIndex1 == 0)
                  Icon(
                    _sortAscending1 ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    color: Colors.white,
                    size: 20,
                  ),
              ],
            ),
            onSort: (columnIndex, ascending) {
              setState(() {
                _sortColumnIndex = columnIndex;
                _sortAscending = ascending;
                terms.sort((a, b) {
                  return ascending
                      ? a['term']!.compareTo(b['term']!)
                      : b['term']!.compareTo(a['term']!);
                });
              });
            },
          ),
          const DataColumn(
            label: Text('Conditions', style: TextStyle(color: Colors.white)),
          ),
        ],
        rows: terms.map((t) {
          return DataRow(
            cells: [
              DataCell(Text(t['term']!, style: const TextStyle(color: Colors.white))),
              DataCell(Text(t['condition']!, style: const TextStyle(color: Colors.white))),
            ],
          );
        }).toList(),
      ),
    ],
  );
}


  

  //   Widget _buildDropdown(String label, String currentValue, List<String> options, Function(String?) onChanged) {
  //     return Expanded(
  //       child: DropdownButtonFormField<String>(
  //         dropdownColor: Colors.grey.shade900,
  //         value: currentValue,
  //         decoration: InputDecoration(
  //           labelText: label,
  //           labelStyle: const TextStyle(color: Colors.grey),
  //           enabledBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.white24)),
  //           focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Colors.orange)),
  //         ),
  //         iconEnabledColor: Colors.white,
  //         style: const TextStyle(color: Colors.white),
  //         items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
  //         onChanged: (v) => onChanged(v),
  //       ),
  //     );
  //   }
  // }
  }