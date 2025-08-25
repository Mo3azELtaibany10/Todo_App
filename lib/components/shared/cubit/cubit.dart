import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo_app/components/shared/cubit/states.dart';

import '../../../modules/archive_tasks.dart';
import '../../../modules/done_tasks.dart';
import '../../../modules/news_tasks.dart';

class AppCubit extends Cubit <AppStates>
{
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;

  List<String> title =
  [
    'New Tasks',
    'Done Tasks',
    'Archive Tasks'
  ];

  List<Widget> screens =
  [
    NewsTasks(),
    DoneTasks(),
    ArchiveTasks()
  ];

  void changeNavBar (int index)
  {
    currentIndex = index ;

    emit(AppChangeNavBar());
  }


  Database? database;
  List <Map> newTasks = [];
  List <Map> doneTasks = [];
  List <Map> archiveTasks = [];


  Future<void> createDatabase() async {
    String dbPath = join(await getDatabasesPath(), 'todo.db');
     openDatabase(
      dbPath,
      version: 1,
      onCreate: (database, version) {
        print('database created');
        database.execute(
            'CREATE TABLE tasks (id INTEGER PRIMARY KEY , title TEXT , date TEXT , time TEXT , status TEXT)')
            .then((value) {
          print('Table Created');
        }).catchError((error) {
          print('error when creating table ${error.toString()}');
        });
      },
      onOpen: (database) {
        getDataFromDatabase(database);

        print('database opened');
      },
    ).then((value)
     {
        database = value;
        emit(AppCreateDatabase());
     });
  }

   insertToDatabase(
      {required title,
        required date,
        required time
      }) async {
     await database!.transaction((txn)async{
       txn.rawInsert(
          'INSERT INTO tasks (title , date , time , status) VALUES ("$title" , "$date" , "$time" , "new")')
          .then((value) {
        print('$value inserted successfully');

        emit(AppInsertDatabase());

        getDataFromDatabase(database);
      }).catchError((error) {
        print('error when inserting into new record ${error.toString()}');
      });
    });
  }

  void getDataFromDatabase(database)  {

    newTasks = [];
    doneTasks = [];
    archiveTasks = [];

     database!.rawQuery('SELECT * FROM tasks').then((value) {

       value.forEach((element)
       {

         if (element ['status'] == 'new')
         {
           newTasks.add(element);
         }else if(element ['status'] == 'done')
         {
           doneTasks.add(element);
         } else
         {
           archiveTasks.add(element);
         }
         print(element['status']);
       });

       emit(AppGetDatabase());
     });
  }

  void updateData({required String status , required int id })async
  {
      database!.rawUpdate(
        'UPDATE tasks SET status = ? WHERE  id = ? ',
        ['$status', id]).then((value)
      {
        getDataFromDatabase(database);
          emit(AppUpdateDatabase());
      });

  }

  void deleteData({required int id })async
  {
    database!.rawDelete(
        'DELETE FROM tasks WHERE id = ?', [id],)
        .then((value)
    {
      getDataFromDatabase(database);
      emit(AppDeleteDatabase());
    });

  }


  bool isBottomSheetShown = false;
  IconData fabIcon = Icons.edit;

  void changeBottomSheetState({required bool isShow , required IconData icon})
  {
    isBottomSheetShown = isShow;
    fabIcon = icon;

    emit(AppChangeBottomSheetState());
  }


}