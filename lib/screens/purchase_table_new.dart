// // import 'package:flutter_application_po/widgets/fields/bottom_dropdown_email.dart';
// // import 'package:flutter_application_po/widgets/fields/bottom_dropdown_email.dart';
// // import 'package:flutter_application_po/screens/bottom_dropdown_email.dart';
// // import 'package:timelines_plus/timelines_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_po/screens/vendor_submission_section.dart';
// // import 'package:flutter_application_po/screens/bottom_dropdown_email.dart';
// // import '../screens/purchase_table_new.dart';
// // import '../screens/bottom_dropdown_email.dart';
// // import 'sidebar.dart'; // Make sure this exists and exports SideNavBar
// // import '../widgets/timeline_fields.dart';
// class PurchaseTablePage extends StatefulWidget {
//   const PurchaseTablePage({super.key});

//   @override
//   State<PurchaseTablePage> createState() => _PurchaseTablePageState();
// }

// class _PurchaseTablePageState extends State<PurchaseTablePage> {
//   String?  poMethod = 'Direct PO';
//   String? paymentTerm = 'Credit';
//   int creditDays = 4;
//   String poType = 'Material';
//   bool includeGst = true;
//   String selectedMaterial = 'Steel';
//   String selectedVendor = 'VIJAY GOWTHAM ENGINEERINGWOI';
//   String selectedProject = 'Building X Project';

//   final List<Map<String, String>> materials = [
//     {
//       'hsn': 'stl-001',
//       'brand': 'TATA',
//       'size': '8',
//       'grade': '500',
//       'steelType': 'Straight',
//       'type': 'Tendered',
//       'qty': '8.0',
//       'price': '51,150.00',
//       'total': '4,09,200.00',
//     },
//     {
//       'hsn': 'stl-002',
//       'brand': 'TATA',
//       'size': '10',
//       'grade': '550',
//       'steelType': 'Bend rod',
//       'type': 'Tendered',
//       'qty': '4.0',
//       'price': '46,650.00',
//       'total': '1,98,600.00',
//     }
//   ];

//   final List<Map<String, String>> terms = [
//     {'term': 'Price', 'condition': 'Including of all taxes & duties'},
//     {'term': 'Transport', 'condition': 'Including cost of above prices'},
//     {'term': 'Delivery Period', 'condition': 'Immediate Delivery at site'},
//     {'term': 'Payment Terms', 'condition': '12 days'},
//     {'term': 'Other', 'condition': '0% TAX'},
//   ];
//   final String mainAddress =
//       'M/s.Vijay Gowtham Engineering Works,\n'
//       'Sipcot Industrial Area,\n'
//       'IRUNGATTUKOTTAI, KANCHIPURAM - 602105';

//       String? _selectedResponseType = 'Link';
// String? _selectedValidPeriod = 'Hrs';
// final TextEditingController _mailController =
//     TextEditingController(text: 'Ken@gmail.com');
// final TextEditingController _validPeriodController =
//     TextEditingController(text: '48');

//   // Default is null; will set in initState
//   String? selectedDeliveryLocation;

//   // Delivery locations list
//   final List<String> deliveryLocations = [
//     'Warehouse 1 - Main Street',
//     'Warehouse 2 - Industrial Area',
//     'Warehouse 3 - City Outskirts',
//   ];

//   @override
//   void initState() {
//     super.initState();

//     // Ensure main address is included in list
//     if (!deliveryLocations.contains(mainAddress)) {
//       deliveryLocations.insert(0, mainAddress);
//     }

//     // Set default selection to main address
//     selectedDeliveryLocation = mainAddress;
//   }

