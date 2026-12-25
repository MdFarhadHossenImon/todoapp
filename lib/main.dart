import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:project01/app.dart';
import 'package:project01/data/services/demo_client.dart';

void main() {
  if (demoMode) {
    final api = DemoApi();
    runWithClient(() => runApp(const TaskManagerApp()), () => api.client);
  } else {
    runApp(const TaskManagerApp());
  }
}
