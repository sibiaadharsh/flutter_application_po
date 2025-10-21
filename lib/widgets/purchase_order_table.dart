import 'package:flutter/material.dart';

class PurchaseOrderDashboard extends StatelessWidget {
  const PurchaseOrderDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Purchase Order Dashboard'),
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor:
              WidgetStateColor.resolveWith((states) => Colors.grey.shade200),
          columns: const [
            DataColumn(label: Text('PO Number')),
            DataColumn(label: Text('PO Send Date')),
            DataColumn(label: Text('Billing Address')),
            DataColumn(label: Text('Status')),
            DataColumn(label: Text('Total Amount')),
          ],
          rows: const [
            DataRow(cells: [
              DataCell(Text('VGEW/PO-777/2021')),
              DataCell(Text('12/7/2025')),
              DataCell(Text(
                'M/s.Vijay Gowtham Engineering Works,\n'
                '211-A RS. Road, Reddypalayam,\n'
                'Athiapattu, Thiruvallur (Dist),\n'
                'Chennai - 600 120.',
              )),
              DataCell(Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pending', style: TextStyle(color: Colors.orange)),
                  Text('Rejected', style: TextStyle(color: Colors.red)),
                ],
              )),
              DataCell(Text('66000')),
            ]),
            DataRow(cells: [
              DataCell(Text('VGEW/PO-777/2023')),
              DataCell(Text('13/7/2025')),
              DataCell(Text(
                'M/s.Vijay Gowtham Engineering Works,\n'
                '211-A RS. Road, Reddypalayam,\n'
                'Athiapattu, Thiruvallur (Dist),\n'
                'Chennai - 600 120.',
              )),
              DataCell(Text('Accepted', style: TextStyle(color: Colors.green))),
              DataCell(Text('550')),
            ]),
            DataRow(cells: [
              DataCell(Text('VGEW/PO-777/2024')),
              DataCell(Text('14/7/2025')),
              DataCell(Text(
                'M/s.Vijay Gowtham Engineering Works,\n'
                '211-A RS. Road, Reddypalayam,\n'
                'Athiapattu, Thiruvallur (Dist),\n'
                'Chennai - 600 120.',
              )),
              DataCell(Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pending', style: TextStyle(color: Colors.orange)),
                  Text('Not responded', style: TextStyle(color: Colors.grey)),
                ],
              )),
              DataCell(Text('500')),
            ]),
            DataRow(cells: [
              DataCell(Text('VGEW/PO-777/2024')),
              DataCell(Text('14/7/2025')),
              DataCell(Text(
                'M/s.Vijay Gowtham Engineering Works,\n'
                '211-A RS. Road, Reddypalayam,\n'
                'Athiapattu, Thiruvallur (Dist),\n'
                'Chennai - 600 120.',
              )),
              DataCell(Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pending', style: TextStyle(color: Colors.orange)),
                  Text('Not responded', style: TextStyle(color: Colors.grey)),
                ],
              )),
              DataCell(Text('500')),
            ]),
            DataRow(cells: [
              DataCell(Text('VGEW/PO-777/2023')),
              DataCell(Text('13/7/2025')),
              DataCell(Text(
                'M/s.Vijay Gowtham Engineering Works,\n'
                '211-A RS. Road, Reddypalayam,\n'
                'Athiapattu, Thiruvallur (Dist),\n'
                'Chennai - 600 120.',
              )),
              DataCell(Text('Accepted', style: TextStyle(color: Colors.green))),
              DataCell(Text('550')),
            ]),
          ],
        ),
      ),
    );
  }
}
