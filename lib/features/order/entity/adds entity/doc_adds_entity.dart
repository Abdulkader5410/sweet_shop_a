import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class DocAddsEntity extends Equatable {
  String idAdd;
  String? image;
  String description;
  String idO;

  DocAddsEntity({
    required this.idAdd,
    required this.idO,
    required this.description,
    required this.image,
  });

  factory DocAddsEntity.fromJson(Map<String, dynamic> json) {
    return DocAddsEntity(
      idAdd: json['_id'],
      idO: json['order'],
      description: json['description'],
      image: json['image'],
    );
  }

  @override
  List<Object?> get props => [
        idAdd,
        idO,
        description,
        image,
      ];
}
