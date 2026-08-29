import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/search/domain/usecases/search-params.dart';
import 'package:coffee_app/Features/search/presentation/manager/search-bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Search extends StatelessWidget {
  final List<DrinksEntity> alldrinks;
  const Search({super.key, required this.alldrinks});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: const Color(0xFFEFEEEE),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
      ),
      onChanged: (value) {
        context.read<SearchBloc>().searchDrink(
          SearchParams(query: value, drinks: alldrinks),
        );
      },
    );
    
  }
}
