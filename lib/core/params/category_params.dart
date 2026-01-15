import 'package:image_picker/image_picker.dart';

class CategoryParams {
  final int? id;
  final String? name;
  final XFile? img;

  CategoryParams({required this.id, required this.name, required this.img});
}
