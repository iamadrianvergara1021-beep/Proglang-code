# task_manager.nim
# A simple console-based Task Manager in Nim

import strutils

type
  Task = object
    description: string
    done: bool

var
  tasks: seq[Task] = @[]

proc showMenu() =
  echo "\n=== TASK MANAGER ==="
  echo "1. Add Task"
  echo "2. View Tasks"
  echo "3. Mark Task as Done"
  echo "4. Delete Task"
  echo "5. Exit"
  echo "Choose an option: "

proc addTask() =
  echo "Enter task description: "
  let desc = readLine(stdin).strip()
  if desc.len == 0:
    echo "Task description cannot be empty."
  else:
    tasks.add(Task(description: desc, done: false))
    echo "Task added!"

proc viewTasks() =
  if tasks.len == 0:
    echo "No tasks available."
    return

  echo "\n--- Your Tasks ---"
  for i, t in tasks:
    let status = if t.done: "[DONE]" else: "[PENDING]"
    echo $(i+1), ". ", status, " ", t.description

proc markTaskDone() =
  if tasks.len == 0:
    echo "No tasks to update."
    return

  viewTasks()
  echo "\nEnter task number to mark as done: "
  let input = readLine(stdin).parseInt()
  if input < 1 or input > tasks.len:
    echo "Invalid task number."
  else:
    tasks[input-1].done = true
    echo "Task marked as done!"

proc deleteTask() =
  if tasks.len == 0:
    echo "No tasks to delete."
    return

  viewTasks()
  echo "\nEnter task number to delete: "
  let input = readLine(stdin).parseInt()
  if input < 1 or input > tasks.len:
    echo "Invalid task number."
  else:
    tasks.delete(input-1)
    echo "Task deleted!"

proc main() =
  while true:
    showMenu()
    let choice = readLine(stdin).strip()

    case choice
    of "1": addTask()
    of "2": viewTasks()
    of "3": markTaskDone()
    of "4": deleteTask()
    of "5":
      echo "Exiting Task Manager..."
      break
    else:
      echo "Invalid choice. Please try again."

main()
