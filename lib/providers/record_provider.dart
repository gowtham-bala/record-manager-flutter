import 'package:flutter/material.dart';
import '../models/record_model.dart';

class RecordProvider extends ChangeNotifier {
  final List<Record> _records = [];

  final List<String> departments = [
    'Sales',
    'Marketing',
    'Engineering',
    'Human Resources',
    'Finance',
    'Customer Support',
    'IT',
    'Operations',
    'Legal',
    'Research and Development',
  ];

  List<String> get uniqueDepartments => departments.toSet().toList();

  List<Record> get records => _records;

  List<Record> get selectedRecords =>
      _records.where((r) => r.isSelected).toList();

  bool get allSelected =>
      _records.isNotEmpty && _records.every((r) => r.isSelected);

  // Add Record
  void addRecord(Record record) {
    _records.add(record);
    notifyListeners();
  }

  // Toggle Single Record Selection
  void toggleSelectRecord(String id) {
    final record = _records.firstWhere((r) => r.id == id);
    record.isSelected = !record.isSelected;
    notifyListeners();
  }

  // Select All Records
  void toggleSelectAll(bool selectAll) {
    for (var record in _records) {
      record.isSelected = selectAll;
    }
    notifyListeners();
  }

  // Delete Selected Records
  void deleteSelected() {
    _records.removeWhere((r) => r.isSelected);
    notifyListeners();
  }

  // Delete One Record
  void deleteRecord(String id) {
    _records.removeWhere((r) => r.id == id);
    notifyListeners();
  }

  // Toggle Active/Inactive Status
  void toggleActive(String id) {
    final record = _records.firstWhere((r) => r.id == id);
    record.isActive = !record.isActive;
    notifyListeners();
  }
}
