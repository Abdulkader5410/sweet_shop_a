import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/core/strings/failure.dart';
import 'package:sweet_shop_a/features/product/domain/usecase/get_one_product_usecase.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/product%20details%20bloc/product_details_event.dart';
import 'package:sweet_shop_a/features/product/presentation/bloc/product%20details%20bloc/product_details_state.dart';

class ProductDetailsBloc
    extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  final GetOneProductUC getOneProductUC;

  ProductDetailsBloc({required this.getOneProductUC})
      : super(ProductDetailsInitial()) {
    on<ProductDetailsEvent>((event, emit) async {
      if (event is GetProductDetailsEvent) {
        emit(LoadingProductDetailsState());

        final productDetails = await getOneProductUC(event.id);
        productDetails.fold((failure) {
          emit(ErrorProductDetailsState(errMsg: _mapFailureType(failure)));
        }, (product) {
          emit(LoadedProductDetailsState(product: product));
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
