import 'package:equatable/equatable.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

class GetAllProductEvent extends ProductEvent {
  final String idC;
  const GetAllProductEvent({required this.idC});
  @override
  List<Object> get props => [];
}

class SearchProdEvent extends ProductEvent {
  final String word;
  const SearchProdEvent({required this.word});
  @override
  List<Object> get props => [];
}
