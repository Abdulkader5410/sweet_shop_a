import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';

part 'counters_state.dart';

class CountersCubit extends Cubit<CountersState> {
  CountersCubit(this.api) : super(CountersInitial());
  ApiConsumer api;

  Map<String, dynamic>? totalU;
  Map<String, dynamic>? totalD;
  Map<String, dynamic>? totalO;
  Map<String, dynamic>? totalP;
  Map<String, dynamic>? totalC;
  Map<String, dynamic>? totalR;

  List<Map<String, dynamic>> totalsList = [];

  void totals() async {
    try {
      emit(CountersLoading());

      totalU = await api
          .get(EndPoints.baseUrl + EndPoints.users + EndPoints.totalUsers);
      totalD = await api
          .get(EndPoints.baseUrl + EndPoints.users + EndPoints.totalDrivers);
      totalO = await api
          .get(EndPoints.baseUrl + EndPoints.orders + EndPoints.totalOrders);
      totalR = await api
          .get(EndPoints.baseUrl + EndPoints.orders + EndPoints.totalRenvues);
      totalP = await api.get(
          EndPoints.baseUrl + EndPoints.products + EndPoints.totalProducts);
      totalC = await api.get(
          EndPoints.baseUrl + EndPoints.categories);

      totalsList.addAll([totalU!, totalP!, totalO!, totalC!, totalD!, totalR!]);

      emit(Countersuccess(counters: totalsList));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(CountersFailure(errMsg: e.errorModel.msg));
      return Future.value(null);
    }
  }
}