import 'dart:developer';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sweet_shop_a/core/api/api_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/review/model/review_model.dart';
import 'package:sweet_shop_a/features/review/reviews%20cubit/reviews_state.dart';

class ReviewsCubit extends Cubit<ReviewState> {
  ReviewsCubit(
    this.api,
  ) : super(ReviewInitial());

  ApiConsumer api;

  ReviewResModel? reviewResModel;

  getAllReviews() async {
    try {
      emit(ReviewLoading());
      dynamic response = await api.get(
        EndPoints.baseUrl + EndPoints.review,
      );

      log("response ######### $response");

      reviewResModel = ReviewResModel.fromjson(response);

      log("reviewsResModel ######### $reviewResModel");

      emit(ReviewLoaded(r: reviewResModel!));
    } on ServerDioException catch (e) {
      log("ERROR :::: $e");
      emit(ReviewsFailure(errMsg: e.errorModel.msg));
    }
  }
}
