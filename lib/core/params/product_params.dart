import 'dart:io';

class ProductParams {
  final int id;
  final String name;
  final String description;
  final double price;
  final int stock;
  final int categoryId;
  final File? image;

  ProductParams({
    this.id = -1,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.categoryId,
    this.image,
  });
}
