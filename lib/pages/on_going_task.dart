import 'package:flutter/material.dart';

class OnGoingTask extends StatelessWidget {
  const OnGoingTask({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> mapData =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: Text("ON-GOING TASKS"),
      ),
      body: Center(
        child: ListView.separated(
          itemBuilder: (context, index) {
            var entry = mapData.entries.elementAt(index);
            return ListTile(
              leading: Text('${index + 1}'),
              title: Text(entry.key),
              subtitle: Text(entry.value),
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return Divider(
              height: 10,
              thickness: 2,
            );
          },
          itemCount: mapData.length,
        ),
      ),
    );
  }
}
