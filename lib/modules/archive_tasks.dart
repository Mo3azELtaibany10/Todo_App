import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../components/components.dart';
import '../components/shared/cubit/cubit.dart';
import '../components/shared/cubit/states.dart';

class ArchiveTasks extends StatelessWidget {
  const ArchiveTasks({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit , AppStates>(
      builder: (BuildContext context, state)
      {
        return ConditionalBuilder(
          condition: AppCubit.get(context).archiveTasks.length > 0,
          builder: (BuildContext context) => ListView.separated(
              itemBuilder: (context , index) =>buildTaskItem(AppCubit.get(context).archiveTasks[index] , context),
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
              itemCount: AppCubit.get(context).archiveTasks.length),
          fallback: (BuildContext context) => Center(
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
              children:
              [
                Icon(CupertinoIcons.archivebox_fill, color: Colors.grey,size: 80.0,),
                Text('Your finished tasks live here' , style: TextStyle(
                    fontSize: 15.0,
                    color: Colors.grey
                ))
              ],
            ),
          ),
        );
      },
      listener: (BuildContext context, state) {  },
    );
  }
}
