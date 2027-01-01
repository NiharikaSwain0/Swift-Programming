import SwiftUI

enum SelectedView: String, CaseIterable{
    case gauge = "Gauge"
    case photos = "Photos"
    case others = "Others"
}
struct ContentView: View{
    @State var selectedView: SelectedView = .gauge
    var body: some View {
        VStack(alignment: .leading, spacing: 20){
            Text("Some other views")
                .bold()
            Picker("Select View",selection: $selectedView){
                ForEach(SelectedView.allCases, id:\.self){ view in
                    Text(view.rawValue)
                        .tag(view)
                }
            }
            .pickerStyle(.segmented)
            
            Spacer()
            switch selectedView {
            case .gauge:
                GaugeView()
            case .photos:
                PhotosView()
            case .others:
                othersView()
            }
        }
//        Grid{
//            GridRow{
//                Text("Hello")
//                    .font(.largeTitle)
//                Image(systemName: "globe").font(.largeTitle)
//                Image(systemName: "person").font(.largeTitle)
//            }
//            Color.red
//                .frame(height:10)
//            GridRow{
//                Image(systemName: "pin").font(.largeTitle)
//                Text("Hi").font(.largeTitle)
//            }
            
            
            
            
//            GridRow{
//                Text("Row 1")
//                    .font(.largeTitle)
//                ForEach(1..<5){ _ in
//                    Color.red
//                }
//            }
//            GridRow{
//                Text("Row 2")
//                    .font(.largeTitle)
//                ForEach(1..<7){ _ in
//                    Color.green
//                }
//            }
//            GridRow{
//                Text("Row 1")
//                    .font(.largeTitle)
//                ForEach(1..<10){ _ in
//                    Color.blue
//                }
//            }
            
            
//            ScrollView{
//                VStack(alignment: .leading){
//                    Grid{
//                        RoundedRectangle(cornerRadius: 10).fill(.red)
//                            .frame(height:200)
//                        GridRow{
//                            RoundedRectangle(cornerRadius: 10).fill(.blue)
//                                .frame(height:200)
//                            RoundedRectangle(cornerRadius: 10).fill(.green)
//                                .frame(height:200)
//                        }
//                    }
//                }
//            }
//        }
        

    }
}





//struct GridView:View {
//    var body: some View {
//        VStack{
//            Spacer()
//            Grid{
//                GridRow{
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "delete.backward")
//                            .frame(width:50,height:50)
//                            .background(Color.gray)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "plus.forwardslash.minus")
//                            .frame(width:50,height:50)
//                            .background(Color.gray)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "percent")
//                            .frame(width:50,height:50)
//                            .background(Color.gray)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "divide")
//                            .frame(width:50,height:50)
//                            .background(Color.orange)
//                            .foregroundStyle(.black)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                }
//                GridRow{
//                    Button {
//                        
//                    } label: {
//                        Text("7")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("8")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("9")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "multiply")
//                            .frame(width:50,height:50)
//                            .background(Color.orange)
//                            .foregroundStyle(.black)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                }
//                GridRow{
//                    Button {
//                        
//                    } label: {
//                        Text("4")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("5")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("6")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "minus")
//                            .frame(width:50,height:50)
//                            .background(Color.orange)
//                            .foregroundStyle(.black)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                }
//                GridRow{
//                    Button {
//                        
//                    } label: {
//                        Text("1")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("2")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("3")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "plus")
//                            .frame(width:50,height:50)
//                            .background(Color.orange)
//                            .foregroundStyle(.black)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                }
//                GridRow{
//                    Button {
//                        
//                    } label: {
//                        Text("C")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text("0")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Text(".")
//                            .frame(width:50,height:50)
//                            .background(Color.black)
//                            .foregroundStyle(.white)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                    Button {
//                        
//                    } label: {
//                        Image(systemName: "equal")
//                            .frame(width:50,height:50)
//                            .background(Color.orange)
//                            .foregroundStyle(.black)
//                            .clipShape(Circle())
//                            .font(.largeTitle)
//                    }
//                }
//            }
//        }
//    }
//}
#Preview {
    ContentView()
//    GridView()
}

