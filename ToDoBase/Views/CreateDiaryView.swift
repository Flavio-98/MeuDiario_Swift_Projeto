import SwiftUI

struct CreateDiaryView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    private var vm: CreateDiaryViewModel = CreateDiaryViewModel()

    @State private var diaryTitle: String = ""
    @State private var diaryMood: Mood = .neutral 
    @State private var diaryContent: String = ""
    
    @State private var isAlertShowing: Bool = false
    
    var body: some View {
        VStack {
            Form {
                Section(header: Text("Sobre o que é hoje?")) {
                    TextField("Ex: Dia...", text: $diaryTitle)
                }
                
                Section(header: Text("Querido diário...")) {
                    TextEditor(text: $diaryContent)
                        .frame(height: 200)
                        .foregroundStyle(.primary)
                }
                
                Section(header: Text("Vibe do dia")) {
                    Picker("Como você está se sentindo?", selection: $diaryMood) {
                        ForEach(Mood.allCases) { mood in
                            Text("\(mood.icon) \(mood.title)")
                                .tag(mood)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
            }
        }
        .navigationTitle("Nova Página")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem {
                Button {
                    if !diaryTitle.isEmpty && !diaryContent.isEmpty {
                        vm.createEntry(
                            context: context,
                            title: diaryTitle,
                            content: diaryContent,
                            mood: diaryMood
                        )
                        
                        dismiss()
                    }
                    else {
                        isAlertShowing = true
                    }
                } label: {
                    Text("Salvar")
                        .bold()
                }
            }
        }
        .alert("Atenção", isPresented: $isAlertShowing, actions: {
            Button("OK", role: .cancel) { }
        }, message: {
            Text("Por favor, escreva um título e um conteúdo para o seu diário.")
        })
    }
}

#Preview {
    NavigationStack {
        CreateDiaryView()
    }
}