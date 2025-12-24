import Foundation

class HabitStore: ObservableObject {

    @Published var habits: [Habit] = []

    private let storageKey = "habits_storage_key"

    init() {
        loadHabits()
    }

    func addHabit(title: String) {
        let cleanedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanedTitle.isEmpty else { return }

        // Prevent duplicates
        guard !habits.contains(where: {
            $0.title.lowercased() == cleanedTitle.lowercased()
        }) else {
            return
        }

        let newHabit = Habit(title: cleanedTitle)
        habits.append(newHabit)
        saveHabits()
    }

    func toggleHabit(_ habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else {
            return
        }

        habits[index].isCompleted.toggle()
        saveHabits()
    }

    func deleteHabit(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
        saveHabits()
    }

    private func saveHabits() {
        if let data = try? JSONEncoder().encode(habits) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    private func loadHabits() {
        guard
            let data = UserDefaults.standard.data(forKey: storageKey),
            let savedHabits = try? JSONDecoder().decode([Habit].self, from: data)
        else {
            return
        }

        habits = savedHabits
    }
}
