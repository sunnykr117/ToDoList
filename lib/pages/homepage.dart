import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
// import 'package:todolist/widgets/h_p_task.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, dynamic> taskWithTime = {};

  final List<String> deletedTasks = [];

  final TextEditingController task = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dt = DateTime.now();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "TO DO LIST",
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      onPressed: () {
                        print("Notifications");
                      },
                      icon: Icon(Icons.notifications),
                    ),
                  )
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        label: Center(child: Text('ADD TASKS')),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.orange),
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      autocorrect: true,
                      controller: task,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      String taskText = (task.text).toUpperCase();
                      final formattedTime = DateFormat('hh:mm a').format(dt);
                      if (taskText.isNotEmpty) {
                        setState(
                          () {
                            taskWithTime[taskText] = formattedTime.toString();
                            task.clear();
                          },
                        );
                      }
                    },
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: Card(
                      child: SizedBox(
                        height: 150,
                        width: 120,
                        child: Center(
                          child: Text(
                            '${dt.day}-${dt.month}\n${dt.year}',
                            style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color:
                                    const Color.fromARGB(255, 253, 253, 253)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Card(
                      child: SizedBox(
                        height: 150,
                        child: Column(
                          children: [
                            Stack(
                              children: [
                                Align(
                                  alignment: Alignment.topCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Text(
                                      "TASKS",
                                      style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.topRight,
                                  child: IconButton(
                                    onPressed: () {
                                      Navigator.pushNamed(
                                        context,
                                        '/ongoingtask',
                                        arguments: taskWithTime,
                                      );
                                    },
                                    icon: Icon(Icons.expand),
                                  ),
                                )
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            // HomePageTask(),
                            Expanded(
                              child: ListView.builder(
                                itemCount: taskWithTime.length,
                                itemBuilder: (context, index) {
                                  var task =
                                      taskWithTime.entries.toList()[index];
                                  return ListTile(
                                    leading: Text(
                                      '${index + 1}.',
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 13),
                                    ),
                                    title: Text(
                                      task.key,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    subtitle: Text(
                                      task.value,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    trailing: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          taskWithTime.remove(task.key);
                                          deletedTasks.add(task.key);
                                        });
                                      },
                                      icon: Icon(Icons.delete),
                                      iconSize: 20,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                height: 200,
                margin: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    bottomRight: Radius.circular(25),
                  ),
                ),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Stack(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "DELETED TASKS",
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                onPressed: () async {
                                  final updatedList = await Navigator.pushNamed(
                                    context,
                                    '/deletedtasks',
                                    arguments: deletedTasks,
                                  );
                                  if (updatedList != null) {}
                                },
                                icon: Icon(
                                  Icons.history,
                                ),
                              ),
                            )
                          ],
                        ),
                        Expanded(
                          child: ListView.separated(
                            itemCount: deletedTasks.length,
                            itemBuilder: (context, index) {
                              return ListTile(
                                leading: Text(
                                  deletedTasks[index],
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                trailing: IconButton(
                                  onPressed: () {
                                    final formattedTime =
                                        DateFormat('hh:mm a').format(dt);
                                    setState(() {
                                      taskWithTime[deletedTasks[index]] =
                                          formattedTime.toString();
                                      deletedTasks.removeAt(index);
                                    });
                                  },
                                  icon: Icon(Icons.add),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) {
                              return Divider(
                                color: Colors.grey,
                                thickness: 0.5,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
