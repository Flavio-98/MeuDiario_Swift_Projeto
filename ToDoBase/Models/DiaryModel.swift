import Foundation
import SwiftData

@Model
final class DiaryModel {
    public var title: String
    public var date: Date
    public var mood: Mood
    public var content: String
    
    init(title: String, date: Date = Date(), mood: Mood, content: String) {
        self.title = title
        self.date = date
        self.mood = mood
        self.content = content
    }
}
