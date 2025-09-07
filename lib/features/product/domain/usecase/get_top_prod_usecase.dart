
import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';
import 'package:sweet_shop_a/features/product/domain/dom_repo/product_dom_repo.dart';

class GetTopProductsUC {
  late final ProductDomRepo productDomRepo;

  GetTopProductsUC({required this.productDomRepo});

  Future<Either<Failure,ProductResModel>> call() async {
    return await productDomRepo.getTopProducts();
  }
}
