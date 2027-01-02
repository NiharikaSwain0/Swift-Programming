//
//  navigation.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//

import SwiftUI
struct NavigationView: View {
    var body: some View {
        NavigationStack{
            List{
                VStack(alignment:.leading){
                    ZStack{
                        Color.green.opacity(0.6)
                        Image(systemName: "graduationcap.fill")
                            .font(.system(size: 80))
                    }
                    .frame(width: 350,height: 200)
                    Text("We are a Learn of 3 developers who met to college canteen.while avoiding a data structure assignment")
                        .multilineTextAlignment(.center)
                        .font(.subheadline)
                }
                .navigationTitle("About us")
                .navigationBarTitleDisplayMode(.inline)
                Section{
                    NavigationLink(destination: ProfileView()){
                            HStack{
                                Image(systemName: "person.fill")
                                Text("John Doe")
                                
                            }
                    }
                }header: {
                    Text("Team Member")
                }
            }
            
        }
    }
}

#Preview {
   NavigationView()
}
