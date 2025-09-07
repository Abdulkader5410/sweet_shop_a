import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/home/cubit/top%20products%20cubit/top_products_state.dart';

class TopProductsCubit extends Cubit<TopProductsState> {
  TopProductsCubit(this.api) : super(TopProductsInitial());
  ApiConsumer api;

  topProducts() async {
    try {
      emit(TopProductsLoading());

      List<dynamic> response = await api
          .get(EndPoints.baseUrl + EndPoints.orders + EndPoints.topProducts);

          log("RRRRRRRRRRRRR ============ ${response}");

          



      emit(TopProductsuccess(tp: response));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(TopProductsFailure(errMsg: e.errorModel.msg));
    }
  }
}