
import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/product/domain/dom_repo/product_dom_repo.dart';
import 'package:sweet_shop_a/features/product/domain/entity/product_res_entity.dart';

class GetAllProductUC {
  late final ProductDomRepo productDomRepo;

  GetAllProductUC({required this.productDomRepo});

  Future<Either<Failure, ProductResEntity>> call(String idC) async {
    return await productDomRepo.getAllProduct(idC);
  }
}
