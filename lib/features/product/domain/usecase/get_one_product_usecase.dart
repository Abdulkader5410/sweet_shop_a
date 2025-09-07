import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/product/data/model/product_model.dart';
import 'package:sweet_shop_a/features/product/domain/dom_repo/product_dom_repo.dart';

class GetOneProductUC {
  late final ProductDomRepo productDomRepo;

  GetOneProductUC({required this.productDomRepo});

  Future<Either<Failure, DocProduct>> call(String id) async {
    return await productDomRepo.getOneProduct(id);
  }
}
