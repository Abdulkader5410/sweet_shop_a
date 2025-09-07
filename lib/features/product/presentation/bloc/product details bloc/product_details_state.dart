import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

sealed class ProductDetailsState extends Equatable {
  const ProductDetailsState();

  @override
  List<Object> get props => [];
}

class ProductDetailsInitial extends ProductDetailsState {}

class LoadingProductDetailsState extends ProductDetailsState {}

class LoadedProductDetailsState extends ProductDetailsState {
  final DocProduct product;

  const LoadedProductDetailsState({required this.product});
  @override
  List<Object> get props => [];
}

class ErrorProductDetailsState extends ProductDetailsState {
  final String errMsg;

  const ErrorProductDetailsState({required this.errMsg});
  @override
  List<Object> get props => [];
}
