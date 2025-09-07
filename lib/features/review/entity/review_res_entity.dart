import 'package:equatable/equatable.dart';
import 'package:sweet_shop_a/features/review/model/review_model.dart';

class ReviewResEntity extends Equatable {
  String? status;
  int? results;
  List<DocReview> doc;

  ReviewResEntity(
      {required this.status, required this.results, required this.doc});

  @override
  List<Object?> get props => [results, status, doc];
}


