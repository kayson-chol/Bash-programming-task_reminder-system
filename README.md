# Task Reminder (Bash Script)

A simple **command-line task reminder tool** written in Bash.  
The script allows users to add, view, remove, and clear tasks interactively from the terminal.  
It saves all tasks to a text file so they remain available between runs.

---

## Features
- ✅ Add tasks  
- ✅ View all saved tasks  
- ✅ Remove a specific task by number  
- ✅ Clear all tasks at once  
- ✅ Simple interactive menu  

---

## Requirements
- Linux or macOS terminal (or Git Bash on Windows)  
- `bash` installed (most systems have it by default)

---

## Setup
1. Save the script as `task_reminder.sh`.
2. Make it executable:
   ```bash
   chmod +x task_reminder.sh
# Run it
./task_reminder.sh
How It Works

The script stores tasks in a plain text file (tasks.txt) in the same folder.

Tasks are listed with numbers so you can remove them easily.

It runs in an infinite loop until you choose Exit.
# example usage
Choose an option (1-5):
1) Add a task
2) View tasks
3) Remove a task
4) Clear all tasks
5) Exit
# Adding a task
Enter task: Finish Bash assignment
Task added!
# Removing the task
Enter task number to remove: 1
Task removed!
# file structure
task_reminder.sh    # Main script
tasks.txt           # Stores the tasks

