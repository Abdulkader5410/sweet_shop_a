import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/core/strings/failure.dart';
import 'package:sweet_shop_a/features/product/domain/usecase/get_all_product_usecase.dart';
import 'package:sweet_shop_a/features/product/domain/usecase/search_prod_usecase.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_event.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/all%20product%20bloc/all_product_state.dart';

class AllProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetAllProductUC getAllProductUC;
  final SearchProdUC searchProdUC;

  AllProductBloc({
    required this.getAllProductUC,
    required this.searchProdUC,
  }) : super(AllProductInitial()) {
    on<ProductEvent>((event, emit) async {
      if (event is GetAllProductEvent) {
        emit(LoadingAllProductState());
        final allProducts = await getAllProductUC(event.idC);
        allProducts.fold((failure) {
          emit(ErrorAllProductState(errMsg: _mapFailureType(failure)));
        }, (products) {
          emit(LoadedAllProductState(products: products));
        });
      }
      if (event is SearchProdEvent) {
        emit(LoadingAllProductState());
        final searchProds = await searchProdUC(event.word);
        searchProds.fold((failure) {
          emit(ErrorAllProductState(errMsg: _mapFailureType(failure)));
        }, (searchProds) {
          emit(SeaProdState(seaProds: searchProds));
        });
      }
    });
  }

  String _mapFailureType(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return SERVER_FAILURE_MESSAGE;

      case EmptyFailure:
        return SERVER_FAILURE_MESSAGE;

      case OfflineFailure:
        return SERVER_FAILURE_MESSAGE;

      default:
        return "Unexpcted Error";
    }
  }
}
