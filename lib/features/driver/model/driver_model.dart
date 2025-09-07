// ignore: must_be_immutable
import 'package:sweet_shop_a/features/driver/entity/driver_entity.dart';
import 'package:sweet_shop_a/features/driver/entity/doc_driver_entity.dart';

class DocDriver extends DocDriverEntity {
  DocDriver({
    required super.name,
    required super.ratingsAverage,
    required super.id,
    required super.phone,
    required super.ratingsQuantity,
  });

  factory DocDriver.fromjson(Map<String, dynamic> jsonCateg) {
    return DocDriver(
      id: jsonCateg['_id'],
      name: jsonCateg['name'],
      ratingsAverage: jsonCateg['ratingsAverage'],
      phone: jsonCateg['phone'],
      ratingsQuantity: jsonCateg['ratingsQuantity'],
    );
  }
}

class DriverResModel extends DriverResEntity {
  DriverResModel(
      {required super.doc, required super.results, required super.status});
  factory DriverResModel.fromjson(Map<String, dynamic> jsonCateg) {
    return DriverResModel(
      doc: (jsonCateg['doc'] as List)
          .map((e) => DocDriver.fromjson(e))
          .toList(),
      results: jsonCateg['results'],
      status: jsonCateg['status'],
    );
  }
}
