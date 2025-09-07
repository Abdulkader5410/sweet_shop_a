import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/customer/cubit/customer_state.dart';
import 'package:sweet_shop_a/features/customer/model/customer_model.dart';

class CustomerCubit extends Cubit<CustomerState> {
  CustomerCubit(
    this.api,
  ) : super(CustomerInitial());

  ApiConsumer api;
  
  // GlobalKey<FormState> siginForm = GlobalKey();
  // TextEditingController passController = TextEditingController();
  // TextEditingController emailController = TextEditingController();

  // String? phoneNumber;

  // SigninModel? signinModel;

  CustomerResModel? customerResModel1;
  CustomerResModel? customerResModel2;

  getAllCustomers() async {
    try {
      emit(CustomerLoading());

      dynamic response = await api.get(EndPoints.baseUrl + EndPoints.users,queryParms: {'role':'user'});

      customerResModel1 = CustomerResModel.fromjson(response);

      emit(CustomerLoaded(c: customerResModel1!));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(CustomerFailure(errMsg: e.errorModel.msg));
    }
  }



}