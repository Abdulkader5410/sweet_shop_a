// ignore: must_be_immutable
import 'package:sweet_shop_a/features/order/entity/adds%20entity/adds_entity.dart';
import 'package:sweet_shop_a/features/order/entity/adds%20entity/doc_adds_entity.dart';
import 'package:sweet_shop_a/features/order/entity/all%20orders%20entity/doc_order_entity.dart';
import 'package:sweet_shop_a/features/order/entity/all%20orders%20entity/order_entity.dart';

class DocAdds extends DocAddsEntity {
  DocAdds({
    required super.image,
    required super.idAdd,
    required super.idO,
    required super.description,
  });

  factory DocAdds.fromjson(
    Map<String, dynamic> jsonAdds,
  ) {
    return DocAdds(
      description: jsonAdds['description'],
      idAdd: jsonAdds['_id'],
      idO: jsonAdds['order'],
      image: jsonAdds['image'],
    );
  }
}

class AddsResModel extends AddsResEntity {
  AddsResModel({
    required super.doc,
    required super.results,
    required super.status,
  });

  factory AddsResModel.fromjson(Map<String, dynamic> jsonAdds) {
    return AddsResModel(
      doc: (jsonAdds['doc'] as List).map((e) => DocAdds.fromjson(e)).toList(),
      results: jsonAdds['results'],
      status: jsonAdds['status'],
    );
  }
}
