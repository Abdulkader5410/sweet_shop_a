
import 'package:sweet_shop_a/features/product/domain/entity/product_entity.dart';
import 'package:sweet_shop_a/features/product/domain/entity/product_res_entity.dart';

class DocProduct extends ProductEntity {
  DocProduct({
    required super.id,
    required super.name,
    required super.description,
    required super.flavor,
    required super.ratingsAverage,
    required super.image,
    required super.size,
    required super.createdAt,
  });

  factory DocProduct.fromjson(Map<String, dynamic> jsonProduct) {
    return DocProduct(
      id: jsonProduct['_id'],
      name: jsonProduct['name'],
      image: jsonProduct['image'],
      flavor: jsonProduct['flavor'],
      ratingsAverage: jsonProduct['ratingsAverage'],
      createdAt: jsonProduct['createdAt'],
      description: jsonProduct['description'],
      size: jsonProduct['size'],
    );
  }
}

class ProductResModel extends ProductResEntity {
  ProductResModel(
      {required super.doc, required super.results, required super.status});
  factory ProductResModel.fromjson(Map<String, dynamic> jsonProduct) {
    return ProductResModel(
      doc: jsonProduct.containsKey('results')
          ? (jsonProduct['doc'] as List).map((e) => DocProduct.fromjson(e)).toList()
          : jsonProduct['doc'],
      results: jsonProduct['results'],
      status: jsonProduct['status'],
    );
  }
}
