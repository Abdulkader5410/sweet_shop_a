import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/core/strings/failure.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/get_one_categ_usecase.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_event.dart';
import 'package:sweet_shop_a/features/category/presentation/bloc/categ_details_bloc/categ_details_state.dart';

class CategDetailsBloc extends Bloc<CategDetailsEvent, CategDetailsState> {
  final GetOneCategeUC getOneCategeUC;

  CategDetailsBloc({required this.getOneCategeUC})
      : super(CategDetailsInitial()) {
    on<CategDetailsEvent>((event, emit) async {
      if (event is GetCategDetailsEvent) {
        emit(LoadingCategDetailsState());

        final categDetails = await getOneCategeUC(event.id);
        categDetails.fold((failure) {
          emit(ErrorCategDetailsState(errMsg: _mapFailureType(failure)));
        }, (categ) {
          emit(LoadedCategDetailsState(categ: categ));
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
