import Foundation

enum Mood: String, CaseIterable, Codable, Identifiable {
    case sad
    case neutral
    case happy
    case excited
    
    var id: String { self.rawValue }

    var icon: String {
        switch self {
        case .sad: return "😔"
        case .neutral: return "😐"
        case .happy: return "🙂"
        case .excited: return "🤩"
        }
    }

    var title: String {
        switch self {
        case .sad: return "Triste"
        case .neutral: return "Neutro"
        case .happy: return "Feliz"
        case .excited: return "Animado"
        }
    }
}