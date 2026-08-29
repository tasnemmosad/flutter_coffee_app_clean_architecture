import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-cubit.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-state.dart';
import 'package:coffee_app/utiles/drink-images.dart';
import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KSecondryColor,
      body: SafeArea(
        child: Center(
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
            ),
            child: BlocBuilder<CartCubit, CartState>(
              builder: (context, state) {
                if (state is CartLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is CartError) {
                  return Center(child: Text(state.errorMessage));
                }

                if (state is CartSuccess) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${state.totalQuantity} items in cart',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                          color: KPrimaryColor,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(
                        child: ListView.separated(
                          itemCount: state.cartItems.length,
                          separatorBuilder: (context, index) {
                            return const SizedBox(height: 18);
                          },
                          itemBuilder: (context, index) {
                            final item = state.cartItems[index];

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 82,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    color: KSecondryColor,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Image.asset(
                                    getDrinkImage(item.name),
                                    fit: BoxFit.contain,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 13,
                                          color: KPrimaryColor,
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      Text(
                                        '${item.price} EGP',
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.amberAccent,
                                        ),
                                      ),

                                      const SizedBox(height: 18),

                                      Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              if (item.quantity > 1) {
                                                final updatedItem = CartEntity(
                                                  name: item.name,
                                                  image: item.image,
                                                  price: item.price,
                                                  quantity: item.quantity - 1,
                                                  addOnes: item.addOnes,
                                                );

                                                context
                                                    .read<CartCubit>()
                                                    .updateCartItem(
                                                      updatedItem,
                                                    );
                                              }
                                            },
                                            child: const Icon(
                                              Icons.remove_circle_outline,
                                              size: 21,
                                              color: KPrimaryColor,
                                            ),
                                          ),

                                          const SizedBox(width: 12),

                                          Text(
                                            '${item.quantity}',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),

                                          const SizedBox(width: 12),

                                          GestureDetector(
                                            onTap: () {
                                              final updatedItem = CartEntity(
                                                name: item.name,
                                                image: item.image,
                                                price: item.price,
                                                quantity: item.quantity + 1,
                                                addOnes: item.addOnes,
                                              );

                                              context
                                                  .read<CartCubit>()
                                                  .updateCartItem(updatedItem);
                                            },
                                            child: const Icon(
                                              Icons.add_circle_outline,
                                              size: 21,
                                              color: KPrimaryColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (item.addOnes.isNotEmpty)
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: item.addOnes.map((AddOnes) {
                                            return Row(
                                              children: [
                                                Text(
                                                  'with \n${AddOnes.name}',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.blueGrey,
                                                  ),
                                                ),
                                                Image.asset(AddOnes.image),
                                              ],
                                            );
                                          }).toList(),
                                        ),
                                    ],
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    context.read<CartCubit>().removeCartItem(
                                      item,
                                    );
                                  },
                                  child: const Icon(
                                    Icons.cancel_outlined,
                                    color: Colors.red,
                                    size: 22,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Order Instruction',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: KPrimaryColor,
                        ),
                      ),

                      const SizedBox(height: 8),

                      TextField(
                        maxLines: 2,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.all(12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total:',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: KPrimaryColor,
                            ),
                          ),
                          Text(
                            '${state.totalPrice} EGP',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.amberAccent,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: KPrimaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Checkout',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),

                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'Back to Menu',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              color: KPrimaryColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
  }
}
