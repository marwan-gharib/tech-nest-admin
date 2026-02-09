class Endpoints {
  const Endpoints._();

  static String get baseUrl =>
      "https://nonuniteable-uncontradicted-gennie.ngrok-free.dev/tech-nest-backend/";

  static String get login => "auth/login.php";
  static String get logout => "auth/logout.php";
  static String get validateToken => "auth/validate_token.php";

  static String get productsAdd => "products/add.php";
  static String get productsUpdate => "products/update.php";
  static String get productsList => "products/list.php";
  static String get productsDelete => "products/delete.php";

  static String get categoriesAdd => "categories/add.php";
  static String get categoriesUpdate => "categories/update.php";
  static String get categoriesList => "categories/list.php";
  static String get categoriesDelete => "categories/delete.php";
}