// Widget _buildDeliveryLocationDropdown() {
//   // String? _selectedOption;
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       DropdownButtonFormField<String>(
//         value: selectedDeliveryLocation,
//         isExpanded: true,
//         decoration: const InputDecoration(
//           labelText: 'Delivery Location',
//           border: OutlineInputBorder(),
//           contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
//         ),
//         items: deliveryLocations.map((location) {
//           return DropdownMenuItem<String>(
//             value: location,
//             child: SizedBox(
//               width: double.infinity,
//               child: Text(
//                 location,
//                 softWrap: true,
//                 maxLines: 3,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(fontSize: 14),
//               ),
//             ),
//           );
//         }).toList(),
//         onChanged: (newValue) {
//           setState(() {
//             selectedDeliveryLocation = newValue;
//           });
//         },
//       ),
//       const SizedBox(height: 12),
//       Row(
//         children: [
//           Expanded(
//             child: TextFormField(
//               decoration: const InputDecoration(
//                 labelText: 'Email Address',
//                 border: OutlineInputBorder(),
//                 contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: TextFormField(
//               keyboardType: TextInputType.phone,
//               decoration: const InputDecoration(
//                 labelText: 'Mobile Number',
//                 border: OutlineInputBorder(),
//                 contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//               ),
//             ),
//           ),
//                     const SizedBox(width: 12),
//                     Expanded(
//         flex: 1,
//         child: _buildVendorSubmissionSettings(),
//       ),
//     ],
//     )]);
// }
// Widget _buildVendorSubmissionSettings() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       const Text(
//         "Vendor Submission Settings",
//         style: TextStyle(
//             color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
//       ),
//       const SizedBox(height: 10),
//       const Text(
//         "Response Type",
//         style: TextStyle(color: Colors.grey, fontSize: 14),
//       ),
//       const SizedBox(height: 8),

//       _buildRadioRow("None", _selectedResponseType, (value) {
//         setState(() => _selectedResponseType = value);
//       }),
//       _buildRadioRow("OTP", _selectedResponseType, (value) {
//         setState(() => _selectedResponseType = value);
//       }),
//       _buildRadioRow("Link", _selectedResponseType, (value) {
//         setState(() => _selectedResponseType = value);
//       }),

//       const SizedBox(height: 10),
//       if (_selectedResponseType == 'Link') ...[
//         const Text(
//           "Mail Id",
//           style: TextStyle(color: Colors.grey, fontSize: 14),
//         ),
//         const SizedBox(height: 4),
//         TextField(
//           controller: _mailController,
//           style: const TextStyle(color: Colors.white),
//           decoration: InputDecoration(
//             filled: true,
//             fillColor: const Color(0xFF2A2A2A),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),
//         ),
//         TextButton(
//           onPressed: () {
//             // Add field action
//           },
//           child: const Text(
//             "Add Field",
//             style: TextStyle(color: Colors.orange),
//           ),
//         ),
//       ],

//       const SizedBox(height: 20),
//       const Text(
//         "Valid Period",
//         style: TextStyle(color: Colors.grey, fontSize: 14),
//       ),
//       const SizedBox(height: 8),

//       _buildRadioRow("Days", _selectedValidPeriod, (value) {
//         setState(() => _selectedValidPeriod = value);
//       }),
//       _buildRadioRow("Hrs", _selectedValidPeriod, (value) {
//         setState(() => _selectedValidPeriod = value);
//       }),

//       const SizedBox(height: 10),
//       SizedBox(
//         width: 80,
//         child: TextField(
//           controller: _validPeriodController,
//           keyboardType: TextInputType.number,
//           style: const TextStyle(color: Colors.white),
//           decoration: InputDecoration(
//             filled: true,
//             fillColor: const Color(0xFF2A2A2A),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(4),
//             ),
//           ),
//         ),
//       ),
//     ],
//   );
// }

// Widget _buildRadioRow(
//     String label, String? groupValue, ValueChanged<String?> onChanged) {
//   return Row(
//     children: [
//       Radio<String>(
//         value: label,
//         groupValue: groupValue,
//         activeColor: Colors.orange,
//         onChanged: onChanged,
//       ),
//       Text(
//         label,
//         style: const TextStyle(color: Colors.white),
//       ),
//     ],
//   );
// }
//                     //the below code for adding vendor submission -group -radio button works fine ,commenting it out for now for upated labels, fill coor, 
//                     //mouse actions
//     /*
//     Column(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: <Widget>[
//         Radio<String>(
//           value: 'option1', // Unique value for this radio button
//           groupValue: _selectedOption, // The currently selected value
//           onChanged: (String? value) {
//             setState(() {
//               _selectedOption = value; // Update the selected value
//             });
//           },
//         ),
//         Text('Option 1'), // Label for the radio button
//         Radio<String>(
//           value: 'option2',
//           groupValue: _selectedOption,
//           onChanged: (String? value) {
//             setState(() {
//               _selectedOption = value;
//             });
//           },
//         ),
//         Text('Option 2'),
//         Radio<String>(
//           value: 'Link',
//           activeColor: const Color.fromARGB(255, 244, 240, 234),
//           groupValue: _selectedOption,
//           onChanged: (String? value) {
//             setState(() {
//               _selectedOption = value;
//             });
//           },
//         ),
//         Text('Option 3'),
//         // Add more Radio widgets as needed
//       ],
//     )
//     */
// }




//   double getTotalPrice() => 607800;
//   double getGst() => 109404;
//   double getGrandTotal() => getTotalPrice() + getGst();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Row(
//         children: <Widget>[
//           // Left sidebar
          

//           // Main content area
//           Expanded(
//             flex: 5,
//             child: Column(
//               children: [
//                 AppBar(
//                   title: const Text('Create Purchase Order'),
//                   backgroundColor: Colors.black,
//                   foregroundColor: Colors.white,
//                   elevation: 0,
//                 ),
//                 Expanded(
//                   child: Container(
//                     padding: const EdgeInsets.all(10),
//                     margin: const EdgeInsets.all(10),
//                     decoration: BoxDecoration(
//                       color: const Color.fromARGB(255, 63, 58, 58),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20),
//                       child: ListView(
//                         children: [
//                           _buildPoMethod(),
//                           const SizedBox(height: 10),
//                           _buildDropdownRow(),
//                           const SizedBox(height: 10),
//                           _buildPaymentTerms(),
//                           const Divider(color: Colors.white24),
//                           _buildPoType(),
//                           const SizedBox(height: 10),
//                           _buildMaterialSection(),
//                           const SizedBox(height: 20),
//                           _buildMaterialTable(),
//                           const SizedBox(height: 20),
//                           _buildTotalsSection(),
//                           const SizedBox(height: 20),
//                           _buildTermsTableSection(),
//                           const SizedBox(height: 20),
//                           _buildDeliveryLocationDropdown(),

//                           // const SizedBox(height: 20),
//                           // _buildTimeline(),
//                           // const SizedBox(height:20),
//                           // _buildDropDownSection(),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const PurchaseTableNew(),
//         ],
//       ),
//     );
//   }

//   // All widgets below (same as your code except _buildTermsTableSection instead of ListTiles)
//   Widget _buildPoMethod() {
//     return Row(
//       children: [
//         _buildRadio('Direct PO', poMethod, (val) => setState(() => poMethod = val!)),
//         const SizedBox(width: 10),
//         _buildRadio('Quotation-based PO', poMethod, (val) => setState(() => poMethod = val!)),
//       ],
//     );
//   }

//   Widget _buildDropdownRow() {
//     return Row(
//       children: [
//         _buildDropdown('Choose Project', selectedProject, ['Building X Project'], (val) {
//           setState(() => selectedProject = val!);
//         }),
//         const SizedBox(width: 20),
//         _buildDropdown('Choose Vendor', selectedVendor, ['VIJAY GOWTHAM ENGINEERINGWOI'], (val) {
//           setState(() => selectedVendor = val!);
//         }),
//       ],
//     );
//   }

//   Widget _buildPaymentTerms() {
//     return Row(
//       children: [
//         _buildRadio('Immediate', paymentTerm, (val) => setState(() => paymentTerm = val!)),
//         const SizedBox(width: 10),
//         _buildRadio('Credit', paymentTerm, (val) => setState(() => paymentTerm = val!)),
//         if (paymentTerm == 'Credit') ...[
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 50,
//             child: TextFormField(
//               initialValue: '$creditDays',
//               style: const TextStyle(color: Colors.white),
//               decoration: const InputDecoration(
//                 labelText: 'Days',
//                 labelStyle: TextStyle(color: Colors.grey),
//               ),
//               onChanged: (val) => setState(() => creditDays = int.tryParse(val) ?? 0),
//             ),
//           ),
//         ]
//       ],
//     );
//   }

//   Widget _buildPoType() {
//     return Row(
//       children: [
//         _buildRadio('Material', poType, (val) => setState(() => poType = val!)),
//         _buildRadio('Machineries', poType, (val) => setState(() => poType = val!)),
//         _buildRadio('Others', poType, (val) => setState(() => poType = val!)),
//       ],
//     );
//   }

//   Widget _buildMaterialSection() {
//     return Row(
//       children: [
//         _buildDropdown('Choose Material', selectedMaterial, ['Steel'], (val) {
//           setState(() => selectedMaterial = val!);
//         }),
//         const SizedBox(width: 20),
//         Checkbox(
//           value: includeGst,
//           onChanged: (val) => setState(() => includeGst = val!),
//           activeColor: Colors.orange,
//         ),
//         const Text('Include GST', style: TextStyle(color: Colors.white)),
//         const Spacer(),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.orange,
//             foregroundColor: Colors.white,
//           ),
//           onPressed: () {},
//           child: const Text('Add Material'),
//         )
//       ],
//     );
//   }

//   Widget _buildMaterialTable() {
//     return DataTable(
//       headingRowColor: WidgetStateProperty.all(Colors.grey.shade900),
//       dataRowColor: WidgetStateProperty.all(Colors.grey.shade800),
//       columnSpacing: 12,
//       columns: const [
//         DataColumn(label: Text('HSN or SCH Number', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Brand', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Size (mm)', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Grade', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Steel Type', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Tendered Type', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Qty (Tons)', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Per Ton (₹)', style: TextStyle(color: Colors.white))),
//         DataColumn(label: Text('Total (₹)', style: TextStyle(color: Colors.white))),
//       ],
//       rows: materials.map((m) {
//         return DataRow(cells: [
//           DataCell(Text(m['hsn']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['brand']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['size']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['grade']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['steelType']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['type']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['qty']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['price']!, style: const TextStyle(color: Colors.white))),
//           DataCell(Text(m['total']!, style: const TextStyle(color: Colors.white))),
//         ]);
//       }).toList(),
//     );
//   }

//   Widget _buildTotalsSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.end,
//       children: [
//         Text('Total: ₹${getTotalPrice().toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)),
//         Text('GST 18%: ₹${getGst().toStringAsFixed(2)}', style: const TextStyle(color: Colors.white)),
//         Text('Grand Total: ₹${getGrandTotal().toStringAsFixed(2)}', style: const TextStyle(
//           color: Colors.orangeAccent,
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//         )),
//       ],
//     );
//   }

//  Widget _buildTermsTableSection() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       const Divider(color: Colors.white24),
//       Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           const Text(
//             'Terms and Conditions:',
//             style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.orange,
//               foregroundColor: Colors.white,
//             ),
//             onPressed: () {
//               // TODO: Add logic to add material
//             },
//             child: const Text('Add Material'),
//           ),
//         ],
//       ),
//       const SizedBox(height: 10),
//       DataTable(
//         headingRowColor: WidgetStateProperty.all(Colors.grey.shade900),
//         dataRowColor: WidgetStateProperty.all(Colors.grey.shade800),
//         columns: const [
//           DataColumn(label: Text('Term', style: TextStyle(color: Colors.white))),
//           DataColumn(label: Text('Condition', style: TextStyle(color: Colors.white))),
//         ],
//         rows: terms.map((t) {
//           return DataRow(cells: [
//             DataCell(Text(t['term']!, style: const TextStyle(color: Colors.white))),
//             DataCell(Text(t['condition']!, style: const TextStyle(color: Colors.white))),
//           ]);
//         }).toList(),
//       ),
//     ],
//   );
// }


//   Widget _buildRadio(String label, String groupValue, Function(String?) onChanged) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Radio<String>(
//           value: label,
//           groupValue: groupValue,
//           onChanged: onChanged,
//           activeColor: Colors.orange,
//         ),
//         Text(label, style: const TextStyle(color: Colors.white)),
//       ],
//     );
//   }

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
//         onChanged: onChanged,
//       ),
//     );
        
//   }
  
//   //three line drpd own -selected  value 
// //   Widget _buildDeliveryLocationDropdown() {
// //   return DropdownButtonFormField<String>(
// //     value: selectedDeliveryLocation,
// //     isExpanded: true, // Ensures full width
// //     items: deliveryLocations.map((location) {
// //       return DropdownMenuItem(
// //         value: location,
// //         child: SizedBox(
// //           width: double.infinity,
// //           child: Text(
// //             location,
// //             softWrap: true,
// //             maxLines: 3, // Allow up to 3 lines
// //             overflow: TextOverflow.ellipsis,
// //           ),
// //         ),
// //       );
// //     }).toList(),
// //     onChanged: (newValue) {
// //       setState(() {
// //         selectedDeliveryLocation = newValue;
// //       });
// //     },
// //     decoration: const InputDecoration(
// //       labelText: 'Delivery Location',
// //       border: OutlineInputBorder(),
// //       contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //     ),
// //   );
// // }
// // }
// // Widget _buildTimeline() {
// //   return Container(
// //     width: double.infinity,
// //     decoration: BoxDecoration(
// //       color: Colors.black,
// //       borderRadius: BorderRadius.circular(8),
// //     ),
// //     padding: const EdgeInsets.all(16),
// //     child: Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         const Row(
// //           children: [
// //             Icon(Icons.lock, color: Colors.white, size: 18),
// //             SizedBox(width: 8),
// //             Text(
// //               "Progress Status",
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //             Spacer(),
// //             Icon(Icons.close, color: Colors.white),
// //           ],
// //         ),
// //         const SizedBox(height: 16),
// //         SizedBox(
// //           height: 300, // or make it scrollable with SingleChildScrollView
// //           child: Timeline.tileBuilder(
// //             builder: TimelineTileBuilder.connected(
// //               itemCount: progressItems.length,
// //               contentsBuilder: (context, index) {
// //                 final item = progressItems[index];
// //                 return Padding(
// //                   padding: const EdgeInsets.only(left: 8.0, bottom: 24),
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(item.title,
// //                           style: const TextStyle(
// //                               color: Colors.white,
// //                               fontWeight: FontWeight.w600)),
// //                       const SizedBox(height: 4),
// //                       Text(item.date,
// //                           style: const TextStyle(
// //                               color: Colors.white60, fontSize: 12)),
// //                     ],
// //                   ),
// //                 );
// //               },
// //               indicatorBuilder: (context, index) {
// //                 return const DotIndicator(
// //                   size: 20,
// //                   color: Colors.green,
// //                   child: Icon(Icons.check, color: Colors.white, size: 12),
// //                 );
// //               },
// //               connectorBuilder: (context, index, type) {
// //                 return const SolidLineConnector(color: Colors.green);
// //               },
// //             ),
// //           ),
// //         ),
// //       ],
// //     ),
// //   );
  
// // }
// //dop down section -executed 
// //   Widget _buildDropDownSection() {
// //   return Column(
// //     crossAxisAlignment: CrossAxisAlignment.start,
// //     children: [
// //       // Delivery Location Dropdown
// //       _buildDropDown(
// //         'Delivery Location',
// //         selectedProject1,
// //         ['M/s.Vijay Gowtham Engineering Works, Sipcot Industrial Area, IRUNGATTUKOTTAI, KANCHIPURAM - 602105'],
// //         (val) {
// //           setState(() => selectedProject = val!);
// //         },
// //       ),
// //       const SizedBox(height: 16),

// //       // Email and Mobile fields in one row
// //       Row(
// //         children: [
// //           Expanded(
// //             child: _buildTextField(
// //               label: 'Email Address',
// //               controller: emailcontroller, 
// //               hint: 'Kevin@gmail.com',
// //             ),
// //           ),
// //           const SizedBox(width: 16),
// //           Expanded(
// //             child: _buildTextField(
// //               label: 'Mobile Number',
// //               controller: mobileController,
// //               hint: '65465654655',
// //             ),
// //           ),
// //         ],
// //       ),
// //     ],
// //   );
// // }

// // // Helper for dropdown
// // Widget _buildDropDown(String label, String selectedValue, List<String> items, ValueChanged<String?> onChanged) {
// //   return Column(
// //     crossAxisAlignment: CrossAxisAlignment.start,
// //     children: [
// //       Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
// //       const SizedBox(height: 4),
// //       DropdownButtonFormField<String>(
// //         value: selectedValue,
// //         items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
// //         onChanged: onChanged,
// //         decoration: InputDecoration(
// //           border: OutlineInputBorder(),
// //           contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //         ),
// //       ),
// //     ],
// //   );
// // }

// // // Helper for text field
// // Widget _buildTextField({required String label, required TextEditingController controller, String? hint}) {
// //   return Column(
// //     crossAxisAlignment: CrossAxisAlignment.start,
// //     children: [
// //       Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
// //       const SizedBox(height: 4),
// //       TextField(
// //         controller: controller,
// //         decoration: InputDecoration(
// //           hintText: hint,
// //           border: OutlineInputBorder(),
// //           contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //         ),
// //       ),
// //     ],
// //   );
// // }
