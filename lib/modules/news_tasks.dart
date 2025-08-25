import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/components/constants.dart';
import 'package:todo_app/components/shared/cubit/cubit.dart';
import 'package:todo_app/components/shared/cubit/states.dart';

import '../components/components.dart';

class NewsTasks extends StatelessWidget {
  const NewsTasks({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<AppCubit , AppStates>(
      builder: (BuildContext context, state)
      {
        return ConditionalBuilder(
          condition:AppCubit.get(context).newTasks.length>0 ,
          builder: (BuildContext context) => ListView.separated(
              itemBuilder: (context , index) =>buildTaskItem(AppCubit.get(context).newTasks[index] , context),
              separatorBuilder: (context , index) => Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
                child: Column(

                  children: [
                    SizedBox(
                      height: 5.0,
                    ),
                    Container(
                      height: 1,
                      color: Colors.grey[400],
                    ),
                    SizedBox(
                      height: 5.0,
                    )
                  ],
                ),
              ),
              itemCount: AppCubit.get(context).newTasks.length),
          fallback: (BuildContext context) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children:
            [
              Icon(Icons.menu,color: Colors.grey,size: 80.0,),
              Text('Please add new tasks', style: TextStyle(
                fontSize: 15.0,
                color: Colors.grey
              ),)
            ],),
          ),
        );
      },
      listener: (BuildContext context, state) {  },
    );
  }
}
