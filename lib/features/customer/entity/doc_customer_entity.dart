import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class DocCustomerEntity extends Equatable {
  String id;
  String name;
  String email;
  String phone;
  bool active;
  String role;

  DocCustomerEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.active,
    required this.role,
  });

  factory DocCustomerEntity.fromJson(Map<String, dynamic> json) {
    return DocCustomerEntity(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      active: json['active'],
      role: json['role'],
    );
  }

  @override
  List<Object?> get props => [name, id, email, phone, active, role];
}
