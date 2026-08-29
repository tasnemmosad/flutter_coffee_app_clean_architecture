import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-cubit.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/views/cart.dart';
import 'package:coffee_app/Features/categories/presentation/manager/categories-cubit.dart';
import 'package:coffee_app/Features/profile/data/domain/presentation/manager/views/profile.dart';
import 'package:coffee_app/Features/search/search.dart';
import 'package:coffee_app/Features/splash/views/widgets/splash-view-body.dart';
import 'package:coffee_app/config/cache/cache-helper.dart';
import 'package:coffee_app/core/utiles/set-up-locator.dart';
import 'package:coffee_app/core/utiles/simple-bloc-observer.dart';
import 'package:coffee_app/utiles/buttom-nav-bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  setupLocator();
  Bloc.observer = SimpleBocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashViewBody(),
      routes: {
        '/splashscreen': (context) => const SplashViewBody(),

        '/homepage': (context) => MultiBlocProvider(
          providers: [
            BlocProvider<CartCubit>(create: (context) => sl<CartCubit>()),
            BlocProvider<CategoriesCubit>(
              create: (context) => CategoriesCubit(),
            ),
          ],
          child: const ButtomNavBar(),
        ),

        '/search': (context) => const Search(alldrinks: []),
        '/cart': (context) => const Cart(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}
