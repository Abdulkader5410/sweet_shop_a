import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/customer/model/customer_model.dart';

sealed class CustomerState extends Equatable {
  const CustomerState();

  @override
  List<Object> get props => [];
}

final class CustomerInitial extends CustomerState {}

final class CustomerLoading extends CustomerState {}

final class CustomerLoaded extends CustomerState {
  final CustomerResModel c;

  const CustomerLoaded({required this.c});
}

final class CustomerFailure extends CustomerState {
  final String errMsg;

  const CustomerFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
