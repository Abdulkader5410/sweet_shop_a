import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/product/domain/entity/product_res_entity.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

final class AllProductInitial extends ProductState {}

class LoadingAllProductState extends ProductState {
  @override
  List<Object> get props => [];
}

class LoadedAllProductState extends ProductState {
  final ProductResEntity products;

  const LoadedAllProductState({required this.products});
  @override
  List<Object> get props => [];
}

class SeaProdState extends ProductState {
  final List<dynamic> seaProds;

  const SeaProdState({required this.seaProds});
  @override
  List<Object> get props => [];
}

class ErrorAllProductState extends ProductState {
  final String errMsg;

  const ErrorAllProductState({required this.errMsg});
  @override
  List<Object> get props => [];
}
