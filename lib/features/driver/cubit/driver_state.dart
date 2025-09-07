import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/driver/model/driver_model.dart';

sealed class DriverState extends Equatable {
  const DriverState();

  @override
  List<Object> get props => [];
}

final class DriverInitial extends DriverState {}

final class DriverLoading extends DriverState {}

final class DriverLoaded extends DriverState {
  final DriverResModel d;

  const DriverLoaded({required this.d});
}

final class DriverFailure extends DriverState {
  final String errMsg;

  const DriverFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
