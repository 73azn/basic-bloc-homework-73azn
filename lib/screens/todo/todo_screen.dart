import 'package:basic_bloc_homework_73azn/screens/todo/bloc/todo_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TodoBloc>(
      create: (context) => TodoBloc(),
      child: Builder(
        builder: (context) {
          TodoBloc bloc = context.read<TodoBloc>();
          return BlocListener<TodoBloc, TodoState>(
            listener: (context, state) {
              if (state is AddTodoState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Center(child: Text("added")),
                    backgroundColor: Colors.green,
                  ),
                );
              }
              if (state is RemoveTodoState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Center(child: Text("Done")),
                    backgroundColor: Colors.amber,
                  ),
                );
              }
              if (state is EmptyTodoState) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Center(child: Text("You are free for today !!")),
                    backgroundColor: Colors.blueAccent,
                  ),
                );
              }
            },
            child: Scaffold(
              appBar: AppBar(
                toolbarHeight: 150,
                title: SafeArea(
                  child: Column(
                    children: [
                      Text("todo"),
                      TextField(
                        controller: bloc.controller,
                        decoration: InputDecoration(
                          hintText: "what do you want todo?",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              body: SafeArea(
                child: Column(
                  children: [
                    BlocBuilder<TodoBloc, TodoState>(
                      builder: (context, state) {
                        if (bloc.state is EmptyTodoState ||
                            bloc.state is TodoInitial) {
                          return Expanded(
                            child: Center(child: Text("nothing to do")),
                          );
                        } else {
                          return Container(
                            child: Expanded(
                              child: ListView.builder(
                                padding: EdgeInsets.all(16),
                                itemCount: state.todos.length,
                                itemBuilder: (context, index) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      state.todos[index],
                                      TextButton(
                                        onPressed: () {
                                          bloc.add(
                                            RemoveTodo(
                                              index,
                                              todos: state.todos,
                                            ),
                                          );
                                        },
                                        child: Icon(Icons.check),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                          );
                        }
                      },
                    ),

                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          bloc.add(
                            AddTodo(
                              Text(bloc.controller.text),
                              todos: bloc.state.todos,
                            ),
                          );
                        },
                        child: Text("add"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
