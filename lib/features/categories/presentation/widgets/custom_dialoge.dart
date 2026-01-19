import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tech_nest_admin/core/theme/app_text_styles.dart';
import 'package:tech_nest_admin/core/widgets/custom_input_field.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/features/categories/presentation/riverpod/category_image_notifire.dart';
import 'package:tech_nest_admin/features/categories/presentation/widgets/pick_image_widget.dart';

class CustomDialoge extends StatefulWidget {
  const CustomDialoge({super.key});

  @override
  State<CustomDialoge> createState() => _CustomDialogeState();
}

class _CustomDialogeState extends State<CustomDialoge>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _controller;

  @override
  void initState() {
    _controller = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      backgroundColor: Colors.transparent,
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOut,
        builder: (context, value, child) {
          return Transform.scale(scale: value, child: child);
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          width: MediaQuery.of(context).size.width * 0.9,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(blurRadius: 20, color: Colors.black26)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.category, size: 48),
              const SizedBox(height: 12),
              const Text(
                'Add Category',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              CustomInputField(
                controller: _controller,
                hint: "Category name",
                keyboardType: TextInputType.name,
              ),
              const SizedBox(height: 20),
              Consumer(
                builder: (_, ref, child) {
                  final img = ref.watch(categoryImageProvider);

                  context.read<CategoriesCubit>().categoryPicture = img;

                  return Row(
                    mainAxisAlignment: img == null
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.spaceBetween,
                    children: [
                      child!,
                      img != null
                          ? ElevatedButton(
                              onPressed: () {
                                final name = _controller.text.trim();
                                if (name.isNotEmpty) {
                                  Navigator.pop(context, name);
                                }
                              },
                              child: Text(
                                'Add',
                                style: AppTextStyles.buttonStyle,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ],
                  );
                },
                child: const PickImageWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
