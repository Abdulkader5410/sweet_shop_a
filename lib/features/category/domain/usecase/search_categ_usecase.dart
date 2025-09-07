import 'package:dartz/dartz.dart';
import 'package:sweet_shop_a/core/error/failure.dart';
import 'package:sweet_shop_a/features/category/domain/dom_repo/cate_dom_repo.dart';
import 'package:sweet_shop_a/features/category/domain/entity/categ_res_entity.dart';

class SearchCategUC {
  late final CategDomRepo categDomRepo;

  SearchCategUC({required this.categDomRepo});

  Future<Either<Failure, List<dynamic>>> call(String word) async {
    return await categDomRepo.searchCategs(word);
  }
}
