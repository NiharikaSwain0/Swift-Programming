//
//  View.swift
//  MyApp
//
//  Created by Niharika Swain on 02/12/26.
//

import SwiftUI
struct view:View {
//    **********vertically***********
    
//    let gridColumns = [GridItem(.fixed(80),spacing: 10),GridItem(.fixed(80),spacing: 10),GridItem(.fixed(80),spacing: 10)]
//    
//    var body: some View {
//        ScrollView{
//            LazyVGrid(columns:gridColumns,spacing: 10){
//                ForEach(1..<101){ i in
//                    Color.red.opacity(0.5)
//                        .frame(height:50)
//                        .overlay{
//                            Text("Cell \(i)")
//                        }
//                }
//            }
//        }
//        .scrollIndicators(.hidden)
//    }
    
    
//    **********for horizontally*********
    
//    let row = [GridItem(.fixed(80),spacing: 10),GridItem(.fixed(80),spacing: 10),GridItem(.fixed(80),spacing: 10)]
//    
//    var body: some View {
//        ScrollView(.horizontal){
//            LazyHGrid(rows: row,spacing: 10){
//                ForEach(1..<101){ i in
//                    Color.red.opacity(0.5)
//                        .frame(width:100)
//                        .overlay{
//                            Text("Cell \(i)")
//                        }
//                }
//            }
//        }
//        .scrollIndicators(.hidden)
//    }
    
    let column = [GridItem(.flexible()),GridItem(.flexible()),GridItem(.flexible())]
    
    var body: some View {
        ScrollView{
            LazyVGrid(columns: column, spacing: 10){
                ForEach(1..<101){ i in
                    Color.red.opacity(0.5)
                        .frame(height:100)
                        .overlay{
                            Text("Cell \(i)")
                        }
                }
            }
        }
        .scrollIndicators(.hidden)
    }
    
    
//    let column = [GridItem(.adaptive(minimum: 50, maximum: 80))]
//    
//    var body: some View {
//        ScrollView{
//            LazyVGrid(columns: column, spacing: 10){
//                ForEach(1..<101){ i in
//                    Color.red.opacity(0.5)
//                        .frame(height:50)
//                        .overlay{
//                            Text("Cell \(i)")
//                        }
//                }
//            }
//        }
//        .scrollIndicators(.hidden)
//    }
}
#Preview {
    view()
}
