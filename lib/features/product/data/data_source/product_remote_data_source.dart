import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/exception/server_exception.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<ProductResModel> getAllProduct(String idC);
  Future<DocProduct> getOneProduct(String name);
  Future<List<dynamic>> searchProducts(String word);
  Future<ProductResModel> getTopProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  DioConsumer dio;

  ProductRemoteDataSourceImpl({required this.dio});

  @override
  Future<ProductResModel> getAllProduct(String idC) async {
    print("Enter to method");
    try {
      print("Enter try");

      http: //localhost:7000/api/v1.0.0/products?categurie=685bc635b16179cd0cd3b580

      final response = await dio.get(
          "${EndPoints.baseUrl}${EndPoints.products}",
          queryParms: {'categurie': idC});

      print("RESPONSE  ::  $response");

      ProductResModel Products = ProductResModel.fromjson(response);

      print("Products  ::  $Products");

      return Future.value(Products);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<DocProduct> getOneProduct(String id) async {
    try {
      final response =
          await dio.get("${EndPoints.baseUrl}${EndPoints.products}$id");

      // var Product = response.map<DocProduct>((Product) => DocProduct.fromjson(Product));

      DocProduct oneC = DocProduct.fromjson(response['doc']);

      print("DocProduct oneC = DocProduct.fromjson(response); $oneC");

      return Future.value(oneC);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<ProductResModel> getTopProducts() async {
    print("Enter to method");
    try {
      print("Enter try");
      final response = await dio.get(
        EndPoints.baseUrl + EndPoints.products,
      );

      print("RESPONSE TOP PRODS  ::  $response");

      ProductResModel products = ProductResModel.fromjson(response);
      print("TOP ProdResModel  ::  $products");

      return Future.value(products);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<List<dynamic>> searchProducts(String word) async {
    try {
      final response = await dio.get(
          "${EndPoints.baseUrl}${EndPoints.products}${EndPoints.search}",
          queryParms: {'name': word});

      // var Product = response.map<DocProduct>((Product) => DocProduct.fromjson(Product));

      List<dynamic> seacProd = response;

      print("DocProduct oneC = DocProduct.fromjson(response); $seacProd");

      return Future.value(seacProd);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  // @override
  // Future<Unit> addProduct(ProductResModel ProductResModel) async {
  //   try {
  //     final body = ;

  //     await dio.post("${EndPoints.baseUrl}${EndPoints.Productories}/",
  //         data: body);

  //     return Future.value(unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }

  // @override
  // Future<Unit> updateProduct(int ProductId, String name) async {
  //   try {
  //     final body = {
  //       ApiKey.name: name,
  //     };

  //     await dio.put("${EndPoints.baseUrl}${EndPoints.Productories}$ProductId",
  //         data: body);

  //     return Future.value(unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }

  // @override
  // Future<Unit> deleteProduct(String ProductId) async {
  //   try {
  //     await dio.delete("${EndPoints.baseUrl}${EndPoints.Productories}$ProductId");
  //     return Future(() => unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }
}
