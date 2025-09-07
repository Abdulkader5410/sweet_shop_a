
import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/category/domain/entity/categ_entity.dart';

sealed class CategDetailsState extends Equatable {
  const CategDetailsState();
  
  @override
  List<Object> get props => [];
}

final class CategDetailsInitial extends CategDetailsState {}


class LoadingCategDetailsState extends CategDetailsState {
  @override
  List<Object> get props => [];
}

class LoadedCategDetailsState extends CategDetailsState {
  final DocCategEntity categ;

  const LoadedCategDetailsState({required this.categ});
  @override
  List<Object> get props => [];
}

class ErrorCategDetailsState extends CategDetailsState {
  final String errMsg;

  const ErrorCategDetailsState({required this.errMsg});
  @override
  List<Object> get props => [];
}
