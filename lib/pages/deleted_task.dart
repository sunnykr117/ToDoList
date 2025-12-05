import 'package:flutter/material.dart';

class DeletedTask extends StatelessWidget {
  const DeletedTask({super.key});

  @override
  Widget build(BuildContext context) {
    late List<String> deletedTasks;
    deletedTasks = ModalRoute.of(context)!.settings.arguments as List<String>;

    return Scaffold(
      appBar: AppBar(
        title: Text("Deleted Tasks"),
      ),
      body: ListView.separated(
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text('${index + 1}'),
            title: Text(deletedTasks[index]),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            height: 10,
            thickness: 0.5,
          );
        },
        itemCount: deletedTasks.length,
      ),
    );
  }
}
