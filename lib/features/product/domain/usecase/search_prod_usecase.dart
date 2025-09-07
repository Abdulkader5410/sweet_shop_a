import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_a/features/category/domain/entity/categ_res_entity.dart';
import 'package:sweet_shop_a/features/product/domain/dom_repo/product_dom_repo.dart';

class SearchProdUC {
  late final ProductDomRepo productDomRepo;

  SearchProdUC({required this.productDomRepo});

  Future<Either<Failure, List<dynamic>>> call(String word) async {
    return await productDomRepo.searchProducts(word);
  }
}
