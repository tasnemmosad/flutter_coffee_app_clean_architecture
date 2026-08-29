import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesCubit extends Cubit<String> {
    CategoriesCubit() : super('');
  void selectedCategory(String id){
    emit(id);
  }
  void resetCategory() {
  emit('');
}
}
