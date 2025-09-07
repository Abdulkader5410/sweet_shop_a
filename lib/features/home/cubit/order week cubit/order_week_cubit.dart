import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/home/cubit/order%20week%20cubit/order_week_state.dart';


class OrderWeekCubit extends Cubit<OrderWeekState> {
  OrderWeekCubit(this.api) : super(OrderWeekInitial());
  ApiConsumer api;

  ordersWeek() async {
    try {
      emit(OrderWeekLoading());

      List<dynamic> response = await api.get(
          EndPoints.baseUrl + EndPoints.orders + EndPoints.dailyOrdersCount);

      emit(OrderWeekuccess(ow: response));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(OrderWeekFailure(errMsg: e.errorModel.msg));
    }
  }


  // topProducts() async {
  //   try {
  //     emit(TopProductsLoading());

  //     List<dynamic> response = await api.get(
  //         EndPoints.baseUrl + EndPoints.orders + EndPoints.topProducts);

  //     emit(TopProductsuccess(tp: response));
  //   } on ServerDioException catch (e) {
  //     log("ERROR :::: $e");
  //     emit(TopProductsFailure(errMsg: e.errorModel.msg));
  //   }
  // }

}
