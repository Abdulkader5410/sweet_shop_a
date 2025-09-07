import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

abstract class CategDomRepo {
  Future<Either<Failure, CategResModel>> getAllCateg();
  Future<Either<Failure, DocCateg>> getOneCateg(String id);
  Future<Either<Failure, List<dynamic>>> searchCategs(String word);
  Future<Either<Failure, ProductResModel>> getTopProducts();
  // Future<Either<Failure, Unit>> updateCateg(int categId, String name);
  // Future<Either<Failure, Unit>> deleteCateg(String categId);
  // Future<Either<Failure, Unit>> addCateg(CategResModel categResModel);
}
