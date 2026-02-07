import 'package:count_stepper/count_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tech_nest_admin/core/cubits/fetch_categories_cubit/fetch_categories_cubit.dart';
import 'package:tech_nest_admin/core/state/image/image_provider.dart';
import 'package:tech_nest_admin/core/widgets/custom_input_field.dart';
import 'package:tech_nest_admin/core/enums/enums.dart';
import 'package:tech_nest_admin/core/widgets/custom_snack_bar.dart';
import 'package:tech_nest_admin/core/widgets/pick_image_widget.dart';
import 'package:tech_nest_admin/features/products/presentation/cubit/products_cubit.dart';
import 'package:tech_nest_admin/features/products/presentation/models/product_form.dart';

class ProductsDialoge extends ConsumerStatefulWidget {
  final DialogeType _dialogeType;
  final String? initialName;
  final String? initialDescription;
  final double? initialprice;
  final int? initialStock;
  final int? initialCategoryId;

  const ProductsDialoge(
    this._dialogeType, {
    super.key,
    this.initialName,
    this.initialDescription,
    this.initialprice,
    this.initialStock,
    this.initialCategoryId,
  });

  @override
  ConsumerState<ProductsDialoge> createState() => _ProductsDialogeState();
}

class _ProductsDialogeState extends ConsumerState<ProductsDialoge> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;

  late final StepperController _stepperController;

  late final ValueNotifier<int?> _selectedCategoryId;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    context.read<ProductsCubit>().productPicture = null;
    _nameController = TextEditingController(text: widget.initialName);
    _descriptionController = TextEditingController(
      text: widget.initialDescription,
    );
    _priceController = TextEditingController(
      text: widget.initialprice?.toString(),
    );

    _stepperController = StepperController();

    _selectedCategoryId = ValueNotifier<int?>(widget.initialCategoryId);
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();

    _selectedCategoryId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<XFile?>(imageProvider, (previous, next) {
      context.read<ProductsCubit>().productPicture = next;
    });

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16),
      backgroundColor: Colors.transparent,
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: 1),
        duration: const Duration(milliseconds: 900),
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
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.store, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    widget._dialogeType == DialogeType.add
                        ? "Add Product"
                        : "Update Product",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 16),
                  CustomInputField(
                    controller: _nameController,
                    hint: "Product name",
                    lable: "Name",
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Product name is required.";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomInputField(
                    controller: _descriptionController,
                    hint: "Product description",
                    lable: "Description",
                    keyboardType: TextInputType.multiline,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Product description is required.";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomInputField(
                          controller: _priceController,
                          hint: "Product price",
                          lable: "Price",
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Product price is required.";
                            }
                            if (double.tryParse(value) == null) {
                              return "Product price must be a floating number.";
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        children: [
                          Text(
                            "Stock",
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                          CountStepper(
                            controller: _stepperController,
                            defaultValue: widget.initialStock ?? 1,
                            iconColor: Theme.of(context).colorScheme.primary,
                            min: 1,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  BlocConsumer<FetchCategoriesCubit, CategoriesState>(
                    listener: (context, state) {
                      if (state is CategoriesFailed) {
                        customSnackBar(context, message: state.message);
                      }
                    },
                    builder: (context, state) {
                      if (state is CategoriesLoaded) {
                        return ValueListenableBuilder(
                          valueListenable: _selectedCategoryId,
                          builder: (context, value, child) {
                            return DropdownButton<int>(
                              value: value,
                              items: state.categories
                                  .map(
                                    (category) => DropdownMenuItem<int>(
                                      value: category.id,
                                      child: Text(category.name),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {
                                _selectedCategoryId.value = value;
                              },
                              hint: const Text("Choose Category"),
                              icon: const Icon(Icons.category_outlined),
                              isExpanded: true,
                              borderRadius: BorderRadius.circular(20),
                              alignment: AlignmentGeometry.topCenter,
                            );
                          },
                        );
                      }
                      return Center(
                        child: RepaintBoundary(
                          child: SpinKitFadingCircle(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  _dialogeActionButtons(context),
                ],
              ),
            ),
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
        final name = _nameController.text.trim();
        final description = _descriptionController.text.trim();
        final price = _priceController.text.trim();
        if (_formKey.currentState!.validate() &&
            name.isNotEmpty &&
            description.isNotEmpty &&
            price.isNotEmpty &&
            _selectedCategoryId.value != null) {
          Navigator.pop<ProductForm>(
            context,
            ProductForm(
              name: name,
              description: description,
              price: double.tryParse(price) ?? 0.0,
              stock: _stepperController.currentValue,
              categoryId: _selectedCategoryId.value!,
            ),
          );
        } else {
          customSnackBar(context, message: "Please fill all fields");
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
