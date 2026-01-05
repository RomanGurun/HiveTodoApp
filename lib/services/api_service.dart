import '../models/todo_model.dart';

class ApiService {
  // Simulates fetching data from a remote server
  Future<List<Todo>> fetchRemoteTodos() async {
    await Future.delayed(const Duration(seconds: 2));
    return [
      Todo(id: '1', title: 'Connect to Hive', subtitle: 'Setup local DB persistence'),
      Todo(id: '2', title: 'Implement MVVM', subtitle: 'Separate UI from logic layers'),
    ];
  }
}