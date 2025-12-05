import SwiftUI
import SwiftData

struct HomeView: View {

    private let columns: [GridItem] = Array(repeating: .init(.flexible()), count: 2)
    
    @State private var searchText: String = ""

    @Query(sort: \DiaryModel.date, order: .reverse) private var entries: [DiaryModel]
    
    var body: some View {
        VStack {
            if entries.isEmpty {
                ContentUnavailableView(
                    "Seu diário está vazio",
                    systemImage: "book.closed",
                    description: Text("Que tal escrever sobre o seu dia?")
                )
            }
            else {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(entries) { entry in
                            PostItView(entry: entry)
                                .transition(.scale)
                        }
                    }
                    .padding()
                    .animation(.default, value: entries)
                }
            }
        }
        .navigationTitle("Meu Diário")
        .toolbar {
            ToolbarItem {
                NavigationLink {
                    CreateDiaryView()
                } label: {
                    Image(systemName: "square.and.pencil")
                }
            }
        }
    }
    
    @ViewBuilder
    func diaryCard(entry: DiaryModel) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            
            HStack {
                Text(entry.mood.icon)
                    .font(.title)
                Spacer()
                Text(entry.date.formattedDate())
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Text(entry.title)
                .font(.headline)
                .lineLimit(2)
            
            Text(entry.content)
                .font(.caption)
                .foregroundStyle(.gray)
                .lineLimit(3)
            
            Spacer()
        }
        .padding()
        .frame(height: 150)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    NavigationStack {
        HomeView()
            .modelContainer(for: DiaryModel.self, inMemory: true)
    }
}