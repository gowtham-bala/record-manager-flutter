import 'package:uuid/uuid.dart';

class Record {
  final String id;
  String name;
  String email;
  String phone;
  String address;
  String department;
  bool isActive;
  bool isSelected;

  Record({
    String? id,
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.department,
    this.isActive = true,
    this.isSelected = false,
  }) : id = id ?? Uuid().v4();
}
