import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/driver/model/driver_model.dart';

// ignore: must_be_immutable
class DriverResEntity extends Equatable {
  String? status;
  int? results;
  List<DocDriver>? doc;

  DriverResEntity(
      {required this.status, required this.results, required this.doc});

  @override
  List<Object?> get props => [results, status, doc];
}
