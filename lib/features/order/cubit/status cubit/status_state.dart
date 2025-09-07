import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/order/model/all%20orders%20model/all_order_model.dart';
import 'package:sweet_shop_a/features/order/model/status%20model/status_model.dart';

sealed class StatusState extends Equatable {
  const StatusState();

  @override
  List<Object> get props => [];
}

final class StatusInitial extends StatusState {}

final class StatusLoading extends StatusState {}

final class StatusLoaded extends StatusState {
  final StatusResModel o;

  const StatusLoaded({required this.o});
}

final class StatusFailure extends StatusState {
  final String errMsg;

  const StatusFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
