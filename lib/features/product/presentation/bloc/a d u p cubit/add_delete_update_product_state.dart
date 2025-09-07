import 'package:equatable/equatable.dart';

sealed class AddDeleteUpdateProductState extends Equatable {
  const AddDeleteUpdateProductState();

  @override
  List<Object> get props => [];
}

final class AddDeleteUpdateProductInitial extends AddDeleteUpdateProductState {}

final class AddDeleteUpdateProductLoading extends AddDeleteUpdateProductState {}

final class AddDeleteUpdateProductSuccess extends AddDeleteUpdateProductState {}

final class AddDeleteUpdateProductFailure extends AddDeleteUpdateProductState {
  final String errMsg;

  const AddDeleteUpdateProductFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
