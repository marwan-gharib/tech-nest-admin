import 'package:flutter_riverpod/legacy.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tech_nest_admin/core/di/injection_container.dart';

class CategoryImageNotifire extends StateNotifier<XFile?> {
  final ImagePicker _picker;

  CategoryImageNotifire(this._picker) : super(null);

  Future<void> pickImage() async {
    final img = await _picker.pickImage(source: ImageSource.gallery);

    if (img != null) {
      state = img;
    }
  }

  void clear() {
    state = null;
  }
}

final StateNotifierProvider<CategoryImageNotifire, XFile?>
categoryImageProvider =
    StateNotifierProvider.autoDispose<CategoryImageNotifire, XFile?>(
      (ref) => CategoryImageNotifire(sl<ImagePicker>()),
    );
