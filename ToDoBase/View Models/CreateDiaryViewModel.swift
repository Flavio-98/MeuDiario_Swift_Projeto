import SwiftData
import Foundation

struct CreateDiaryViewModel {
    
    public func createEntry(context: ModelContext, title: String, content: String, mood: Mood) {
        
        let newPage = DiaryModel(
            title: title,
            mood: mood,
            content: content
        )
        
        context.insert(newPage)
    }
}
