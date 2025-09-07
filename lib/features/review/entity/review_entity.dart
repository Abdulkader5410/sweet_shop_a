import 'package:equatable/equatable.dart';

class DocReviewEntity extends Equatable {
  String id;
  String review;
  double rating;
  Map<String, dynamic> prod;
  Map<String, dynamic> user;

  DocReviewEntity({
    required this.id,
    required this.prod,
    required this.rating,
    required this.review,
    required this.user,
  });

  factory DocReviewEntity.fromJson(Map<String, dynamic> json) {
    return DocReviewEntity(
      id: json['_id'],
      rating: json['rating'],
      review: json['review'],
      prod: json['product'],
      user: json['user'],
    );
  }

  @override
  List<Object?> get props => [user, id, prod, rating, review];
}



