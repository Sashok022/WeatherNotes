import SwiftUI

struct NoteListView: View {
    
    @EnvironmentObject private var noteStore: NoteStore
    @AppStorage("themeMode") private var themeModeRawValue = ThemeMode.system.rawValue
    @StateObject private var viewModel: NoteListViewModel
    
    init() {
        // ViewModel is initialized lazily after environmentObject is injected
        _viewModel = StateObject(wrappedValue: NoteListViewModel(noteStore: NoteStore()))
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.notes.isEmpty {
                    EmptyStateView()
                } else {
                    noteList
                }
            }
            .navigationTitle("WeatherNotes")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        viewModel.showingAddNote = true
                    } label: {
                        Image(systemName: "square.and.pencil")
                            .fontWeight(.semibold)
                    }
                }

                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        ForEach(ThemeMode.allCases, id: \.rawValue) { mode in
                            Button {
                                themeModeRawValue = mode.rawValue
                            } label: {
                                Label {
                                    Text(mode.title)
                                } icon: {
                                    if currentThemeMode == mode {
                                        Image(systemName: "checkmark")
                                    } else {
                                        Image(systemName: mode.iconName)
                                    }
                                }
                            }
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
            }
            .sheet(isPresented: $viewModel.showingAddNote) {
                AddNoteView(noteStore: noteStore)
            }
        }
        .onAppear {
            // Re-bind to the injected store once available
            viewModel.rebind(to: noteStore)
        }
    }
    
    private var noteList: some View {
        List {
            ForEach(viewModel.notes) { note in
                NavigationLink(destination: NoteDetailView(note: note, noteStore: noteStore)) {
                    NoteRowView(note: note)
                }
            }
            .onDelete(perform: viewModel.deleteNotes)
        }
        .listStyle(.insetGrouped)
        .animation(.default, value: viewModel.notes)
    }

    private var currentThemeMode: ThemeMode {
        ThemeMode(rawValue: themeModeRawValue) ?? .system
    }
}

// MARK: - EmptyStateView

private struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "note.text.badge.plus")
                .font(.system(size: 64))
                .foregroundStyle(Color.accentColor.opacity(0.6))
            
            Text("No Notes Yet")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text("Tap the pencil icon to add your first note.\nWeather will be captured automatically.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
    }
}

#Preview {
    NoteListView()
        .environmentObject(NoteStore())
}
