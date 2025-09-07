import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/review/model/review_model.dart';

sealed class ReviewState extends Equatable {
  const ReviewState();

  @override
  List<Object> get props => [];
}

final class ReviewInitial extends ReviewState {}

final class ReviewLoading extends ReviewState {}

final class ReviewLoaded extends ReviewState {
  final ReviewResModel r;

  const ReviewLoaded({required this.r});
}

final class ReviewsFailure extends ReviewState {
  final String errMsg;

  const ReviewsFailure({required this.errMsg});
  @override
  List<Object> get props => [errMsg];
}
