//
//  MyNoteApp.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//



import SwiftUI
struct MyNoteApp: View {
    var notes = Note.sampleNotes
    var body: some View {
        NavigationStack{
            List{
                ForEach(notes) { note in
                    NavigationLink(destination: NoteDetailView(note: note))
                    {
                        NoteRowView(note: note)
                    }
                }
            }
            .navigationTitle("My Notes")
        }
    }
}

#Preview {
    MyNoteApp()
}
