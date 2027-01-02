//
//  NoteDetailView.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//

import SwiftUI
struct NoteDetailView: View {
    var note:Note
    var body: some View {
        List{
            ZStack{
                Color.mint
                Image(systemName: "note.text")
                    .font(.system(size:100))
            }
            .frame(height:200)
            VStack(alignment: .leading){
                Text(note.title)
                    .font(.title)
                Text(note.subtitle)
                    .font(.body)
                Text(note.description)
                    .font(.title2)
            }
//            .navigationTitle("title1")
        }
    }
}

#Preview {
    NoteDetailView(note: Note.sampleNotes[0])
}

