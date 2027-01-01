//
//  workoutView.swift
//  MyApp
//
//  Created by Niharika Swain on 02/12/26.
//
import SwiftUI
struct workoutView: View {
    let rows=[GridItem(.flexible()),GridItem(.flexible()),GridItem(.flexible())]
    
    var body: some View {
        ScrollView(.horizontal){
            LazyHGrid(rows: rows){
                ForEach(1..<50){ i in
                    WorkoutCard()
                }
            }
        }
        .scrollIndicators(.hidden)
        
    }
}
#Preview {
    workoutView()
}


//segement control use picker
