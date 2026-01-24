import 'dart:io';

class CategoryParams {
  final int id;
  final String name;
  final File? img;

  CategoryParams({required this.id, required this.name, this.img});
}
