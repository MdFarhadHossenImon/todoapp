import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:project01/data/services/demo_client.dart';

void main() {
  const base = 'http://server/api/v1';

  test('Demo API creates, moves and deletes tasks', () async {
    final client = DemoApi().client;
    Future<List> tasks(String status) async => jsonDecode(
        (await client.get(Uri.parse('$base/listTaskByStatus/$status')))
            .body)['data'];

    final created = await client.post(
      Uri.parse('$base/createTask'),
      body: jsonEncode({'title': 'Test', 'description': 'A task'}),
    );
    final id = jsonDecode(created.body)['data']['_id'];
    expect((await tasks('New')).first['title'], 'Test');

    await client.get(Uri.parse('$base/updateTaskStatus/$id/Completed'));
    expect((await tasks('New')).any((task) => task['_id'] == id), isFalse);
    expect((await tasks('Completed')).any((task) => task['_id'] == id), isTrue);

    await client.get(Uri.parse('$base/deleteTask/$id'));
    expect((await tasks('Completed')).any((task) => task['_id'] == id), isFalse);
  });
}
