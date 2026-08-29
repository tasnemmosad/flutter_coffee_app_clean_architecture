import 'package:coffee_app/Features/categories/domain/entity/categories-entity.dart';
import 'package:coffee_app/Features/categories/presentation/manager/categories-cubit.dart';
import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryList extends StatelessWidget {
  CategoryList({super.key});

  final List<CategoriesEntity> categories = [
    CategoriesEntity(
      CategorieyName: 'All',
      image: 'assets/images/ok (2).png',
      id: 'all',
    ),
    CategoriesEntity(
      CategorieyName: 'cappucino',

      image: 'assets/images/2.png',

      id: 'cappucino',
    ),

    CategoriesEntity(
      CategorieyName: 'Espresso',

      image: 'assets/images/Capucino 1 (2).png',
      id: 'Espresso',
    ),
    CategoriesEntity(
      CategorieyName: ' Latte',
      image: 'assets/images/2.png',
      id: 'Creamy Latte',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, String>(
      builder: (context, selectedId) {
        return SizedBox(
          height: 90,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) {
              return const SizedBox(width: 12);
            },
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = selectedId == category.id;

              return GestureDetector(
                onTap: () {
                  context.read<CategoriesCubit>().selectedCategory(category.id);
                },
                child: SizedBox(
                  width: 70,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: isSelected ? KPrimaryColor : KSecondryColor,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Image.asset(
                            category.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        category.CategorieyName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
