// ignore: must_be_immutable
import 'package:sweet_shop_a/features/order/entity/status%20entity/doc_status_entity.dart';
import 'package:sweet_shop_a/features/order/entity/status%20entity/status_entity.dart';

class DocStatus extends DocStatusEntity {
  DocStatus({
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
  });

  factory DocStatus.fromjson(
    Map<String, dynamic> jsonOrder,
  ) {
    return DocStatus(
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
    );
  }
}

class StatusResModel extends StatusResEntity {
  StatusResModel({
    required super.doc,
    required super.status,
  });

  factory StatusResModel.fromjson(Map<String, dynamic> jsonOrder) {
    return StatusResModel(
      doc: DocStatus.fromjson(jsonOrder['doc']),
      status: jsonOrder['status'],
    );
  }
}
