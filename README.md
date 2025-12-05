# 📔 MyDiary

Projeto desenvolvido para a disciplina de **Tópicos Avançados em Swift**.
O objetivo foi refatorar uma aplicação de Lista de Tarefas (ToDo) transformando-a em um **Diário Pessoal** com rastreamento de humor, aplicando conceitos modernos de SwiftUI e arquitetura MVVM.

## 📱 Sobre o Projeto

O **MyDiary** permite que o usuário registre seus dias de forma visual e intuitiva. Diferente de listas comuns, ele foca na experiência de escrita e na reflexão diária, utilizando uma estética minimalista.

### Principais Funcionalidades
* **Registro de Memórias:** Escrita livre sobre o dia.
* **Rastreamento de Humor:** Seleção de "Vibe" com Emojis (Triste, Neutro, Feliz, Animado).
* **Interface Visual:** Os registros são exibidos como "Post-its" com dobras de papel, fugindo do padrão de listas do iOS.
* **Persistência de Dados:** Uso do **SwiftData** para salvar tudo localmente no dispositivo.

---

## 🛠️ Tecnologias e Requisitos Implementados

O projeto cobre estritamente os requisitos da disciplina, implementando:

### 1. Extensions e Design System 🎨
Uso de `Extensions` para formatação de datas e padronização visual.
* *Arquivo:* `DateExtensions.swift`
* *Implementação:* Formatação amigável de datas no rodapé dos cards (ex: "04 de Dezembro").

### 2. ViewBuilder e Componentização 🧩
Criação de componentes visuais reutilizáveis e modulares com `@ViewBuilder`.
* *Arquivo:* `HomeView.swift` e `PostItView.swift`
* *Implementação:* O componente visual dos cartões de diário foi isolado para manter o código da Home limpo.

### 3. Animações e Transições ✨
Uso de animações nativas do SwiftUI para melhorar a fluidez da navegação.
* *Arquivo:* `HomeView.swift`
* *Implementação:* Transições de escala (`.transition(.scale)`) ao carregar os itens e animações suaves (`.animation`) na atualização da lista.

### 4. Concorrência e Dados (SwiftData) 💾
Uso do framework mais recente da Apple para persistência de dados.
* *Arquivos:* `DiaryModel.swift` e `CreateDiaryViewModel.swift`
* *Implementação:* Operações de `Insert` e `Query` gerenciadas de forma reativa.

---

## 🚀 Como Rodar o Projeto

### Pré-requisitos
* Xcode 15 ou superior.
* iOS 17.0+.

### Passo a passo
1.  Clone este repositório.
2.  Abra o arquivo `ToDoBase.xcodeproj`.
3.  Aguarde o carregamento dos pacotes e indexação.
4.  Execute (`Cmd + R`) no Simulador do iPhone 15 ou superior.

---
