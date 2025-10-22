part of 'todo_bloc.dart';

@immutable
sealed class TodoState {
  List<Widget> todos;
  TodoState({required this.todos});
}

final class TodoInitial extends TodoState {
  List<Widget> todos;
  TodoInitial({required this.todos}) : super(todos: todos);
}

class AddTodoState extends TodoState {
  Widget todo;
  List<Widget> todos;
  AddTodoState(this.todo, {required this.todos}) : super(todos: todos);
}

class RemoveTodoState extends TodoState {
  int index;
  List<Widget> todos;
  RemoveTodoState(this.index, {required this.todos}) : super(todos: todos);
}

class EmptyTodoState extends TodoState {
  List<Widget> todos;
  EmptyTodoState({required this.todos}) : super(todos: todos);
}
