

import 'package:coffee_app/core/utiles/assets.dart';
import 'package:coffee_app/utiles/constants.dart';

import 'package:flutter/material.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xff421E1E),
            Color.fromARGB(255, 160, 133, 119),
          ], 
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 300,
            height: 300,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Image.asset(AssetsData.logo),
          ),
          SizedBox(height: 49),
          Text(
            'Enjoy \nYour Coffee',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight(600),
              fontSize: 38,
              color: KSecondryColor,
              decoration: TextDecoration.none,
            ),
          ),
          SizedBox(height: 49),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: SizedBox(
              width: 150,
              height: 71,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/homepage');
                },
             
                style: ElevatedButton.styleFrom(
                  backgroundColor: KSecondryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  animationDuration: Duration(seconds: 3),
                ),
                   child: Text(
                  'Get Started',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight(600),
                    fontSize: 38,
                    color: KPrimaryColor,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
