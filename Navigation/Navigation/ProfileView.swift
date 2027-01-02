//
//  ProfileView.swift
//  Navigation
//
//  Created by Niharika Swain on 04/12/26.
//

import SwiftUI
struct ProfileView: View {
    var body: some View {
        NavigationStack{
            VStack{
                Text("🥸")
                    .font(.system(size: 100))
                Text("John Doe")
                    .font(.largeTitle)
                    .bold()
                Text("Student")
                    .font(.subheadline)
            }
        }
    }
}

#Preview {
    ProfileView()
}
