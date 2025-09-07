import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/order/cubit/status%20cubit/status_state.dart';
import 'package:sweet_shop_a/features/order/model/all%20orders%20model/all_order_model.dart';
import 'package:sweet_shop_a/features/order/model/status%20model/status_model.dart';

class StatusCubit extends Cubit<StatusState> {
  StatusCubit(
    this.api,
  ) : super(StatusInitial());

  ApiConsumer api;

  StatusResModel? statusResModel;

  bool updated = false;
  int ind = 0;

  updateStatus(String id, String statusAr, String statusEn, int index) async {
    try {
      updated = false;
      ind = index;

      emit(StatusLoading());
      print("CUBIT UPDATED ??  $updated");

      final body = {
        "status": {"ar": statusAr, "en": statusEn}
      };

      dynamic response = await api
          .patch("${EndPoints.baseUrl}${EndPoints.orders}$id", data: body);

      print("UPDATE STATUS  >>>>>>>>>>>>>>>>>>  ${response['doc']}");

      statusResModel = StatusResModel.fromjson(response);
      print("orderResModel UPDATED ??  ${statusResModel!.doc}");

      emit(StatusLoaded(o: statusResModel!));
      updated = true;
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(StatusFailure(errMsg: e.errorModel.msg));
    }
  }
  
  



}
