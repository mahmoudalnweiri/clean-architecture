class Customer {
  final String id;
  final String name;
  final int numOfNotifications;

  Customer({
    required this.id,
    required this.name,
    required this.numOfNotifications,
  });
}

class Contacts {
  final String phone;
  final String email;
  final String link;

  Contacts({required this.phone, required this.email, required this.link});
}

class Authentication {
  final Customer? customer;
  final Contacts? contacts;

  Authentication({required this.customer, required this.contacts});
}
