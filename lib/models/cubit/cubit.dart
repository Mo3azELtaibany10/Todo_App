// import 'package:bloc/bloc.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:todo_app/models/cubit/states.dart';
//
// class CounterCubit extends Cubit <CounterStates>
// {
//   CounterCubit() : super(CounterInitialState());
//
//   static CounterCubit get(context) => BlocProvider.of(context);
//
//   int counter = 1;
//
//   void Plus()
//   {
//     counter ++;
//     emit(CounterPlusState());
//   }
//
//   void Minus ()
//   {
//     counter --;
//     emit(CounterMinusState());
//   }
//
// }

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/models/cubit/states.dart';

class CounterCubit extends Cubit <CounterStates>
{

  CounterCubit() : super(CounterIntialState());

  static CounterCubit get (context) => BlocProvider.of(context);

  int counter = 0;

  void plus()
  {
    counter ++ ;

    emit(CounterPlusState());
  }

  void minus()
  {
    counter --;

    emit(CounterMinusState());
  }

}