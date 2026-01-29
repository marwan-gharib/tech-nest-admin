import 'package:image_picker/image_picker.dart';

class ProductForm {
  final String name;
  final String description;
  final double price;
  final int stock;
  final int categoryId;
  final XFile? img;

  ProductForm({
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.categoryId,
    this.img,
  });
}
