import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/customer/model/customer_model.dart';

// ignore: must_be_immutable
class CustomerResEntity extends Equatable {
  String? status;
  int? results;
  List<DocCustomer>? doc;

  CustomerResEntity(
      {required this.status, required this.results, required this.doc});

  @override
  List<Object?> get props => [results, status, doc];
}
