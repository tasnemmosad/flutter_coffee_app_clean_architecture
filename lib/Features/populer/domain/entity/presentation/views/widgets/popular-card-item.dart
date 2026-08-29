import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-cubit.dart';
import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/item-detailes/presentation/views/item-detailes.dart';
import 'package:coffee_app/utiles/drink-images.dart';
import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopularCardItem extends StatelessWidget {
  const PopularCardItem({super.key, required this.drink});

  final DrinksEntity drink;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) {
              return BlocProvider.value(
                value: context.read<CartCubit>(),
                child: ItemDetailes(drink: drink),
              );
            },
          ),
        );
      },
      child: Container(
        width: 158,

        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFEFEEEE),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                getDrinkImage(drink.name),
                height: 80,
                width: 80,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 2),

            Text(
              drink.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: KPrimaryColor,
                fontSize: 16,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w400,
                fontStyle: FontStyle.normal,
              ),
            ),

            const SizedBox(height: 2),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${drink.price} EGP',
                  style: const TextStyle(color: Color(0xffD9C61C)),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: KPrimaryColor,
                  ),
                  child: Icon(Icons.add, color: KSecondryColor),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
