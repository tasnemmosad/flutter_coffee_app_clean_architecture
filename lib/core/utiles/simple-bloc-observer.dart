

import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    // TODO: implement onChange
    log(change.toString());
    super.onChange(bloc, change);
  }
}
