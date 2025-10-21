import 'package:flutter/material.dart';
import 'package:flutter_application_po/widgets/fields/drop_down_fields.dart';
import 'package:flutter_application_po/widgets/fields/radio_but.dart';
// import 'package:flutter_application_po/widgets/navigations/side_nav_new.dart';
import 'package:flutter_application_po/widgets/sections/terms_cond.dart';
import 'package:flutter_application_po/widgets/side_nav.dart';
import 'package:flutter_application_po/widgets/table/material_table.dart';
import 'sections/total_section.dart';
import 'buttons/submit_button.dart';

class PurchaseOrderForm1 extends StatelessWidget {
  const PurchaseOrderForm1({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SideNavigation(),
          DropdownFields(),
          RadioButtons(),
          SizedBox(height: 24),
          MaterialTable(),
          TermsAndConditions(),
          TotalSection(),
          SubmitButton(),
        ],
      ),
    );
  }
}