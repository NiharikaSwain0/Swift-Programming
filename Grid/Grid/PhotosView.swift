//
//  PhotosView.swift
//  Grid
//
//  Created by Niharika Swain on 02/12/26.
//

import SwiftUI
import PhotosUI

struct PhotosView: View {
    @State var selectedItem:PhotosPickerItem?
    @State var selectedImage: Image?
    @State var showConfirmation = false
    var body: some View {
        VStack(alignment: .leading){
            
            if let image = selectedImage{
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .confirmationDialog("delete confirmation",
                                        isPresented: $showConfirmation, actions: {
                        Button(role: .destructive){
                            selectedImage=nil
                        }
                    },message: {Text("This action can not be received")})
                    .contextMenu{
                        ShareLink(item: image, preview:SharePreview("share",image:image)){
                            Label("share",systemImage: "square.and.arrow.up")
                        }
                        Button(role: .destructive){
                            showConfirmation = true
                        }label:{
                            Label("Delete", systemImage: "trash")
                        }
                    }
            }
            PhotosPicker( selection: $selectedItem, matching: .images){
                Text("Selected an image")
            }
        }
        .onChange(of: selectedItem,{oldValue, newValue in Task{
                 if let image = try? await selectedItem?.loadTransferable(type: Image.self){
                     selectedImage = image
                }
           }
        })
        .padding()
    }
}

#Preview {
    PhotosView()
}
