import 'package:flutter/material.dart';
import 'package:flutter_application_po/widgets/purchase_order_form.dart';
import 'package:flutter_application_po/widgets/side_nav.dart';
// import '../widgets/purchase_order_form.dart';

class PurchaseOrderScreen extends StatelessWidget {
  const PurchaseOrderScreen({super.key});

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Create Purchase Order'),
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline),
          onPressed: () {},
          tooltip: 'Help',
        ),
        IconButton(
          icon: const Icon(Icons.account_circle),
          onPressed: () {},
          tooltip: 'Account',
        ),
      ],
    ),
    body: LayoutBuilder(
      builder: (context, constraints) {
        // If screen width > 600, show side nav
        if (constraints.maxWidth > 600) {
          return Row(
            children: [
              const SideNavigation(),
              Expanded(
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: const PurchaseOrderForm(),
                ),
              ),
            ],
          );
        } else {
          // Mobile view — no sidebar
          return const PurchaseOrderForm();
        }
      },
    ),
  );
}
}