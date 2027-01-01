//
//  OthersView.swift
//  Grid
//
//  Created by Niharika Swain on 02/12/26.
//

import SwiftUI
import WebKit

struct othersView: View {
    @State var showWebpage = false
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("iOS Student Developer Program")
                .bold()
            
            LabeledContent {
                Text("100")
            } label: {
                Label("Students", systemImage: "person.3")
            }
            
            LabeledContent {
                Link(destination: URL(string: "https://isdp.galgotiasuniversity.edu.in")!) {
                    Text("isdp.galgotiasuniversity.edu.in")
                }
            } label: {
                Label("Website", systemImage: "globe")
            }
            
            LabeledContent {
                Button {
                    showWebpage = true
                } label: {
                    Text("Galgotias University")
                }
                
            } label: {
                Label("University", systemImage: "house")
            }
            
            LabeledContent {
                Link(destination: URL(string: "maps://?q=Greater%20Noida")!) {
                    Text("Greater Noida")
                }
            } label: {
                Label("Location", systemImage: "pin")
            }
            
            LabeledContent {
                Link(destination: URL(string: "mailto://?q=Greater%20Noida")!) {
                    Text("isdp@galgotiasuniversity.edu.in")
                }
            } label: {
                Label("Email", systemImage: "envelope")
            }
            
            Spacer()
        }
            
            
            
                .sheet(isPresented: $showWebpage, content: {
                    WebView(url: URL(string: "https://galgotiasuniversity.edu.in"))
                })
                .padding()
}
}

#Preview {
    othersView()
}
