import 'package:flutter/material.dart';
import 'package:flutter_application_po/widgets/purchase_order_table.dart';
// import 'purchase_order_table.dart';

class PurchaseOrderForm extends StatefulWidget {
  const PurchaseOrderForm({super.key});

  @override
  State<PurchaseOrderForm> createState() => _PurchaseOrderFormState();
}

class _PurchaseOrderFormState extends State<PurchaseOrderForm> {
  bool isDirectPO = true;
  bool isQuotationBasedPO = false;
  bool isMaterial = true;
  bool isMachineries = false;
  bool isOthers = false;
  String selectedProject = 'Bakery 5 Project';
  String selectedVendor = 'VIJAY CONSTRUMAX ENGINEERING(VCE)';
  String selectedPaymentTerm = 'Immediate';
  String selectedMaterial = 'Steel';
  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order Type Selection
          _buildSectionTitle('Order Type'),
          Row(
            children: [
              _buildRadioOption('Direct PO', isDirectPO, (val) {
                setState(() {
                  isDirectPO = true;
                  isQuotationBasedPO = false;
                });
              }),
              const SizedBox(width: 20),
              _buildRadioOption('Quotation-based PO', isQuotationBasedPO, (val) {
                setState(() {
                  isDirectPO = false;
                  isQuotationBasedPO = true;
                });
              }),
            ],
          ),
          const SizedBox(height: 20),
          
          // Project and Vendor Selection
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Choose Project', style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedProject,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedProject = newValue!;
                            });
                          },
                          items: <String>['Bakery 5 Project', 'Office Building', 'Warehouse Expansion']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Choose Vendor', style: TextStyle(fontSize: 14)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedVendor,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedVendor = newValue!;
                            });
                          },
                          items: <String>['VIJAY CONSTRUMAX ENGINEERING(VCE)', 'ABC Suppliers', 'XYZ Materials']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Payment Terms
          Row(
            children: [
              const Text('Payment Term:', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 20),
              _buildRadioOption('Immediate', selectedPaymentTerm == 'Immediate', (val) {
                setState(() {
                  selectedPaymentTerm = 'Immediate';
                });
              }),
              const SizedBox(width: 20),
              _buildRadioOption('Credit', selectedPaymentTerm == 'Credit', (val) {
                setState(() {
                  selectedPaymentTerm = 'Credit';
                });
              }),
              const SizedBox(width: 20),
              Container(
                width: 80,
                height: 30,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Center(
                  child: Text('4', style: TextStyle(fontSize: 14)),
                ),
              ),
              const SizedBox(width: 10),
              const Text('Days', style: TextStyle(fontSize: 14)),
            ],
          ),
          const SizedBox(height: 20),
          
          // Material Type
          _buildSectionTitle('PO Type'),
          Row(
            children: [
              _buildCheckboxOption('Material', isMaterial, (val) {
                setState(() {
                  isMaterial = val ?? false;
                });
              }),
              const SizedBox(width: 20),
              _buildCheckboxOption('Machineries', isMachineries, (val) {
                setState(() {
                  isMachineries = val ?? false;
                });
              }),
              const SizedBox(width: 20),
              _buildCheckboxOption('Others', isOthers, (val) {
                setState(() {
                  isOthers = val ?? false;
                });
              }),
            ],
          ),
          const SizedBox(height: 20),
          
          // Material Selection
          Row(
            children: [
              const Text('Choose Material:', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedMaterial,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedMaterial = newValue!;
                      });
                    },
                    items: <String>['Steel', 'Concrete', 'Wood', 'Glass']
                        .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add Material'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Purchase Order Table
          const PurchaseOrderDashboard(),
          const SizedBox(height: 20),
          
          // Terms and Conditions
          _buildTermsAndConditions(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildRadioOption(String label, bool isSelected, Function(bool?) onChanged) {
    return Row(
      children: [
        Radio<bool>(
          value: true,
          groupValue: isSelected,
          onChanged: (bool? value) {
            onChanged(value);
          },
          activeColor: Theme.of(context).colorScheme.primary,
        ),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _buildCheckboxOption(String label, bool isChecked, Function(bool?) onChanged) {
    return Row(
      children: [
        Checkbox(
          value: isChecked,
          onChanged: onChanged,
          activeColor: Theme.of(context).colorScheme.primary,
        ),
        Text(label, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _buildTermsAndConditions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: const Text(
            'Terms and Conditions',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        const Divider(height: 1),
        _buildTermRow('Terms', 'Including all of taxes & duties'),
        _buildTermRow('Transport', 'Including cost of above prices'),
        _buildTermRow('Delivery Period', 'Immediate Delivery at site'),
        _buildTermRow('Payment Terms', '15 days'),
        _buildTermRow('Other', '5% TAX'),
        
        const SizedBox(height: 20),
        
        // Total Section
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildTotalRow('Total', '6,07,800.00'),
                _buildTotalRow('GST 18%', '1,09,404.00'),
                _buildTotalRow('Grand Total', '₹7,17,204.00', isGrandTotal: true),
              ],
            ),
          ],
        ),
        
        const SizedBox(height: 20),
        
        // Submit Button
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text('SAVE PO'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTermRow(String title, String value) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor,
            width: 1,
          ),
        ),
      ),
      child: ExpansionTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_drop_down),
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(value),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, String amount, {bool isGrandTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isGrandTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isGrandTotal ? 16 : 14,
            ),
          ),
          const SizedBox(width: 20),
          Text(
            amount,
            style: TextStyle(
              fontWeight: isGrandTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isGrandTotal ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
