// ignore: must_be_immutable
import 'package:sweet_shop_a/features/order/entity/all%20orders%20entity/doc_order_entity.dart';
import 'package:sweet_shop_a/features/order/entity/all%20orders%20entity/order_entity.dart';

class DocOrder extends DocOrderEntity {
  DocOrder({
    required super.createdAt,
    required super.duration,
    required super.idOrder,
    required super.paid,
    required super.paidStatus,
    required super.priceDelivery,
    required super.priceExtesion,
    required super.status,
    required super.user,
    required super.total,
    required super.withDelivery,
    required super.deliveryID,
    required super.cart,
  });

  factory DocOrder.fromjson(
    Map<String, dynamic> jsonOrder,
  ) {
    return DocOrder(
      createdAt: jsonOrder['createdAt'],
      duration: jsonOrder['duration'],
      idOrder: jsonOrder['_id'],
      paid: jsonOrder['paid'],
      paidStatus: jsonOrder['paidstatus'],
      priceDelivery: jsonOrder['priceDelivery'],
      priceExtesion: jsonOrder['priceExtesion'],
      status: jsonOrder['status'],
      user: jsonOrder['user'],
      total: jsonOrder['total'],
      withDelivery: jsonOrder['withDelivery'],
      deliveryID: jsonOrder['delivery'],
      cart: jsonOrder['cart'],
    );
  }
}

class OrderResModel extends OrderResEntity {
  OrderResModel({
    required super.doc,
    required super.results,
    required super.status,
  });

  factory OrderResModel.fromjson(Map<String, dynamic> jsonOrder) {
    return OrderResModel(
      doc: (jsonOrder['doc'] as List).map((e) => DocOrder.fromjson(e)).toList(),
      results: jsonOrder['results'],
      status: jsonOrder['status'],
    );
  }
}
