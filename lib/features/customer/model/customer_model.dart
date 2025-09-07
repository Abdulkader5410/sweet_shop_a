// ignore: must_be_immutable
import 'package:sweet_shop_a/features/customer/entity/customer_entity.dart';
import 'package:sweet_shop_a/features/customer/entity/doc_customer_entity.dart';

class DocCustomer extends DocCustomerEntity {
  DocCustomer({
    required super.name,
    required super.email,
    required super.id,
    required super.phone,
    required super.active,
    required super.role,
  });

  factory DocCustomer.fromjson(Map<String, dynamic> jsonCateg) {
    return DocCustomer(
      id: jsonCateg['_id'],
      name: jsonCateg['name'],
      email: jsonCateg['email'],
      phone: jsonCateg['phone'],
      active: jsonCateg['active'],
      role: jsonCateg['role'],
    );
  }
}

class CustomerResModel extends CustomerResEntity {
  CustomerResModel(
      {required super.doc, required super.results, required super.status});
  factory CustomerResModel.fromjson(Map<String, dynamic> jsonCateg) {
    return CustomerResModel(
      doc: (jsonCateg['doc'] as List)
          .map((e) => DocCustomer.fromjson(e))
          .toList(),
      results: jsonCateg['results'],
      status: jsonCateg['status'],
    );
  }
}
