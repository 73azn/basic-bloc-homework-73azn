# To-Do List BLoC App

This is a simple Flutter assignment project created to demonstrate the practical application of the **BLoC (Business Logic Component)** pattern for state management.

The app allows a user to:
* Display a list of to-do tasks.
* Add new tasks to the list.
* Remove tasks from the list by tapping on them.
* View a friendly message when the list is empty.

---

## 🎯 Assignment Objective

The main objective of this assignment is to learn how to use the BLoC pattern to separate business logic from the UI and manage state changes through **Events** and **States**.

---

## 📱 App Screenshot


![App Screenshot](screenshot.png)

---

## ⚙️ Tech Stack

* **Flutter**: The UI toolkit used to build the application.
* **flutter_bloc**: The package used to implement the BLoC pattern.

---

## 🧩 BLoC Flow Explanation

This project follows the core BLoC pattern, which ensures a unidirectional data flow. Here is a step-by-step breakdown of how data flows from user interaction to a UI update:

1.  **Event (Dispatched from UI):**
    * A user interaction triggers an **Event**.
    * **Example 1:** When the user types "Buy milk" and presses the "Add" button, the UI dispatches an `AddTodo` event containing the string "Buy milk".
    * **Example 2:** When the user taps on an existing task item, the UI dispatches a `RemoveTodo` event, passing the specific task string to be removed.

2.  **BLoC (Processes the Event):**
    * The `TodoBloc` is constantly listening for new events.
    * When it receives an event (like `AddTodo` or `RemoveTodo`), it runs the corresponding logic.
    * It holds the current list of tasks in its state. For an `AddTodo` event, it creates a *new* list by adding the new task. For a `RemoveTodo` event, it creates a *new* list by removing the specified task.

3.  **State (Emitted from BLoC):**
    * After processing the logic, the `TodoBloc` **emits** a new `TodoState`.
    * This state is an immutable object that holds the *entire* updated list of tasks (e.g., `List<Widget> tasks`).
    * Crucially, the UI *cannot* change the state directly. Only the BLoC can emit new states.

4.  **UI (Rebuilds based on State):**
    * The `todo_screen.dart` uses a `BlocBuilder` widget.
    * This `BlocBuilder` is subscribed to the `TodoBloc` and "listens" for new states.
    * When the BLoC emits the new state, the `BlocBuilder` automatically rebuilds itself and its children with the new data.
    * If the `List<Widget> todos` in the new state is empty, it builds the "No tasks available ✨" widget.
    * If the list has items, it builds a `ListView` to display them.

This cycle (**Event → BLoC → State → UI**) keeps the business logic completely separate from the UI, making the app more predictable, testable, and maintainable.

---
## Video
[Watch the Video Demo](https://drive.google.com/file/d/1ayIhVlI6YQuVGOn_mM9kqKMn2PznvBCU/view?usp=drive_link)

---

## 🚀 How to Run

1.  Clone this repository:
    ```sh
    git clone https://github.com/Camp-management/basic-bloc-homework-73azn.git
    ```
2.  Navigate to the project directory:
    ```sh
    cd basic-bloc-homework-73azn.git
    ```
3.  Install the dependencies:
    ```sh
    flutter pub get
    ```
4.  Run the app on your connected device or emulator:
    ```sh
    flutter run
    ```