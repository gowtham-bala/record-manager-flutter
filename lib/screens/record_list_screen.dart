import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/record_provider.dart';
import '../utils/pdf_generator.dart';

class RecordListScreen extends StatelessWidget {
  const RecordListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecordProvider>();
    final records = provider.records;

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Records'),
        centerTitle: true,
        actions: [
          // Delete selected button
          if (provider.selectedRecords.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Delete Selected',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Delete Selected'),
                    content: Text(
                      'Delete ${provider.selectedRecords.length} selected records?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<RecordProvider>().deleteSelected();
                          Navigator.pop(context);
                        },
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
              },
            ),

          // PDF button
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            tooltip: 'Generate PDF',
            onPressed: records.isEmpty
                ? null
                : () async {
                    await PdfGenerator.generateAndShare(records);
                  },
          ),
        ],
      ),

      body: records.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No records yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  Text(
                    'Add a record from the home screen',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : Scrollbar(
              thumbVisibility: true,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    // Select all checkbox in header
                    onSelectAll: (selectAll) {
                      context.read<RecordProvider>().toggleSelectAll(
                        selectAll!,
                      );
                    },
                    columns: const [
                      DataColumn(
                        label: Text(
                          'Name',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Email',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Phone',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Department',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Status',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          'Actions',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                    rows: records.map((record) {
                      return DataRow(
                        selected: record.isSelected,
                        onSelectChanged: (selected) {
                          context.read<RecordProvider>().toggleSelectRecord(
                            record.id,
                          );
                        },
                        cells: [
                          DataCell(Text(record.name)),
                          DataCell(Text(record.email)),
                          DataCell(Text(record.phone)),
                          DataCell(Text(record.department)),
                          DataCell(
                            Switch(
                              value: record.isActive,
                              activeColor: Colors.green,
                              onChanged: (value) {
                                context.read<RecordProvider>().toggleActive(
                                  record.id,
                                );
                              },
                            ),
                          ),
                          DataCell(
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                context.read<RecordProvider>().deleteRecord(
                                  record.id,
                                );
                              },
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
    );
  }
}
