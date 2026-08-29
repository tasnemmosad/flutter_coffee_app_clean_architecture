import 'package:coffee_app/Features/categories/presentation/categories-list.dart';
import 'package:coffee_app/Features/categories/presentation/manager/categories-cubit.dart';
import 'package:coffee_app/Features/home/presentation/manager/home-cubit.dart';
import 'package:coffee_app/Features/home/presentation/manager/home-state.dart';
import 'package:coffee_app/Features/search/presentation/manager/search-bloc.dart';
import 'package:coffee_app/Features/search/presentation/manager/search-state.dart';
import 'package:coffee_app/Features/home/presentation/views/widgets/custom-app-bar.dart';
import 'package:coffee_app/Features/search/search.dart';
import 'package:coffee_app/Features/sections/views/all-categories-section.dart';
import 'package:coffee_app/Features/sections/views/capicino-section.dart';
import 'package:coffee_app/Features/sections/views/expresso-section.dart';
import 'package:coffee_app/Features/sections/views/latte-section.dart';
import 'package:coffee_app/Features/populer/domain/entity/presentation/views/widgets/popoular-section.dart';
import 'package:coffee_app/Features/promotion/presentation/promotion-widget.dart';
import 'package:coffee_app/core/utiles/set-up-locator.dart';
import 'package:coffee_app/utiles/card-item.dart';
import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (context) {
            final cubit = sl<HomeCubit>();
            cubit.fetchdrinks();
            cubit.fetchpopulardrinks();
            cubit.fetchpromotiondrinks();
            return cubit;
          },
        ),

        BlocProvider<SearchBloc>(create: (context) => sl<SearchBloc>()),
      ],
      child: Scaffold(
        backgroundColor: KSecondryColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomAppBar(),
                const SizedBox(height: 8),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: ((context, state) {
                    if (State is HomeLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is HomeSuccess) {
                      return Search(alldrinks: state.alldrinks);
                    }
                    return const SizedBox(height: 4);
                  }),
                ),

                const SizedBox(height: 4),

                CategoryList(),

                const SizedBox(height: 4),
                Expanded(
                  child: BlocBuilder<SearchBloc, SearchState>(
                    builder: (context, SearchState) {
                      if (SearchState is SearchLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (SearchState is SearchError) {
                        return Center(child: Text(SearchState.Message));
                      }
                      if (SearchState is SearchSuccess) {
                        final drinks = SearchState.results;
                        return ListView.builder(
                          itemCount: drinks.length,
                          itemBuilder: (context, index) {
                            return CardItem(drink: drinks[index]);
                          },
                        );
                      }

                      return BlocBuilder<CategoriesCubit, String>(
                        builder: (context, selectedId) {
                          switch (selectedId) {
                            case 'all':
                              return const AllDrinksSeection();

                            case 'cappucino':
                              return const CapicinoSection();

                            case 'Espresso':
                              return const ExpressoSection();

                            case 'Creamy Latte':
                              return const LatteSection();
                            default:
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Promotion(),

                                  const SizedBox(height: 4),

                                  const Text(
                                    'Popular ',
                                    style: TextStyle(
                                      color: KPrimaryColor,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: 'Poppins',
                                      fontSize: 24,
                                    ),
                                  ),

                                  const PopularSection(),

                                  const SizedBox(height: 20),
                                ],
                              );
                          }
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
