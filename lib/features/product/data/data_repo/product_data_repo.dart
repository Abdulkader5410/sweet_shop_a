
import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/core/errors/exceptions.dart';
import 'package:sweet_shop_a/features/product/data/data_source/product_remote_data_source.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';
import 'package:sweet_shop_a/features/product/domain/dom_repo/product_dom_repo.dart';

class ProductDataRepo extends ProductDomRepo {
  final ProductRemoteDataSource remoteDataSource;

  ProductDataRepo({
    required this.remoteDataSource,
  });

  // @override
  // Future<Either<Failure, Unit>> deleteProduct(String ProductId) async {
  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.deleteProduct(ProductId);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }

  @override
  Future<Either<Failure, ProductResModel>> getAllProduct(String idC) async {
    // if (await networkinfo.isConnected) {
    try {
      final remoteProducts = await remoteDataSource.getAllProduct(idC);

      return Right(remoteProducts);
    } on ServerDioException {
      return Left(ServerFailure());
    }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  @override
  Future<Either<Failure, DocProduct>> getOneProduct(String id) async {
    // if (await networkinfo.isConnected) {
      try {
        final remoteProduct = await remoteDataSource.getOneProduct(id);

        return Right(remoteProduct);
      } on ServerDioException {
        return Left(ServerFailure());
      }
    // } else {
    //   return Left(EmptyFailure());
    // }
  }

  @override
  Future<Either<Failure,ProductResModel>> getTopProducts() async {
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
  Future<Either<Failure, List>> searchProducts(String word) async{
    try {
      final seacProd = await remoteDataSource.searchProducts(word);

      return Right(seacProd);
    } on ServerDioException {
      return Left(ServerFailure());
    }
  }



  // @override
  // Future<Either<Failure, Unit>> updateProduct(int ProductId, String name) async {

  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.updateProduct(ProductId, name);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }


  //  @override
  // Future<Either<Failure, Unit>> addProduct(ProductResModel ProductResModel) async {

  //   // if (await networkinfo.isConnected) {
  //     try {
  //       remoteDataSource.addProduct(ProductResModel);
  //       return const Right(unit);
  //     } on ServerException {
  //       return Left(ServerFailure());
  //     }
  //   // } else {
  //   //   return Left(OfflineFailure());
  //   // }
  // }
  
 
}
