import SwiftUI
struct ContentView: View {
    var body: some View {
        NavigationStack{
            NavigationLink("Move to destinationView",destination: NavigationView())
                .navigationTitle("My Home")
        }
    }
}

#Preview {
    ContentView()
}
