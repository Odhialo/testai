"""A Simple Task Manager in Jac"""

walker TaskManager {
    has task_name: str;
    has completed: bool = False;

    can start with `root entry;
    can finish with task_node entry;
}

node task_node {
    has task_name: str;
    has completed: bool = False;
}

# This section runs when you execute with: jac run ./game5b.jac
with entry:__main__ {
    root spawn TaskManager("Wash Dishes");
    root spawn TaskManager("Read Book");
    root spawn TaskManager("Go Jogging");
}

impl TaskManager.start {
    if not [root --> (`?task_node)] {
        next = root ++> task_node(self.task_name, self.completed);
    } else {
        next = [root --> (`?task_node)];
    }
    visit next;
}

impl TaskManager.finish {
    here.completed = True;
    print("Task completed: " + here.task_name);
    disengage;
}
