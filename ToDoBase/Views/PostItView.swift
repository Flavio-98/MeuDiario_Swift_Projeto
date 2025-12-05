import SwiftUI

struct PostItView: View {
    let entry: DiaryModel
    
    private let size: CGFloat = 160
    
    var body: some View {
        ZStack {
            Rectangle()
                .frame(width: size, height: size)
                .foregroundStyle(.white)
                .shadow(radius: 4)
            
            Triangle()
                .frame(width: 40, height: 20)
                .rotationEffect(.degrees(45), anchor: .center)
                .offset(x: 72, y: -72)
                .foregroundStyle(.background)
            
            Triangle()
                .frame(width: 40, height: 20)
                .rotationEffect(.degrees(-135), anchor: .center)
                .offset(x: 58, y: -58)
                .foregroundStyle(.black.opacity(0.2))
            
            VStack(alignment: .leading, spacing: 8) {
                
                HStack {
                    Text(entry.title)
                        .font(.headline)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Text(entry.mood.icon)
                }
                
                Text(entry.content)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(4)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                Text(entry.date.formattedDate())
                    .font(.caption2)
                    .bold()
                    .foregroundStyle(.gray)
            }
            .frame(width: size - 20, height: size - 20)
            .padding()
        }
    }
}

#Preview {
    let mockEntry = DiaryModel(
        title: "Teste",
        mood: .happy,
        content: "Hoje eu aprendi a refatorar views no SwiftUI e foi muito legal."
    )
    PostItView(entry: mockEntry)
}