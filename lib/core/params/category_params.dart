import 'package:image_picker/image_picker.dart';

class CategoryParams {
  final int? id;
  final String? name;
  final XFile? img;

  CategoryParams({this.id, this.name, this.img});
}
