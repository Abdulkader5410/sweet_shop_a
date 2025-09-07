part of 'counters_cubit.dart';

sealed class CountersState extends Equatable {
  const CountersState();

  @override
  List<Object> get props => [];
}

final class CountersInitial extends CountersState {}

final class CountersLoading extends CountersState {}

final class Countersuccess extends CountersState {
  final List<Map<String, dynamic>> counters;

  const Countersuccess({required this.counters});
}

final class CountersFailure extends CountersState {
  final String errMsg;

  const CountersFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
