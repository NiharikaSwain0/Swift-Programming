//
//  NoteRowView.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//

import SwiftUI
struct NoteRowView: View {
    var note:Note
    var body: some View {
        HStack{
            Image(systemName: "note.text")
                .font(.system(size: 80))
            VStack{
                Text(note.title)
                    .font(.title)
                Text(note.subtitle)
                    .font(.title3)
            }
        }
    }
}

#Preview {
    NoteRowView(note:Note.sampleNotes[0])
}
