import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-cubit.dart';
import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/Features/item-detailes/presentation/views/item-detailes.dart';
import 'package:coffee_app/utiles/drink-images.dart';
import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.drink,
  });

  final DrinksEntity drink;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider.value(
              value: context.read<CartCubit>(),
              child: ItemDetailes(
                drink: drink,
              ),
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color:const Color(0xFFEFEEEE),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Image.asset(
              getDrinkImage(drink.name),
              height: 90,
              width: 70,
              fit: BoxFit.contain,
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    drink.name,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${drink.price} EGP',
                    style: const TextStyle(
                      color: Colors.yellow,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.add,
              color: KPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}