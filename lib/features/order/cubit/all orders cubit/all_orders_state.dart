import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/order/model/all%20orders%20model/all_order_model.dart';

sealed class AllOrdersState extends Equatable {
  const AllOrdersState();

  @override
  List<Object> get props => [];
}

final class AllOrdersInitial extends AllOrdersState {}

final class AllOrdersLoading extends AllOrdersState {}

final class AllOrdersLoaded extends AllOrdersState {
  final OrderResModel o;

  const AllOrdersLoaded({required this.o});
}

final class AllOrdersFailure extends AllOrdersState {
  final String errMsg;

  const AllOrdersFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}

/// delete order state
final class DeleteOrderLoading extends AllOrdersState {}

final class DeleteOrderSuccess extends AllOrdersState {
  const DeleteOrderSuccess();
}

final class DeleteOrderFailure extends AllOrdersState {
  final String errMsg;

  const DeleteOrderFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}

/// set drvier order state
final class SetDriverLoading extends AllOrdersState {}

final class SetDriverSuccess extends AllOrdersState {
  const SetDriverSuccess();
}

final class SetDriverFailure extends AllOrdersState {
  final String errMsg;

  const SetDriverFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
