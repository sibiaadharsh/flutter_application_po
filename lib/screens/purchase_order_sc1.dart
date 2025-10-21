import 'package:flutter/material.dart';
import 'package:flutter_application_po/widgets/purchase_order_form_new.dart';

class PurchaseOrderScreen1 extends StatelessWidget {
  const PurchaseOrderScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchase Order'),
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
      ),
      body: const PurchaseOrderForm1(),
    );
  }
}
