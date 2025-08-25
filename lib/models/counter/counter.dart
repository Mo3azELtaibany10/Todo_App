import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/models/cubit/cubit.dart';
import 'package:todo_app/models/cubit/states.dart';

class Counter extends StatelessWidget {

  int number = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CounterCubit(),
      child: BlocConsumer<CounterCubit , CounterStates>(
        builder: (BuildContext context, state)
        {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.blue,
              title: Text('Counter',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30.0,
                    color: Colors.white
                ),),
            ),
            body: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children:
                [
                  MaterialButton(onPressed: ()
                  {
                    CounterCubit.get(context).minus();
                  },
                    child: Text('minus',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30.0
                      ),),),
                  Text('${CounterCubit.get(context).counter}',
                    style: TextStyle(
                        fontSize: 40.0,
                        color: Colors.blue
                    ),),
                  MaterialButton(onPressed: ()
                  {
                    CounterCubit.get(context).plus();
                  },
                    child: Text('Plus',
                      style: TextStyle(
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,

                      ),),),
                ],
              ),
            ),
          );
        },
        listener: (BuildContext context, state) {},
      ),
    );
  }


}
