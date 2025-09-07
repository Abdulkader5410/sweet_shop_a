import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_a/features/category/domain/entity/categ_entity.dart';

class GetOneCategeUC {
  late final CategDomRepo categDomRepo;

  GetOneCategeUC({required this.categDomRepo});

  Future<Either<Failure, DocCategEntity>> call(String id) async {
    return await categDomRepo.getOneCateg(id);
  }
}
