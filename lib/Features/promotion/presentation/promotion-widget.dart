import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';

class Promotion extends StatelessWidget {
  const Promotion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Promotion ',
          style: TextStyle(
            color: KPrimaryColor,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
            fontSize: 24,
          ),
        ),

        const SizedBox(height: 2),

        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 374,
              height: 152,
              decoration: BoxDecoration(
                color: KPrimaryColor,
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(172, 167, 110, 101),
                    Color.fromARGB(123, 83, 55, 50),
                  ],
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Tooday's Offer",
                    style: TextStyle(
                      color: KSecondryColor,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins',
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Free Bottle Of Coffee Latte , on all orders above EGP.200.000",
                    style: TextStyle(
                      color: KSecondryColor,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 0,
              // left: 40,
              top: -30,
              width: 90,
              height: 155,
              child: Image.asset('assets/images/2.png', fit: BoxFit.contain),
            ),
          ],
        ),
      ],
    );
  }
}
