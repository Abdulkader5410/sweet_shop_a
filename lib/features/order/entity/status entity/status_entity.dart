import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/order/model/status%20model/status_model.dart';

// ignore: must_be_immutable
class StatusResEntity extends Equatable {
  String? status;
  DocStatus doc;

  StatusResEntity({
    required this.status,
    required this.doc,
  });

  @override
  List<Object?> get props => [
        status,
        doc,
      ];
}
