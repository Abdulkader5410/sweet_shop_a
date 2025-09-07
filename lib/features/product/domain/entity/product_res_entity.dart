import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class ProductResEntity extends Equatable {
  String? status;
  int? results;
  dynamic doc;

  ProductResEntity(
      {required this.status, required this.results, required this.doc});

  @override
  List<Object?> get props => [results, status, doc];
}





