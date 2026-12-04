import SwiftUI
import CombineVSObservation
import Playgrounds

struct ContentView: View {
    
    @State private var items: [String] = [
            "01 Combine VS Observation"
        ]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(items, id: \.self) { item in
                    NavigationLink(item) {
                        L1View()
                    }
                }
            }
            .navigationTitle("Hello SwiftUI")
            
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
