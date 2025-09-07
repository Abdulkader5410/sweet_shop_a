import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/order/model/adds%20model/adds_model.dart';

sealed class AddsState extends Equatable {
  const AddsState();

  @override
  List<Object> get props => [];
}

final class AddsInitial extends AddsState {}

final class AddsLoading extends AddsState {}

final class AddsLoaded extends AddsState {
  final AddsResModel adds;

  const AddsLoaded({required this.adds});
}

final class AddsFailure extends AddsState {
  final String errMsg;

  const AddsFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
