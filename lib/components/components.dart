import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/components/shared/cubit/cubit.dart';

Widget buildTaskItem(Map model , context) =>Dismissible(
  key: Key(model['id'].toString()),
  child: Padding(
    padding: const EdgeInsets.all(15.0),
    child: Row(
      children:
      [
        CircleAvatar(
          radius: 50.0,
          backgroundColor:Colors.blue,
          child: Text('${model ['time']}',
            style: TextStyle(
                fontSize: 20,
                color: Colors.white
            ),),
        ),
        SizedBox(
          width: 10.0,
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children:
            [
              Text('${model ['title']}',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize:15,
                ),),
              Text('${model ['date']}',
                style: TextStyle(
                  fontSize:10,
                  color: Colors.grey,
                ),)
            ],
          ),
        ),

        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children:
            [
              IconButton(onPressed: ()
              {
                AppCubit.get(context).updateData(status: 'done', id:model['id']);
              },
                icon: Icon(Icons.done_outline),color:Colors.green,),
              IconButton(onPressed: ()
              {
                AppCubit.get(context).updateData(status: 'archive', id: model['id']);
              },
                icon: Icon(Icons.archive),color:Colors.grey,),
            ],
          ),
        )
      ],
    ),
  ),
  onDismissed: (direction)
  {
    AppCubit.get(context).deleteData(id: model['id']);
  },
);