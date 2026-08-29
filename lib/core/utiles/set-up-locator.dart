import 'package:coffee_app/Features/add-to-cart/data/cart-local-data-source.dart';
import 'package:coffee_app/Features/add-to-cart/data/cart-repo-imp.dart';
import 'package:coffee_app/Features/add-to-cart/domain/repos/cart-repo.dart';
import 'package:coffee_app/Features/add-to-cart/domain/usecases/add-to-cart-usecase.dart';
import 'package:coffee_app/Features/add-to-cart/domain/usecases/remove-from-cart-usecase.dart';
import 'package:coffee_app/Features/add-to-cart/domain/usecases/update-cart-usecase.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-cubit.dart';
import 'package:coffee_app/Features/add-to-cart/presentation/manager/cart-state.dart';
import 'package:coffee_app/Features/home/data/data_sources/home-remote-data-source.dart';
import 'package:coffee_app/Features/home/data/home-repo-impl.dart';
import 'package:coffee_app/Features/home/domain/repos/home-repo.dart';
import 'package:coffee_app/Features/home/domain/usecase/fetch-drinks-usecase.dart';
import 'package:coffee_app/Features/home/domain/usecase/fetch-populer-drinks-usecase.dart';
import 'package:coffee_app/Features/home/domain/usecase/fetch-promotion-usecase.dart';
import 'package:coffee_app/Features/home/presentation/manager/home-cubit.dart';
import 'package:coffee_app/Features/search/domain/usecases/get-searched-drink-usecase.dart';
import 'package:coffee_app/Features/search/presentation/manager/search-bloc.dart';
import 'package:coffee_app/core/utiles/api-service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

void setupLocator() {
  // Dio
  sl.registerLazySingleton<Dio>(() => Dio());
  // ApiService
  sl.registerLazySingleton<ApiService>(() => ApiService(dio: sl<Dio>()));
  //Data Sources
  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImp(apiService: sl<ApiService>()),
  );
  sl.registerLazySingleton<CartLocalDataSource>(() => CartLocalDataSourceImp());
  sl.registerLazySingleton<CartRepo>(
    () => CartRepoImp(cartLocalDataSource: sl<CartLocalDataSource>()),
  );

  // Repositories
  sl.registerLazySingleton<HomeRepo>(
    () => HomeRepoImp(homeRemoteDataSource: sl<HomeRemoteDataSource>()),
  );
  //cubits
  sl.registerLazySingleton<CartCubit>(
    () => CartCubit(
      CartInitial(),
      addToCartUseCase: sl<AddToCartUseCase>(),
      updateCartUseCase: sl<UpdateCartUseCase>(),
      removeFromCartUseCase: sl<RemoveFromCartUseCase>(),
    ),
  );
  sl.registerFactory<HomeCubit>(
    () => HomeCubit(
      fetchPopularDrinksUseCase: sl<FetchPopularDrinksUseCase>(),
      fetchDrinksUseCase: sl<FetchDrinksUseCase>(),
      fetchPromotionDrinksUseCase: sl<FetchPromotionDrinksUseCase>(),
    ),
  );
  //bloc
  sl.registerFactory<SearchBloc>(
    () => SearchBloc(getSearchedDrinkUseCase: sl<GetSearchedDrinkUseCase>()),
  );

  //Use Cases
  sl.registerLazySingleton<AddToCartUseCase>(
    () => AddToCartUseCase(cartrepo: sl<CartRepo>()),
  );
  sl.registerLazySingleton<UpdateCartUseCase>(
    () => UpdateCartUseCase(cartrepo: sl<CartRepo>()),
  );
  sl.registerLazySingleton<RemoveFromCartUseCase>(
    () => RemoveFromCartUseCase(cartrepo: sl<CartRepo>()),
  );
  sl.registerLazySingleton<FetchDrinksUseCase>(
    () => FetchDrinksUseCase(homerepo: sl<HomeRepo>()),
  );
  sl.registerLazySingleton<FetchPopularDrinksUseCase>(
    () => FetchPopularDrinksUseCase(homerepo: sl<HomeRepo>()),
  );
  sl.registerLazySingleton<FetchPromotionDrinksUseCase>(
    () => FetchPromotionDrinksUseCase(homeRepo: sl<HomeRepo>()),
  );
  sl.registerLazySingleton<GetSearchedDrinkUseCase>(
    () => GetSearchedDrinkUseCase(),
  );
}
