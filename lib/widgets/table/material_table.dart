import 'package:flutter/material.dart';

class MaterialTable extends StatelessWidget {
  const MaterialTable({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('S.No')),
          DataColumn(label: Text('Material Name')),
          DataColumn(label: Text('UOM')),
          DataColumn(label: Text('Qty')),
          DataColumn(label: Text('Rate')),
          DataColumn(label: Text('Total')),
        ],
        rows: List.generate(5, (index) {
          return DataRow(
            cells: [
              DataCell(Text((index + 1).toString())),
              const DataCell(Text('Cement')),
              const DataCell(Text('Bags')),
              const DataCell(Text('10')),
              const DataCell(Text('500')),
              const DataCell(Text('5000')),
            ],
          );
        }),
      ),
    );
  }
}