[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/XygKjqTN)

## 🧩 **Flutter Assignment – Applying BLoC Concepts**

### 🎯 **Objective**

Learn how to use the **BLoC (Business Logic Component)** pattern to separate business logic from the UI, and manage state changes through **Events** and **States**.

---

### 📱 **App Idea**

Create a simple **“To-Do List BLoC App”** that allows users to:

* Display a list of to-do tasks.
* **Add new tasks** using a text input and button.
* **Remove tasks** from the list.
* Show a message when the list is empty.

---

### 🧠 **Student Requirements**

1. Create a new Flutter project named:

   ```
   todo_bloc_app
   ```

2. Add the following dependency:

   ```yaml
   flutter_bloc: ^8.1.3
   ```

3. Inside the `lib` folder, create a directory named `bloc` containing:

   * `todo_bloc.dart`
   * `todo_event.dart`
   * `todo_state.dart`

4. Set up the BLoC so that:

   * It holds a list of tasks (`List<String>`).
   * It can handle at least two events:

     * `AddTodo` → adds a new task.
     * `RemoveTodo` → removes an existing task.
   * It emits new states whenever the list changes.

5. In the **UI**:

   * Use **BlocProvider** to provide the BLoC to the widget tree.
   * Use **BlocBuilder** to rebuild the task list when the state changes.
   * Include a **TextField** for entering a new task.
   * Add an **“Add” button** that dispatches the `AddTodo` event.
   * When a task item is tapped, dispatch a `RemoveTodo` event to delete it.

6. When the list is empty, display a centered message:

   > “No tasks available ✨”

---

### 💡 **Additional Notes**

* You do **not** need to save data permanently; keeping it in memory is fine.
* You may style the UI freely — the focus is on **BLoC logic and structure**.
* Keep your code organized and separate files properly.

---

### 🧾 **What to Submit**

* The complete Flutter project.
* A screenshot of the running app.
* A short explanation describing how the event (Event) flows into the BLoC and how the state (State) updates the UI.

---

