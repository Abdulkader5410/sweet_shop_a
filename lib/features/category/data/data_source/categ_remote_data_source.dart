import 'package:sweet_shop_a/core/api/dio_consumer.dart';
import 'package:sweet_shop_a/core/api/endpoints.dart';
import 'package:sweet_shop_a/core/exception/server_exception.dart';
import 'package:sweet_shop_a/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

abstract class CategRemoteDataSource {
  Future<CategResModel> getAllCateg();
  Future<DocCateg> getOneCateg(String name);
  Future<List<dynamic>> searchCateg(String word);
  Future<ProductResModel> getTopProducts();
}

class CategRemoteDataSourceImpl implements CategRemoteDataSource {
  DioConsumer dio;

  CategRemoteDataSourceImpl({required this.dio});

  @override
  Future<CategResModel> getAllCateg() async {
    print("Enter to method");
    try {
      print("Enter try");
      final response = await dio.get(EndPoints.baseUrl + EndPoints.categories);

      print("RESPONSE  ::  $response");

      CategResModel categs = CategResModel.fromjson(response);

      print("categs  ::  $categs");

      return Future.value(categs);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  @override
  Future<DocCateg> getOneCateg(String id) async {
    try {
      final response =
          await dio.get("${EndPoints.baseUrl}${EndPoints.categories}$id");

      // var categ = response.map<DocCateg>((categ) => DocCateg.fromjson(categ));

      DocCateg oneC = DocCateg.fromjson(response['doc']);

      print("DocCateg oneC = DocCateg.fromjson(response); $oneC");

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
  Future<List<dynamic>> searchCateg(String word) async {
    try {
      final response = await dio.get(
          "${EndPoints.baseUrl}${EndPoints.categories}${EndPoints.search}",
          queryParms: {'name': word});

      // var categ = response.map<DocCateg>((categ) => DocCateg.fromjson(categ));

      List<dynamic> seaCategs = response;

      print("DocCateg oneC = DocCateg.fromjson(response); $seaCategs");

      return Future.value(seaCategs);
    } on ServerException catch (e) {
      throw ServerException(errorModel: e.errorModel);
    }
  }

  // @override
  // Future<Unit> addCateg(CategResModel categResModel) async {
  //   try {
  //     final body = ;

  //     await dio.post("${EndPoints.baseUrl}${EndPoints.categories}/",
  //         data: body);

  //     return Future.value(unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }

  // @override
  // Future<Unit> updateCateg(int categId, String name) async {
  //   try {
  //     final body = {
  //       ApiKey.name: name,
  //     };

  //     await dio.put("${EndPoints.baseUrl}${EndPoints.categories}$categId",
  //         data: body);

  //     return Future.value(unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }

  // @override
  // Future<Unit> deleteCateg(String categId) async {
  //   try {
  //     await dio.delete("${EndPoints.baseUrl}${EndPoints.categories}$categId");
  //     return Future(() => unit);
  //   } on DioException catch (e) {
  //     handleEx(e);
  //     return Future(() => unit);
  //   }
  // }
}
