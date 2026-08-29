import 'package:coffee_app/Features/add-to-cart/domain/entity/add-ones-entity.dart';
import 'package:coffee_app/Features/add-to-cart/domain/entity/cart-entity.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-cubit.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/views/cart.dart';
import 'package:coffee_app/Features/home/domain/entity/drinks-entity.dart';
import 'package:coffee_app/utiles/drink-images.dart';
import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemDetailes extends StatefulWidget {
  const ItemDetailes({super.key, required this.drink});

  final DrinksEntity drink;

  @override
  State<ItemDetailes> createState() => _ItemDetailesState();
}

class _ItemDetailesState extends State<ItemDetailes> {
  int quanitity = 1;
  late int totalPrice;
  List<AddOnesEntity> selectedAddOnes = [];
  @override
  void initState() {
    super.initState();
    totalPrice = widget.drink.price;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 360,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff421E1E), Color(0xB56D4934)],
                  begin: FractionalOffset(0.0, 0.4),
                  end: Alignment.topRight,
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),

                    Expanded(
                      child: Center(
                        child: Image.asset(
                          getDrinkImage(widget.drink.name),
                          height: 310,
                          width: 310,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Transform.translate(
              offset: const Offset(0, -50),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(60)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: 45,
                          width: 103,
                          decoration: BoxDecoration(
                            color: KPrimaryColor,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.star, color: Colors.amber),
                              const SizedBox(width: 5),
                              Text(
                                widget.drink.rating.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Text(
                          '${totalPrice} EGP',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          widget.drink.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: KPrimaryColor,
                            fontFamily: 'Poppins',
                          ),
                        ),

                        const SizedBox(width: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: KPrimaryColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  if (quanitity > 1) {
                                    setState(() {
                                      quanitity--;
                                      totalPrice =
                                          totalPrice - (widget.drink.price);
                                    });
                                  }
                                },
                                icon: Icon(
                                  Icons.remove,
                                  color: KSecondryColor,
                                  size: 25,
                                ),
                              ),
                            ),

                            const SizedBox(width: 15),

                            Text(
                              '$quanitity',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Container(
                              decoration: BoxDecoration(
                                color: KPrimaryColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    quanitity++;
                                    totalPrice =
                                        totalPrice + (widget.drink.price);
                                  });
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: KSecondryColor,
                                  size: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Text(
                      widget.drink.description,
                      style: const TextStyle(
                        color: Color.fromARGB(255, 133, 94, 88),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const SizedBox(height: 25),

                    const Text(
                      'Add Ons',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.asset(
                                  'assets/images/boba (1).png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            Positioned(
                              right: -5,
                              bottom: -5,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: KPrimaryColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    final addOnes = AddOnesEntity(
                                      name: 'Boba',
                                      image: 'assets/images/boba (1).png',
                                    );
                                    setState(() {
                                      if (!selectedAddOnes.any(
                                        (item) => item.name == addOnes.name,
                                      )) {
                                        selectedAddOnes.add(addOnes);
                                      }
                                    });
                                  },
                                  icon: Icon(Icons.add),

                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.asset(
                                  'assets/images/keju (1).png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            Positioned(
                              right: -5,
                              bottom: -5,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: KPrimaryColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.add),
                                  onPressed: () {
                                    final AddOnes = AddOnesEntity(
                                      name: 'keju',
                                      image: 'assets/images/keju (1).png',
                                    );

                                    setState(() {
                                      if (!selectedAddOnes.any(
                                        (item) => item.name == AddOnes.name,
                                      )) {
                                        selectedAddOnes.add(AddOnes);
                                      }
                                    });
                                  },
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.asset(
                                  'assets/images/B_Brown-Sugar (1).png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            Positioned(
                              right: -5,
                              bottom: -5,
                              child: Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: KPrimaryColor,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    final AddOnes = AddOnesEntity(
                                      name: 'B_Brown-Sugar',
                                      image:
                                          'assets/images/B_Brown-Sugar (1).png',
                                    );
                                    if (!selectedAddOnes.any(
                                      (item) => item.name == AddOnes.name,
                                    )) {
                                      selectedAddOnes.add(AddOnes);
                                    }
                                  },
                                  icon: Icon(Icons.add),
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () async {
                          final item = CartEntity(
                            name: widget.drink.name,
                            price: widget.drink.price,
                            quantity: quanitity,
                            image: widget.drink.image,
                            addOnes: selectedAddOnes,
                          );

                          await context.read<CartCubit>().addToCart(item);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<CartCubit>(),
                                child: Cart(),
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: KPrimaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        child: Text(
                          'Add to Cart',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                            fontSize: 20,
                            color: KSecondryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
