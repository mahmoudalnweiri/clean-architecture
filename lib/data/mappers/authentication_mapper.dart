import 'package:clean_archiricture_app/app/constants.dart';
import 'package:clean_archiricture_app/app/extensions.dart';
import 'package:clean_archiricture_app/data/models/models.dart';
import 'package:clean_archiricture_app/domain/entities/login_entity.dart';

extension CustomerMapper on CustomerModel? {
  Customer toDomain() {
    return Customer(
      id: this?.id.orEmpty() ?? Constants.empty,
      name: this?.name.orEmpty() ?? Constants.empty,
      numOfNotifications: this?.numOfNotifications.orZero() ?? Constants.zero,
    );
  }
}

extension ContactsMapper on ContactsModel? {
  Contacts toDomain() {
    return Contacts(
      phone: this?.phone.orEmpty() ?? Constants.empty,
      email: this?.email.orEmpty() ?? Constants.empty,
      link: this?.link.orEmpty() ?? Constants.empty,
    );
  }
}

extension AuthenticationMapper on AuthenticationModel? {
  Authentication toDomain() {
    return Authentication(
      customer: this?.customer.toDomain(),
      contacts: this?.contacts.toDomain(),
    );
  }
}
