import 'package:equatable/equatable.dart';

sealed class AddDeleteUpdateState extends Equatable {
  const AddDeleteUpdateState();

  @override
  List<Object> get props => [];
}

final class AddDeleteUpdateInitial extends AddDeleteUpdateState {}

final class AddDeleteUpdateLoading extends AddDeleteUpdateState {}

final class AddDeleteUpdateSuccess extends AddDeleteUpdateState {}

final class AddDeleteUpdateFailure extends AddDeleteUpdateState {
  final String errMsg;

  const AddDeleteUpdateFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
