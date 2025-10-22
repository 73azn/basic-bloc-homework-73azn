part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent {}

class AddTodo extends TodoEvent {
  List<Widget> todos;
  Widget todo;
  AddTodo(this.todo, {required this.todos});
}

class RemoveTodo extends TodoEvent {
  int index;
  List<Widget> todos;
  RemoveTodo(this.index, {required this.todos});
}

class EmptyTodo extends TodoEvent {}
