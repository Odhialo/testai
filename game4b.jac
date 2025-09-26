"""A Simple To-Do List Manager"""

walker ToDoApp {
    has task_name: str;
    has completed: bool = False;

    can start with `root entry;
    can add_task with task entry;
    can complete_task with task entry;
    can show_tasks with root entry;
}

node task {
    has name: str;
    has done: bool = False;
}

# Will run when in CLI mode (not in cloud)
with entry:__main__ {
    root spawn ToDoApp("Buy groceries");
    root spawn ToDoApp("Read a book");
    root spawn ToDoApp("Finish project");
}

impl ToDoApp.start {
    if not [root --> (`?task)] {
        next = root ++> task(self.task_name, self.completed);
    } else {
        next = [root --> (`?task)];
    }
    visit next;
}

impl ToDoApp.add_task {
    print("Adding task: " + self.task_name);
    here ++> task(self.task_name, False);
    disengage;
}

impl ToDoApp.complete_task {
    if [-->] {
        here.done = True;
        print("Task completed: " + here.name);
    } else {
        print("No such task found.");
    }
    disengage;
}

impl ToDoApp.show_tasks {
    if not [root --> (`?task)] {
        print("No tasks available.");
    } else {
        for t in [root --> task] {
            status = "✓";
            if not t.done {
                status = "✗";
            }
            print(t.name + " [" + status + "]");
        }
    }
    disengage;
}
