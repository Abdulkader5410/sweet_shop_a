import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/core/strings/failure.dart';
import 'package:sweet_shop_a/features/category/domain/entity/categ_res_entity.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/get_all_categ_usecase.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/get_one_categ_usecase.dart';
import 'package:sweet_shop_a/features/category/domain/usecase/search_categ_usecase.dart';

part 'all_categ_event.dart';
part 'all_categ_state.dart';

class AllCategBloc extends Bloc<CategEvent, CategState> {
  final GetAllCategUC getAllCategUC;
  final SearchCategUC searchCategUC;

  AllCategBloc({
    required this.getAllCategUC,
    required this.searchCategUC,
  }) : super(AllCategInitial()) {
    on<CategEvent>((event, emit) async {
      if (event is GetAllCategEvent) {
        emit(LoadingAllCategState());
        final allCategs = await getAllCategUC();
        allCategs.fold((failure) {
          emit(ErrorAllCategState(errMsg: _mapFailureType(failure)));
        }, (categs) {
          emit(LoadedAllCategState(categs: categs));
        });
      }
      if (event is SearchCategEvent) {
        emit(LoadingAllCategState());
        final searchCategs = await searchCategUC(event.word);
        searchCategs.fold((failure) {
          emit(ErrorAllCategState(errMsg: _mapFailureType(failure)));
        }, (searchCategs) {
          emit(SeaCategState(seaCategs: searchCategs));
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
