import SwiftUI

struct HabitListView: View {

    @StateObject private var store = HabitStore()
    @State private var showAddHabit = false

    var body: some View {
        NavigationStack {
            List {

                // Instruction (only when habits exist)
                if !store.habits.isEmpty {
                    instructionRow
                }

                if store.habits.isEmpty {
                    emptyState
                        .listRowSeparator(.hidden)
                } else {
                    ForEach(store.habits) { habit in
                        HabitRow(
                            habit: habit,
                            onToggle: {
                                store.toggleHabit(habit)
                            }
                        )
                    }
                    .onDelete { indexSet in
                        store.deleteHabit(at: indexSet)
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("My Habits")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddHabit = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddHabit) {
                AddHabitView(store: store)
            }
        }
    }

    // MARK: - Instruction Row
    private var instructionRow: some View {
        HStack {
            Image(systemName: "hand.draw")
                .foregroundColor(.secondary)

            Text("Tip: Swipe left on a habit to delete")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()
        }
        .listRowSeparator(.hidden)
    }

    // MARK: - Empty State
    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "checkmark.circle")
                .font(.largeTitle)
                .foregroundColor(.secondary)

            Text("No habits yet")
                .font(.headline)

            Text("Tap + to add your first habit.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}
