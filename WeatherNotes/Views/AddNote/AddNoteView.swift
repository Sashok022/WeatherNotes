import SwiftUI

struct AddNoteView: View {
    
    @StateObject private var viewModel: AddNoteViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isTextFieldFocused: Bool
    
    init(noteStore: NoteStore) {
        _viewModel = StateObject(wrappedValue: AddNoteViewModel(noteStore: noteStore))
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    
                    // Text input
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Note", systemImage: "note.text")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundStyle(.secondary)
                            .textCase(.uppercase)
                        
                        TextEditor(text: $viewModel.noteText)
                            .focused($isTextFieldFocused)
                            .frame(minHeight: 120)
                            .padding(12)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(.secondarySystemGroupedBackground))
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .strokeBorder(
                                        isTextFieldFocused ? Color.accentColor.opacity(0.5) : Color.clear,
                                        lineWidth: 2
                                    )
                            )
                            .animation(.easeInOut(duration: 0.2), value: isTextFieldFocused)
                    }
                    
                    // Info card
                    HStack(spacing: 10) {
                        Image(systemName: "location.fill")
                            .foregroundStyle(Color.accentColor)
                        Text("Weather for **\(Config.defaultCity)** will be automatically fetched when you save.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.accentColor.opacity(0.08))
                    )
                    
                    // Error banner
                    if let error = viewModel.error {
                        ErrorBannerView(error: error) {
                            viewModel.error = nil
                        }
                        .transition(.move(edge: .top).combined(with: .opacity))
                    }
                    
                    // Save button
                    Button(action: viewModel.saveNote) {
                        HStack {
                            if viewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(.circular)
                                    .tint(.white)
                                    .scaleEffect(0.85)
                                Text("Fetching weather...")
                            } else {
                                Image(systemName: "checkmark.circle.fill")
                                Text("Save Note")
                            }
                        }
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(viewModel.canSave ? Color.accentColor : Color.secondary.opacity(0.3))
                        )
                        .foregroundStyle(.white)
                        .animation(.easeInOut(duration: 0.2), value: viewModel.canSave)
                    }
                    .disabled(!viewModel.canSave)
                }
                .padding()
                .animation(.easeInOut, value: viewModel.error != nil)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .onAppear {
                isTextFieldFocused = true
            }
            .onChange(of: viewModel.didSave) { _, saved in
                if saved { dismiss() }
            }
        }
    }
}

#Preview {
    AddNoteView(noteStore: NoteStore())
}
