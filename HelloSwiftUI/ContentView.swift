import SwiftUI
import CombineVSObservation
import Playgrounds
//import Debounce

struct ContentView: View {
    
    @State private var items: [String] = [
            "01 Combine VS Observation",
            "02 MVI"
        ]
    
    var body: some View {
        NavigationStack {
//            DebounceImage.sloth
//                .resizable()
//                .frame(width: 100, height: 100)
//                         
            List {
                ForEach(items, id: \.self) { item in
                    NavigationLink(item) {
//                        L1View()
                        ArticleListView()
                    }
                }
            }
            .navigationTitle("Hello SwiftUI")
            .onAppear {
//                Debounce.hello()
//                CombineVSObservation.hello()
            }
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
