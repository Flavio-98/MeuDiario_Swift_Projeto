import SwiftUI
import SwiftData

@main
struct ToDoBaseApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: [
                    DiaryModel.self
                ])
        }
    }
}