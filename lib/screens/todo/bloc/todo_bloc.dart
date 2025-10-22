import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TextEditingController controller = TextEditingController();
  TodoBloc() : super(TodoInitial(todos: [])) {
    on<AddTodo>((event, emit) {
      // TODO: implement event handler
      event.todos.add(event.todo);
      emit(AddTodoState(event.todo, todos: event.todos));
    });

    on<RemoveTodo>((event, emit) {
      event.todos.removeAt(event.index);
      if (event.todos.isEmpty) {
        emit(EmptyTodoState(todos: state.todos));
        return;
      }
      emit(RemoveTodoState(event.index, todos: event.todos));
    });
  }
}
