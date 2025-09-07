import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/customer/model/customer_model.dart';
import 'package:sweet_shop_a/features/order/model/adds%20model/adds_model.dart';
import 'package:sweet_shop_a/features/order/model/all%20orders%20model/all_order_model.dart';

// ignore: must_be_immutable
class AddsResEntity extends Equatable {
  String? status;
  int? results;
  List<DocAdds>? doc;

  AddsResEntity({
    required this.status,
    required this.results,
    required this.doc,

  });

  @override
  List<Object?> get props => [results, status, doc,];
}
