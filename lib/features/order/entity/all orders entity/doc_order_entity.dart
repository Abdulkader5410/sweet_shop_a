import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class DocOrderEntity extends Equatable {
  String idOrder;
  String? deliveryID;
  Map<String, dynamic> paidStatus;
  Map<String, dynamic> status;
  List<dynamic> cart;
  dynamic user;
  bool withDelivery;
  bool paid;
  double priceExtesion;
  double priceDelivery;
  double total;
  double duration;
  dynamic createdAt;

  DocOrderEntity({
    required this.createdAt,
    required this.duration,
    required this.idOrder,
    required this.deliveryID,
    required this.paid,
    required this.paidStatus,
    required this.priceDelivery,
    required this.priceExtesion,
    required this.status,
    required this.total,
    required this.user,
    required this.cart,
    required this.withDelivery,
  });

  factory DocOrderEntity.fromJson(Map<String, dynamic> json) {
    return DocOrderEntity(
      createdAt: json['createdAt'],
      duration: json['duration'],
      idOrder: json['_id'],
      paid: json['paid'],
      paidStatus: json['paidstatus'],
      priceDelivery: json['priceDelivery'],
      priceExtesion: json['priceExtesion'],
      status: json['status'],
      total: json['total'],
      user: json['user'],
      withDelivery: json['withDelivery'],
      deliveryID: json['delivery'],
      cart: json['cart'],
    );
  }

  @override
  List<Object?> get props => [
        createdAt,
        duration,
        idOrder,
        paid,
        paidStatus,
        priceDelivery,
        priceExtesion,
        status,
        total,
        user,
        withDelivery,
        deliveryID,
        cart
      ];
}
