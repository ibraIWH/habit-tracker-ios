import SwiftUI

struct HabitRow: View {

    let habit: Habit
    let onToggle: () -> Void

    var body: some View {
        HStack {
            Image(systemName: habit.isCompleted ? "checkmark.circle.fill" : "circle")
                .foregroundColor(habit.isCompleted ? .green : .secondary)

            Text(habit.title)
                .strikethrough(habit.isCompleted)
                .foregroundColor(habit.isCompleted ? .secondary : .primary)

            Spacer()
        }
        .contentShape(Rectangle())
        .onTapGesture {
            onToggle()
        }
    }
}
