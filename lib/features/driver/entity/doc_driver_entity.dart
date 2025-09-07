import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class DocDriverEntity extends Equatable {
  String id;
  double ratingsAverage;
  double ratingsQuantity;
  String name;
  String phone;

  DocDriverEntity({
    required this.id,
    required this.name,
    required this.phone,
    required this.ratingsAverage,
    required this.ratingsQuantity,
  });

  factory DocDriverEntity.fromJson(Map<String, dynamic> json) {
    return DocDriverEntity(
      id: json['_id'],
      name: json['name'],
      phone: json['phone'],
      ratingsAverage: json['ratingsAverage'],
      ratingsQuantity: json['ratingsQuantity'],
    );
  }

  @override
  List<Object?> get props => [name, id, ratingsAverage, phone, ratingsQuantity];
}
