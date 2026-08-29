import 'package:coffee_app/Features/add-to-cart/presentation/views/cart.dart';
import 'package:coffee_app/Features/categories/presentation/manager/categories-cubit.dart';
import 'package:coffee_app/Features/home/presentation/views/home-view-body.dart';
import 'package:coffee_app/Features/profile/data/domain/presentation/manager/views/profile.dart';

import 'package:coffee_app/utiles/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtomNavBar extends StatefulWidget {
  const ButtomNavBar({super.key});


  @override
  State<ButtomNavBar> createState() => _ButtomNavBarState();
}

int currentIndex = 0;
List<Widget> Screens = [HomeViewBody(), Cart(), ProfilePage()];

class _ButtomNavBarState extends State<ButtomNavBar> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Color(0xBA8F8787),
        selectedItemColor: KPrimaryColor,
        backgroundColor: KSecondryColor,
        selectedIconTheme: CupertinoIconThemeData(size: 32),
        currentIndex: currentIndex,
        onTap: (index) {
          if (index == 0) {
            context.read<CategoriesCubit>().resetCategory();
          }
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
          // BottomNavigationBarItem(icon: Icon(Icons.search),label: 'search'),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.cart),
            label: 'cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'),
        ],

        showSelectedLabels: false,
        showUnselectedLabels: false,
      ),
    );
    
  }
}
