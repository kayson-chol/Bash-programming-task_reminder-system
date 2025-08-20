#!/bin/bash

TASK_FILE="tasks.txt"

# --------------------------
# Advice messages
# --------------------------
advice_messages=(
    "Stay focused, one task at a time!"
    "Remember: consistency beats intensity."
    "Small progress every day leads to big results."
    "Don’t forget to take breaks and recharge."
    "Done is better than perfect—keep moving!"
    "Prioritize your tasks: not everything is urgent."
    "Celebrate small wins, they build momentum."
    "Discipline will take you further than motivation."
    "Rest well — productivity needs energy."
    "Keep learning, every day adds value to your future."
)

# --------------------------
# Functions
# --------------------------

# Show a random advice
show_advice() {
    random_index=$((RANDOM % ${#advice_messages[@]}))
    echo ""
    echo "💡 Advice: ${advice_messages[$random_index]}"
    echo "------------------------------------------"
}

# Add a task
add_task() {
    read -p "Enter new task: " task
    echo "$task" >> "$TASK_FILE"
    echo "✅ Task added!"
}

# View tasks (excluding 'daily')
view_tasks() {
    echo "------------------------------------------"
    echo "📋 Your Tasks:"
    if [ -s "$TASK_FILE" ]; then
        grep -v "daily" "$TASK_FILE" | nl
    else
        echo "No tasks found."
    fi
    show_advice
}

# Remove a completed task
remove_task() {
    if [ ! -s "$TASK_FILE" ]; then
        echo "No tasks to remove."
        return
    fi

    echo "------------------------------------------"
    echo "📋 Current Tasks:"
    grep -v "daily" "$TASK_FILE" | nl
    echo ""
    read -p "Enter the line number of the task to remove: " line
    sed -i "${line}d" "$TASK_FILE"
    echo "❌ Task removed!"
}

# Clear all tasks
clear_tasks() {
    > "$TASK_FILE"
    echo "🧹 All tasks cleared."
}

# Menu
show_menu() {
    echo "------------------------------------------"
    echo "🕒 TASK REMINDER MENU"
    echo "1. Add a Task"
    echo "2. View Tasks"
    echo "3. Remove Completed Task"
    echo "4. Clear All Tasks"
    echo "5. Exit"
    echo "------------------------------------------"
}

# --------------------------
# Main Program
# --------------------------

# Direct reminder mode: ./task_reminder.sh --reminder
if [ "$1" == "--reminder" ]; then
    view_tasks
    exit 0
fi

# Interactive menu
while true; do
    show_menu
    read -p "Choose an option (1-5): " choice
    case $choice in
        1) add_task ;;
        2) view_tasks ;;
        3) remove_task ;;
        4) clear_tasks ;;
        5) echo "👋 Goodbye!" ; exit ;;
        *) echo "⚠️ Invalid choice. Try again." ;;
    esac
done
