import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/category/data/data_source/categ_remote_data_source.dart';
import 'package:sweet_shop_a/features/category/data/model/categ_model.dart';
import 'package:sweet_shop_a/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

class CategDataRepo extends CategDomRepo {
  final CategRemoteDataSource remoteDataSource;

  CategDataRepo({
    required this.remoteDataSource,
  });

  // @override
  // Future<Either<Failure, Unit>> deleteCateg(String categId) async {
  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.deleteCateg(categId);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }

  @override
  Future<Either<Failure, CategResModel>> getAllCateg() async {
    // if (await networkinfo.isConnected) {
    try {
      final remoteCategs = await remoteDataSource.getAllCateg();

      return Right(remoteCategs);
    } on ServerDioException {
      return Left(ServerFailure());
    }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  @override
  Future<Either<Failure, DocCateg>> getOneCateg(String id) async {
    // if (await networkinfo.isConnected) {
      try {
        final remoteCateg = await remoteDataSource.getOneCateg(id);

        return Right(remoteCateg);
      } on ServerDioException {
        return Left(ServerFailure());
      }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  @override
  Future<Either<Failure, ProductResModel>> getTopProducts() async {
    // if (await networkinfo.isConnected) {
    try {
      final remoteTopProd = await remoteDataSource.getTopProducts();

      return Right(remoteTopProd);
    } on ServerDioException {
      return Left(ServerFailure());
    }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }
  
  @override
  Future<Either<Failure, List<dynamic>>> searchCategs(String word) async{
    try {
        final searchCateg = await remoteDataSource.searchCateg(word);

        return Right(searchCateg);
      } on ServerDioException {
        return Left(ServerFailure());
      }
  }



  // @override
  // Future<Either<Failure, Unit>> updateCateg(int categId, String name) async {

  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.updateCateg(categId, name);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }


  //  @override
  // Future<Either<Failure, Unit>> addCateg(CategResModel categResModel) async {

  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.addCateg(categResModel);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }
  
 
}
