
import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

abstract class ProductDomRepo {
  Future<Either<Failure, ProductResModel>> getAllProduct(String idC);
  Future<Either<Failure, DocProduct>> getOneProduct(String id);
  Future<Either<Failure, List<dynamic>>> searchProducts(String word);
  Future<Either<Failure, ProductResModel>> getTopProducts();
  // Future<Either<Failure, Unit>> updateProduct(int ProductId, String name);
  // Future<Either<Failure, Unit>> deleteProduct(String ProductId);
  // Future<Either<Failure, Unit>> addProduct(ProductResModel ProductResModel);
}
