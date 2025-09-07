import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_state.dart';
import 'package:sweet_shop_a/features/driver/model/driver_model.dart';
import 'package:sweet_shop_a/features/order/cubit/adds%20cubit/adds_state.dart';
import 'package:sweet_shop_a/features/order/model/adds%20model/adds_model.dart';

class AddsCubit extends Cubit<AddsState> {
  AddsCubit(
    this.api,
  ) : super(AddsInitial());

  ApiConsumer api;
  // GlobalKey<FormState> siginForm = GlobalKey();
  // TextEditingController passController = TextEditingController();
  // TextEditingController emailController = TextEditingController();

  // String? phoneNumber;

  // SigninModel? signinModel;

  AddsResModel? addsResModel;

  getAllAdds({required String orderId}) async {
    try {
      emit(AddsLoading());

      https: //sweet-shop-main.vercel.app/api/v1.0.0/orders/68b7128da5c87135881031b6/extensions

      dynamic response = await api
          .get("${EndPoints.baseUrl}${EndPoints.orders}$orderId/extensions");

      print("response  >>>>>>>>>>>>>>>>>>  $response");

      addsResModel = AddsResModel.fromjson(response);

      // sp.setString("token", response['token']);
      // sp.setString("currentUser", response['user']['_id']);

      emit(AddsLoaded(adds: addsResModel!));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(AddsFailure(errMsg: e.errorModel.msg));
    }
  }
}
