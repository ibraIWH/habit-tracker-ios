import SwiftUI

struct AddHabitView: View {

    @Environment(\.dismiss) private var dismiss
    @ObservedObject var store: HabitStore

    @State private var title: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Habit")) {
                    TextField("e.g. Drink water", text: $title)
                }
            }
            .navigationTitle("New Habit")
            .toolbar {

                // Cancel button
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                // Save button
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        store.addHabit(title: title.trimmingCharacters(in: .whitespaces))
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}
