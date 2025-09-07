import 'package:equatable/equatable.dart';

sealed class TopProductsState extends Equatable {
  const TopProductsState();

  @override
  List<Object> get props => [];
}

final class TopProductsInitial extends TopProductsState {}

final class TopProductsLoading extends TopProductsState {}

final class TopProductsuccess extends TopProductsState {
  final List<dynamic> tp;

  const TopProductsuccess({required this.tp});
}

final class TopProductsFailure extends TopProductsState {
  final String errMsg;

  const TopProductsFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
