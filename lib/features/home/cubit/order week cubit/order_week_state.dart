
import 'package:equatable/equatable.dart';

sealed class OrderWeekState extends Equatable {
  const OrderWeekState();

  @override
  List<Object> get props => [];
}

final class OrderWeekInitial extends OrderWeekState {}

final class OrderWeekLoading extends OrderWeekState {}

final class OrderWeekuccess extends OrderWeekState {
  final List<dynamic> ow;

  const OrderWeekuccess({required this.ow});
}

final class OrderWeekFailure extends OrderWeekState {
  final String errMsg;

  const OrderWeekFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}


