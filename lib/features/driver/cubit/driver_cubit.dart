import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/driver/cubit/driver_state.dart';
import 'package:sweet_shop_a/features/driver/model/driver_model.dart';

class DriverCubit extends Cubit<DriverState> {
  DriverCubit(
    this.api,
  ) : super(DriverInitial());

  ApiConsumer api;
  // GlobalKey<FormState> siginForm = GlobalKey();
  // TextEditingController passController = TextEditingController();
  // TextEditingController emailController = TextEditingController();

  // String? phoneNumber;

  // SigninModel? signinModel;

  DriverResModel? driverResModel;

  getAllDrivers() async {
    try {
      emit(DriverLoading());

      

     dynamic response =
          await api.get(EndPoints.baseUrl + EndPoints.deliverys);

      print("response  >>>>>>>>>>>>>>>>>>  $response");

      driverResModel = DriverResModel.fromjson(response);

      // sp.setString("token", response['token']);
      // sp.setString("currentUser", response['user']['_id']);

      emit(DriverLoaded(d: driverResModel!));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(DriverFailure(errMsg: e.errorModel.msg));
    }
  }
}
