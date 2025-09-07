import 'package:sweet_shop_a/features/review/entity/review_entity.dart';
import 'package:sweet_shop_a/features/review/entity/review_res_entity.dart';

class DocReview extends DocReviewEntity {
  DocReview({
    required super.prod,
    required super.rating,
    required super.id,
    required super.review,
    required super.user,
  });

  factory DocReview.fromjson(Map<String, dynamic> jsonCateg) {
    return DocReview(
      id: jsonCateg['_id'],
      prod: jsonCateg['product'],
      rating: jsonCateg['rating'],
      review: jsonCateg['review'],
      user: jsonCateg['user'],
    );
  }
}

class ReviewResModel extends ReviewResEntity {
  ReviewResModel(
      {required super.doc, required super.results, required super.status});
  factory ReviewResModel.fromjson(Map<String, dynamic> json) {
    return ReviewResModel(
      doc: (json['doc'] as List)
          .map((e) => DocReview.fromjson(e))
          .toList(),
      results: json['results'],
      status: json['status'],
    );
  }
}



