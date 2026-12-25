import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/testing.dart';

/// Turn this on with: flutter run --dart-define=DEMO_MODE=true
///
/// The app then answers its own requests with sample data, so it works without
/// the server. Tasks live in memory and reset when the app restarts.
const bool demoMode = bool.fromEnvironment('DEMO_MODE');

class DemoApi {
  final Map<String, dynamic> _user = {
    '_id': 'demo-user',
    'email': 'demo@example.com',
    'firstName': 'Demo',
    'lastName': 'User',
    'mobile': '01700000000',
    'photo': '',
  };

  final List<Map<String, dynamic>> _tasks = [
    _task('1', 'Finish the app README', 'Add screenshots and a demo link', 'New'),
    _task('2', 'Practice Flutter animations', 'Try Hero and AnimatedList', 'New'),
    _task('3', 'Prepare for the exam', 'Revise chapters 4 to 6', 'Progress'),
    _task('4', 'Set up the GitHub repo', 'Push the first version', 'Completed'),
    _task('5', 'Buy a new domain', 'Not needed any more', 'Cancelled'),
  ];
  int _nextTaskId = 6;

  static Map<String, dynamic> _task(
      String id, String title, String description, String status) {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'status': status,
      'email': 'demo@example.com',
      'createdDate': DateTime.now().toIso8601String(),
    };
  }

  MockClient get client => MockClient(_handle);

  Future<Response> _handle(Request request) async {
    final path = request.url.pathSegments;
    final Map<String, dynamic> body =
        request.method == 'POST' ? jsonDecode(request.body) ?? {} : {};

    // The endpoint is the part of the path after the API's base URL.
    final start = path.indexWhere(_endpoints.contains);
    if (start == -1) return Response('Not found', 404);
    final args = path.sublist(start + 1);

    switch (path[start]) {
      case 'registration':
      case 'profileUpdate':
        body.remove('password');
        _user.addAll(body);
        return _success(_user);
      case 'login':
        _user['email'] = body['email'];
        return _success(_user, token: 'demo-token');
      case 'createTask':
        final task = _task(
            '${_nextTaskId++}', body['title'], body['description'], 'New');
        _tasks.insert(0, task);
        return _success(task);
      case 'listTaskByStatus':
        return _success(
            _tasks.where((task) => task['status'] == args.first).toList());
      case 'taskStatusCount':
        final counts = <String, int>{};
        for (final task in _tasks) {
          counts.update(task['status'], (sum) => sum + 1, ifAbsent: () => 1);
        }
        return _success([
          for (final entry in counts.entries)
            {'_id': entry.key, 'sum': entry.value},
        ]);
      case 'updateTaskStatus':
        _tasks.firstWhere((task) => task['_id'] == args[0])['status'] = args[1];
        return _success(null);
      case 'deleteTask':
        _tasks.removeWhere((task) => task['_id'] == args.first);
        return _success(null);
      default: // Password recovery steps
        return _success('Done');
    }
  }

  static const _endpoints = {
    'registration',
    'login',
    'createTask',
    'listTaskByStatus',
    'taskStatusCount',
    'updateTaskStatus',
    'deleteTask',
    'profileUpdate',
    'RecoverVerifyEmail',
    'RecoverVerifyOtp',
    'RecoverResetPassword',
  };

  Response _success(Object? data, {String? token}) {
    return Response(
      jsonEncode({
        'status': 'success',
        'data': data,
        if (token != null) 'token': token,
      }),
      200,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }
}
