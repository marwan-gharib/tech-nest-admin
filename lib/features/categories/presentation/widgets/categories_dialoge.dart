import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tech_nest_admin/core/state/image/image_provider.dart';
import 'package:tech_nest_admin/core/widgets/custom_input_field.dart';
import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';
import 'package:tech_nest_admin/core/enums/enums.dart';
import 'package:tech_nest_admin/core/widgets/pick_image_widget.dart';

class CategoriesDialoge extends ConsumerStatefulWidget {
  final DialogeType _dialogeType;
  final String? initialName;

  const CategoriesDialoge(this._dialogeType, {super.key, this.initialName});

  @override
  ConsumerState<CategoriesDialoge> createState() => _CategoriesDialogeState();
}

class _CategoriesDialogeState extends ConsumerState<CategoriesDialoge> {
  late final TextEditingController _controller;

  @override
  void initState() {
    _controller = TextEditingController(text: widget.initialName);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<XFile?>(imageProvider, (previous, next) {
      context.read<CategoriesCubit>().categoryPicture = next;
    });

    context.read<CategoriesCubit>().categoryPicture = null;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      backgroundColor: Colors.transparent,
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 1300),
        curve: Curves.easeOut,
        builder: (context, value, child) {
          return Transform.scale(scale: value, child: child);
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          width: MediaQuery.of(context).size.width * 0.9,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(blurRadius: 20, color: Theme.of(context).shadowColor),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.category, size: 48),
              const SizedBox(height: 12),
              Text(
                widget._dialogeType == DialogeType.add
                    ? "Add Category"
                    : "Update Category",
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 16),
              CustomInputField(
                controller: _controller,
                hint: "Category name",
                lable: "Name",
                keyboardType: TextInputType.name,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Category name is required.";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              _dialogeActionButtons(context),
            ],
          ),
        ),
      ),
    );
  }

  Consumer _dialogeActionButtons(BuildContext context) {
    return Consumer(
      builder: (_, ref, child) {
        final img = ref.watch(imageProvider);

        return Row(
          mainAxisAlignment:
              img != null || widget._dialogeType == DialogeType.update
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.end,
          children: [
            child!,
            img != null || widget._dialogeType == DialogeType.update
                ? _dialogeButton(context)
                : const SizedBox.shrink(),
          ],
        );
      },
      child: const PickImageWidget(),
    );
  }

  ElevatedButton _dialogeButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        final name = _controller.text.trim();
        if (name.isNotEmpty) {
          Navigator.pop<String>(context, name);
        }
      },
      child: Text(
        widget._dialogeType == DialogeType.add ? 'Add' : 'Update',
        style: Theme.of(context).textTheme.labelLarge!.copyWith(
          color: Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }
}
