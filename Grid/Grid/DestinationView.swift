//
//  DestinationView.swift
//  MyApp
//
//  Created by Niharika Swain on 02/12/26.
//

import SwiftUI
struct destinationView: View {
    let columns=[GridItem(.flexible()),GridItem(.flexible())]
    
    var body: some View {
        ScrollView{
            LazyVGrid(columns: columns){
                ForEach(1..<50){ i in
                    destination()
                }
            }
        }
        .scrollIndicators(.hidden)
        
    }
    
   
}
#Preview {
    destinationView()
}
