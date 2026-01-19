// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:skeletonizer/skeletonizer.dart';
// import 'package:tech_nest_admin/core/constants/endpoints.dart';
// import 'package:tech_nest_admin/features/categories/domain/entities/categories_entity.dart';
// import 'package:tech_nest_admin/features/categories/presentation/cubit/categories_cubit.dart';

// class CategoriesGrid extends StatelessWidget {
//   const CategoriesGrid({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       physics: BouncingScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 10,
//         mainAxisSpacing: 10,
//       ),
//       itemCount: isLoading ? 12 : categories.length,
//       itemBuilder: (context, i) {
//         final category = !isLoading ? categories[i] : null;

//         return Skeletonizer(
//           enabled: isLoading,
//           child: isLoading
//               ? Card(
//                   child: Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Column(
//                       children: [
//                         Container(
//                           height: 120,
//                           decoration: BoxDecoration(
//                             color: AppColors.enabledBorder,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         const SizedBox(height: 16),
//                         Container(
//                           height: 20,
//                           width: MediaQuery.of(context).size.width * 0.3,
//                           color: AppColors.eye,
//                         ),
//                       ],
//                     ),
//                   ),
//                 )
//               : Card(
//                   key: ValueKey(category.id),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Column(
//                       children: [
//                         SizedBox(
//                           height: 120,
//                           width: MediaQuery.of(context).size.width * 0.5,
//                           child: Image.network(
//                             "${Endpoints.baseUrl}${category.imgUrl}",
//                             loadingBuilder: (context, child, loadingProgress) {
//                               return loadingProgress == null
//                                   ? child
//                                   : Center(
//                                       child: RepaintBoundary(
//                                         child: CircularProgressIndicator(),
//                                       ),
//                                     );
//                             },
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                         SizedBox(height: 16),
//                         Text(category.name),
//                       ],
//                     ),
//                   ),
//                 ),
//         );
//       },
//     );
//   }
// }
