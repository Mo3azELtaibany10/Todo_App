


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:todo_app/components/shared/cubit/cubit.dart';
import 'package:todo_app/components/shared/cubit/states.dart';
import 'package:todo_app/modules/archive_tasks.dart';
import 'package:todo_app/modules/done_tasks.dart';
import 'package:todo_app/modules/news_tasks.dart';
import '../components/constants.dart';

class HomeLayout extends StatefulWidget
{
  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  var titleController = TextEditingController();

  var timeController = TextEditingController();

  var dateController = TextEditingController();

  var scaffoldKey = GlobalKey<ScaffoldState>();

  var formKey = GlobalKey<FormState>();

 // ⬅️ هنا هنخزن الـ database
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AppCubit()..createDatabase(),
      child: BlocConsumer<AppCubit , AppStates>(
        builder: (BuildContext context, AppStates state)
        {
          return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(
              automaticallyImplyLeading: false,
              centerTitle: true,
              backgroundColor: Colors.blue,
              title: Text(
                AppCubit.get(context).title[AppCubit.get(context).currentIndex],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28.0,
                  color: Colors.white,
                ),
              ),
            ),
            body:  AppCubit.get(context).screens[AppCubit.get(context).currentIndex],
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                if (AppCubit.get(context).isBottomSheetShown) {
                  if (formKey.currentState!.validate()) {
                    AppCubit.get(context).insertToDatabase(
                        title: titleController.text,
                        date: dateController.text,
                        time: timeController.text);
                  }
                } else {
                  scaffoldKey.currentState!
                      .showBottomSheet(
                    backgroundColor: Colors.grey[250],
                    elevation: 20.0,
                        (context) => Padding(
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        key: formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Task must not be empty';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.text,
                              controller: titleController,
                              cursorColor: Colors.blue,
                              decoration: const InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.blue,
                                  ),
                                ),
                                labelText: 'Task of Title',
                                floatingLabelStyle:
                                TextStyle(color: Colors.blue),
                                prefixIcon: Icon(Icons.title),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 15.0,
                            ),
                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Time must not be empty';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.datetime,
                              controller: timeController,
                              cursorColor: Colors.blue,
                              decoration: const InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.blue,
                                  ),
                                ),
                                labelText: 'Time of Task',
                                floatingLabelStyle:
                                TextStyle(color: Colors.blue),
                                prefixIcon: Icon(Icons.watch_later),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                              ),
                              onTap: () {
                                showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                ).then((value) {
                                  if (value != null) {
                                    timeController.text =
                                        value.format(context).toString();
                                  }
                                });
                              },
                            ),
                            const SizedBox(
                              height: 15.0,
                            ),
                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Date must not be empty';
                                }
                                return null;
                              },
                              keyboardType: TextInputType.datetime,
                              controller: dateController,
                              cursorColor: Colors.blue,
                              decoration: const InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.blue,
                                  ),
                                ),
                                labelText: 'Date of Task',
                                floatingLabelStyle:
                                TextStyle(color: Colors.blue),
                                prefixIcon: Icon(Icons.calendar_month),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey),
                                ),
                              ),
                              onTap: () {
                                showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime.now(),
                                  lastDate:
                                  DateTime.parse('2026-09-20'),
                                ).then((value) {
                                  if (value != null) {
                                    dateController.text =
                                        DateFormat.yMMMd().format(value);
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).closed.then((value) {
                    AppCubit.get(context).changeBottomSheetState(isShow: false, icon: Icons.edit);
                  });
                  setState(() {
                    AppCubit.get(context).changeBottomSheetState(isShow: true, icon: Icons.add);
                  });
                }
              },
              child: Icon(color: Colors.white,
                AppCubit.get(context).fabIcon
              ),
              backgroundColor: Colors.blue,
            ),
            bottomNavigationBar: BottomNavigationBar(
              onTap: (index)
              {
                AppCubit.get(context).changeNavBar(index);
              },
              backgroundColor: Colors.white,
              showUnselectedLabels: true,
              unselectedItemColor: Colors.grey,
              type: BottomNavigationBarType.shifting,
              currentIndex: AppCubit.get(context).currentIndex,
              selectedItemColor: Colors.blue,
              showSelectedLabels: true,
              selectedFontSize: 16,
              unselectedFontSize: 13,
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.menu), label: 'new tasks'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.done_outline), label: 'done tasks'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.archive_outlined), label: 'archive tasks'),
              ],
            ),
          );
        },
        listener: (BuildContext context, AppStates state) {
          if (state is AppGetDatabase && Navigator.canPop(context))
          {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  Future<String> getName() async {
    return 'Moaaz Abdo';
  }

}




