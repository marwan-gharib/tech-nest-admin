class Endpoints {
  const Endpoints._();

  static String get baseUrl =>
      "http://192.168.1.13/e-commerce_backend_php/api/admin/";

  static String get login => "auth/login.php";
  static String get logout => "auth/logout.php";
  static String get validateToken => "auth/validate_token.php";

  static String get productsAdd => "products/add.php";
  static String get productsUpdate => "products/upgate.php";
  static String get productsList => "products/list.php";
  static String get productsDelete => "products/delete.php";

  static String get categoriesAdd => "categories/add.php";
  static String get categoriesUpdate => "categories/upgate.php";
  static String get categoriesList => "categories/list.php";
  static String get categoriesDelete => "categories/delete.php";
}
