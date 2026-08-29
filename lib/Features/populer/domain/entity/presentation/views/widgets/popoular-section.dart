
import 'package:coffee_app/Features/home/presentation/manager/home-cubit.dart';
import 'package:coffee_app/Features/home/presentation/manager/home-state.dart';
import 'package:coffee_app/Features/populer/domain/entity/presentation/views/widgets/popular-card-item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopularSection extends StatelessWidget {
  const PopularSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is HomeError) {
          return Center(
            child: Text(state.errorMessage),
          );
        }

        if (state is HomeSuccess) {
          final drinks = state.populardrinks;

          return SizedBox(
            height: 155,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: drinks.length,
              itemBuilder: (context, index) {
                return PopularCardItem(
                  drink: drinks[index],
                );
              },
            ),
          );
        }

        return const SizedBox();
      },
    );
  }
}