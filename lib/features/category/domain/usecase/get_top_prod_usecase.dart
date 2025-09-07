import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';

class GetTopProductsUC {
  late final CategDomRepo categDomRepo;

  GetTopProductsUC({required this.categDomRepo});

  Future<Either<Failure, ProductResModel>> call() async {
    return await categDomRepo.getTopProducts();
  }
}
