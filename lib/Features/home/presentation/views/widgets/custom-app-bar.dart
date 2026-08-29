

import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      //  child: Padding(
      //        padding: const EdgeInsets.all(48
      //        ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                "Menu",
                style: TextStyle(
                  color: KPrimaryColor,
                  fontWeight: FontWeight(500),
                  fontSize: 32,
                  fontFamily: 'Poppins',
                ),
              ),
              Icon(Icons.person_off_outlined, color: Colors.amber),
            ],
          ),
        ],
      ),
    );
  }
}
