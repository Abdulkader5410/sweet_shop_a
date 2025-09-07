import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/order/cubit/all%20orders%20cubit/all_orders_state.dart';
import 'package:sweet_shop_a/features/order/model/all%20orders%20model/all_order_model.dart';

class AllOrdersCubit extends Cubit<AllOrdersState> {
  AllOrdersCubit(
    this.api,
  ) : super(AllOrdersInitial());

  ApiConsumer api;

  OrderResModel? orderResModel;

  getAllOrder() async {
    try {
      emit(AllOrdersLoading());

      dynamic response = await api.get(EndPoints.baseUrl + EndPoints.orders);

      print("response  >>>>>>>>>>>>>>>>>>  $response");

      orderResModel = OrderResModel.fromjson(
        response,
      );

      emit(AllOrdersLoaded(o: orderResModel!));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(AllOrdersFailure(errMsg: e.errorModel.msg));
    }
  }

  deleteOrder({required String id}) async {
    try {
      emit(DeleteOrderLoading());

      await api.delete("${EndPoints.baseUrl}${EndPoints.orders}$id");

      emit(const DeleteOrderSuccess());
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(DeleteOrderFailure(errMsg: e.errorModel.msg));
    }
  }

  //drivers

  setDriver({required String id, required Map<String, dynamic> dr}) async {
    try {
      emit(SetDriverLoading());

      await api.patch("${EndPoints.baseUrl}${EndPoints.orders}$id", data: dr);

      emit(const SetDriverSuccess());
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(SetDriverFailure(errMsg: e.errorModel.msg));
    }
  }

  
  Future<int> getCountOrdersOfDriver(String driverId) async {
    try {
      Map<String, dynamic> counts = await api
          .get("${EndPoints.baseUrl}${EndPoints.orders}delivery/$driverId");

      int countOrders = counts['results'];

      return countOrders;
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      return -616;
    }
  }
}
