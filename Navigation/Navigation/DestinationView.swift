//
//  DestinationView.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//
import SwiftUI
struct DestinationView: View {
    var body: some View {
        NavigationStack{
//            List{
//                    //                Color.pink.opacity(0.6)
//                    //                    .ignoresSafeArea()
//                        NavigationLink("About us", destination: NavigationView())
//                    
//                    .navigationTitle("Profile")
//                    .navigationBarTitleDisplayMode(.inline)
//                }
            NavigationLink(destination: ContentView()){
                HStack{
                    VStack{
                        Text("Let's Go")
                            .font(.headline)
                            .bold()
                        Text("Destination")
                            .font(.subheadline)
                    }
                    Image(systemName: "chevron.right")
                }
                .background(Color.blue.opacity(0.5))
            }
        }
    }
}

#Preview {
    DestinationView()
}

